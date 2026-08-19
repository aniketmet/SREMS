const { Op } = require('sequelize');
const {
  Property, Project, Builder, Lead, Banner, OutreachCampaign,
  CampaignRecipient, Consent, LeadNote, Notification, Amenity, PropertyImage,
} = require('../models');
const {
  searchProperties, aiSearch, getPropertyBySlug, getProjectBySlug, getHomepageData, getAnalyticsOverview,
} = require('../services/propertyService');
const {
  chatWithAssistant, compareProperties, generateProjectDescription, generateSeoContent,
} = require('../services/aiService');
const { AiConversation, AiMessage } = require('../models');
const { paginate, slugify } = require('../utils/helpers');

exports.homepage = async (req, res) => {
  try {
    const data = await getHomepageData();
    res.json({ success: true, data });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.search = async (req, res) => {
  try {
    const result = await searchProperties(req.query);
    res.json({ success: true, ...result });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.aiSearch = async (req, res) => {
  try {
    const { query, sessionId } = req.body;
    if (!query) return res.status(400).json({ success: false, message: 'Query is required' });
    const result = await aiSearch(query, sessionId);
    res.json({ success: true, parsedQuery: result.parsedCriteria, ...result });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.getProperty = async (req, res) => {
  try {
    const property = await getPropertyBySlug(req.params.slug, req.query.sessionId);
    if (!property) return res.status(404).json({ success: false, message: 'Property not found' });
    res.json({ success: true, property });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.getProject = async (req, res) => {
  try {
    const project = await getProjectBySlug(req.params.slug, req.query.sessionId);
    if (!project) return res.status(404).json({ success: false, message: 'Project not found' });
    res.json({ success: true, project });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.listProjects = async (req, res) => {
  try {
    const { page, limit, offset } = paginate(req.query);
    const where = { isActive: true };
    if (req.query.city) where.city = { [Op.iLike]: `%${req.query.city}%` };
    if (req.query.propertyType) where.propertyType = req.query.propertyType;
    if (req.query.status) where.status = req.query.status;

    const { rows, count } = await Project.findAndCountAll({
      where,
      include: [{ model: Builder, as: 'builder', attributes: ['companyName', 'logo', 'slug'] }],
      limit,
      offset,
      order: [['isFeatured', 'DESC'], ['createdAt', 'DESC']],
    });
    res.json({ success: true, projects: rows, total: count, page, limit });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.listProperties = async (req, res) => {
  try {
    const result = await searchProperties(req.query);
    res.json({ success: true, ...result });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.listBuilders = async (req, res) => {
  try {
    const builders = await Builder.findAll({
      where: { isVerified: true },
      include: [{ model: Project, as: 'projects', where: { isActive: true }, required: false, limit: 3 }],
      order: [['isFeatured', 'DESC'], ['rating', 'DESC']],
    });
    res.json({ success: true, builders });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.getBuilder = async (req, res) => {
  try {
    const builder = await Builder.findOne({
      where: { slug: req.params.slug },
      include: [
        { model: Project, as: 'projects', where: { isActive: true }, required: false },
      ],
    });
    if (!builder) return res.status(404).json({ success: false, message: 'Builder not found' });
    const ongoing = builder.projects?.filter(p => p.status === 'ONGOING' || p.status === 'NEW_LAUNCH') || [];
    const completed = builder.projects?.filter(p => p.status === 'COMPLETED') || [];
    res.json({ success: true, builder: { ...builder.toJSON(), ongoingProjects: ongoing, completedProjects: completed } });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.compare = async (req, res) => {
  try {
    const { propertyIds, requirements } = req.body;
    const properties = await Property.findAll({
      where: { id: { [Op.in]: propertyIds } },
      include: [
        { model: Project, as: 'project', include: [{ model: Amenity, as: 'amenities', through: { attributes: [] } }] },
        { model: Builder, as: 'builder', attributes: ['companyName'] },
      ],
    });
    const aiComparison = await compareProperties(properties.map(p => p.toJSON()), requirements);
    res.json({ success: true, properties, aiComparison });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.createLead = async (req, res) => {
  try {
    const lead = await Lead.create(req.body);
    if (req.body.consentTypes?.length) {
      for (const c of req.body.consentTypes) {
        await Consent.create({ leadId: lead.id, channel: c.channel, purpose: c.purpose, isGranted: true, grantedAt: new Date() });
      }
      await lead.update({ consentStatus: 'OPTED_IN', consentTypes: req.body.consentTypes });
    }
    const io = req.app.get('io');
    if (io) io.emit('new:inquiry', { lead });
    res.status(201).json({ success: true, lead, message: 'Inquiry submitted successfully' });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.aiChat = async (req, res) => {
  try {
    const { message, sessionId, context } = req.body;
    let conversation = await AiConversation.findOne({ where: { sessionId } });
    if (!conversation) conversation = await AiConversation.create({ sessionId, context });

    await AiMessage.create({ conversationId: conversation.id, role: 'user', content: message });
    const history = await AiMessage.findAll({ where: { conversationId: conversation.id }, order: [['createdAt', 'ASC']], limit: 20 });
    const response = await chatWithAssistant(history.map(m => ({ role: m.role, content: m.content })), context);
    await AiMessage.create({ conversationId: conversation.id, role: 'assistant', content: response.content });
    res.json({ success: true, ...response });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

// Admin & Builder dashboard endpoints
exports.adminDashboard = async (req, res) => {
  try {
    const overview = await getAnalyticsOverview();
    const recentLeads = await Lead.findAll({ order: [['createdAt', 'DESC']], limit: 10, include: [{ model: Project, as: 'project', attributes: ['name'] }] });
    const activePromotions = await Banner.count({ where: { isActive: true } });
    res.json({ success: true, overview: { ...overview, activePromotions }, recentLeads });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.builderDashboard = async (req, res) => {
  try {
    const builder = await Builder.findOne({ where: { userId: req.user.id } });
    if (!builder) return res.status(404).json({ success: false, message: 'Builder profile not found' });

    const [projectCount, propertyCount, totalViews, inquiryCount, topProjects, recentInquiries] = await Promise.all([
      Project.count({ where: { builderId: builder.id } }),
      Property.count({ where: { builderId: builder.id } }),
      Property.sum('viewCount', { where: { builderId: builder.id } }),
      Lead.count({ where: { builderId: builder.id } }),
      Project.findAll({ where: { builderId: builder.id }, order: [['viewCount', 'DESC']], limit: 5, attributes: ['id', 'name', 'viewCount'] }),
      Lead.findAll({ where: { builderId: builder.id }, order: [['createdAt', 'DESC']], limit: 10 }),
    ]);

    res.json({
      success: true,
      builder,
      stats: { projects: projectCount, properties: propertyCount, totalViews: totalViews || 0, inquiries: inquiryCount },
      topProjects,
      recentInquiries,
    });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.manageLeads = async (req, res) => {
  try {
    const where = {};
    if (req.user.role === 'BUILDER') {
      const builder = await Builder.findOne({ where: { userId: req.user.id } });
      if (builder) where.builderId = builder.id;
    }
    if (req.query.status) where.status = req.query.status;

    const leads = await Lead.findAll({
      where,
      include: [
        { model: Project, as: 'project', attributes: ['name'] },
        { model: Property, as: 'property', attributes: ['title'] },
        { model: LeadNote, as: 'leadNotes' },
        { model: Consent, as: 'consents' },
      ],
      order: [['createdAt', 'DESC']],
    });
    res.json({ success: true, leads });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.updateLead = async (req, res) => {
  try {
    const lead = await Lead.findByPk(req.params.id);
    if (!lead) return res.status(404).json({ success: false, message: 'Lead not found' });
    await lead.update(req.body);
    if (req.body.note) {
      await LeadNote.create({ leadId: lead.id, userId: req.user.id, content: req.body.note });
    }
    res.json({ success: true, lead });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.manageProjects = async (req, res) => {
  try {
    if (req.method === 'GET') {
      const where = {};
      if (req.user.role === 'BUILDER') {
        const builder = await Builder.findOne({ where: { userId: req.user.id } });
        if (builder) where.builderId = builder.id;
      }
      const projects = await Project.findAll({ where, include: [{ model: Builder, as: 'builder' }, { model: Amenity, as: 'amenities', through: { attributes: [] } }], order: [['createdAt', 'DESC']] });
      return res.json({ success: true, projects });
    }

    const builder = req.user.role === 'BUILDER'
      ? await Builder.findOne({ where: { userId: req.user.id } })
      : null;

    const project = await Project.create({
      ...req.body,
      builderId: builder?.id || req.body.builderId,
      slug: slugify(req.body.name),
    });

    if (req.body.amenityIds?.length) {
      await project.setAmenities(req.body.amenityIds);
    }

    res.status(201).json({ success: true, project });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.manageProperties = async (req, res) => {
  try {
    if (req.method === 'GET') {
      const where = {};
      if (req.user.role === 'BUILDER') {
        const builder = await Builder.findOne({ where: { userId: req.user.id } });
        if (builder) where.builderId = builder.id;
      }
      const properties = await Property.findAll({ where, include: [{ model: Project, as: 'project' }], order: [['createdAt', 'DESC']] });
      return res.json({ success: true, properties });
    }

    const builder = req.user.role === 'BUILDER'
      ? await Builder.findOne({ where: { userId: req.user.id } })
      : null;

    const property = await Property.create({
      ...req.body,
      builderId: builder?.id || req.body.builderId,
      slug: slugify(req.body.title),
    });
    res.status(201).json({ success: true, property });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.manageBanners = async (req, res) => {
  try {
    if (req.method === 'GET') {
      const banners = await Banner.findAll({ include: [{ model: Project, as: 'project' }], order: [['priority', 'DESC']] });
      return res.json({ success: true, banners });
    }
    const banner = await Banner.create(req.body);
    res.status(201).json({ success: true, banner });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.manageCampaigns = async (req, res) => {
  try {
    if (req.method === 'GET') {
      const campaigns = await OutreachCampaign.findAll({ order: [['createdAt', 'DESC']] });
      return res.json({ success: true, campaigns });
    }

    const campaign = await OutreachCampaign.create({ ...req.body, createdBy: req.user.id });

    if (req.body.leadIds?.length) {
      const leads = await Lead.findAll({
        where: { id: { [Op.in]: req.body.leadIds }, consentStatus: 'OPTED_IN' },
        include: [{ model: Consent, as: 'consents', where: { isGranted: true, channel: req.body.channel || 'EMAIL' }, required: true }],
      });

      for (const lead of leads) {
        await CampaignRecipient.create({ campaignId: campaign.id, leadId: lead.id });
      }
      await campaign.update({ status: 'SCHEDULED' });
    }

    res.status(201).json({ success: true, campaign, message: 'Campaign created with consent-verified recipients only' });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.aiBuilderTools = async (req, res) => {
  try {
    const { tool, data } = req.body;
    let result;
    switch (tool) {
      case 'description':
        result = await generateProjectDescription(data);
        break;
      case 'seo':
        result = await generateSeoContent(data);
        break;
      default:
        return res.status(400).json({ success: false, message: 'Unknown tool' });
    }
    res.json({ success: true, result });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.liveAnalytics = async (req, res) => {
  try {
    const fiveMinAgo = new Date(Date.now() - 5 * 60 * 1000);
    const onlineSessions = await VisitorSession.findAll({ where: { isOnline: true, lastSeenAt: { [Op.gte]: fiveMinAgo } } });
    const localityBreakdown = {};
    onlineSessions.forEach(s => {
      const loc = s.currentLocality || 'Other';
      localityBreakdown[loc] = (localityBreakdown[loc] || 0) + 1;
    });
    res.json({ success: true, liveVisitors: onlineSessions.length, localityBreakdown });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.trackSession = async (req, res) => {
  try {
    const { sessionId, currentPage, currentLocality } = req.body;
    const [session] = await VisitorSession.findOrCreate({
      where: { sessionId },
      defaults: { sessionId, currentPage, currentLocality, isOnline: true, lastSeenAt: new Date() },
    });
    await session.update({ currentPage, currentLocality, isOnline: true, lastSeenAt: new Date() });
    const io = req.app.get('io');
    if (io) io.to('admin').emit('analytics:live', { count: await VisitorSession.count({ where: { isOnline: true } }) });
    res.json({ success: true });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};

exports.listAmenities = async (req, res) => {
  try {
    const amenities = await Amenity.findAll({ order: [['name', 'ASC']] });
    res.json({ success: true, amenities });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
};
