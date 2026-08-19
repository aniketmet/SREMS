const { Op } = require('sequelize');
const {
  Property, Project, Builder, Amenity, Banner,
  PropertyImage, PropertyView, ProjectView, SearchEvent, VisitorSession,
} = require('../models');
const { parseNaturalLanguageSearch, calculateMatchScore } = require('./aiService');
const { paginate, slugify } = require('../utils/helpers');

async function searchProperties(params) {
  const { page, limit, offset } = paginate(params);
  const where = { isAvailable: true };

  if (params.city) where.city = { [Op.iLike]: `%${params.city}%` };
  if (params.locality) where.locality = { [Op.iLike]: `%${params.locality}%` };
  if (params.propertyType) where.propertyType = params.propertyType;
  if (params.bedrooms) where.bedrooms = parseInt(params.bedrooms);
  if (params.minPrice) where.price = { ...where.price, [Op.gte]: params.minPrice };
  if (params.maxPrice) where.price = { ...where.price, [Op.lte]: params.maxPrice };
  if (params.parking === 'true' || params.parking === true) where.parking = { [Op.gt]: 0 };

  const { rows, count } = await Property.findAndCountAll({
    where,
    include: [
      { model: Project, as: 'project', attributes: ['id', 'name', 'slug', 'locality', 'city'], include: [{ model: Amenity, as: 'amenities', through: { attributes: [] } }] },
      { model: Builder, as: 'builder', attributes: ['id', 'companyName', 'slug', 'logo'] },
    ],
    limit,
    offset,
    order: [['isFeatured', 'DESC'], ['viewCount', 'DESC'], ['createdAt', 'DESC']],
  });

  let properties = rows.map(p => p.toJSON());

  if (params.amenities) {
    const amenityList = Array.isArray(params.amenities) ? params.amenities : [params.amenities];
    properties = properties.filter(p =>
      amenityList.every(a => p.project?.amenities?.some(am => am.name.toLowerCase().includes(a.toLowerCase())))
    );
  }

  const criteria = params;
  properties = properties.map(p => {
    const { matchScore, scores } = calculateMatchScore(p, criteria);
    return { ...p, matchScore, matchBreakdown: scores };
  });

  if (criteria.maxPrice || criteria.bedrooms || criteria.locality) {
    properties.sort((a, b) => b.matchScore - a.matchScore);
  }

  return { properties, total: count, page, limit, totalPages: Math.ceil(count / limit) };
}

async function aiSearch(query, sessionId) {
  const criteria = await parseNaturalLanguageSearch(query);
  await SearchEvent.create({ sessionId, query, parsedCriteria: criteria, isAiSearch: true });
  const result = await searchProperties({ ...criteria, sessionId });
  return { ...result, parsedCriteria: criteria };
}

async function getPropertyBySlug(slug, sessionId) {
  const property = await Property.findOne({
    where: { slug },
    include: [
      { model: Project, as: 'project', include: [{ model: Amenity, as: 'amenities', through: { attributes: [] } }, { model: Builder, as: 'builder' }] },
      { model: Builder, as: 'builder' },
      { model: PropertyImage, as: 'images' },
    ],
  });
  if (!property) return null;

  await property.increment('viewCount');
  if (sessionId) await PropertyView.create({ propertyId: property.id, sessionId });

  return property;
}

async function getProjectBySlug(slug, sessionId) {
  const project = await Project.findOne({
    where: { slug },
    include: [
      { model: Builder, as: 'builder' },
      { model: Property, as: 'properties', where: { isAvailable: true }, required: false },
      { model: Amenity, as: 'amenities', through: { attributes: [] } },
      { model: PropertyImage, as: 'images' },
    ],
  });
  if (!project) return null;

  await project.increment('viewCount');
  if (sessionId) await ProjectView.create({ projectId: project.id, sessionId });

  return project;
}

async function getHomepageData() {
  const [featuredProjects, newLaunches, featuredProperties, trustedBuilders, activeBanners, popularLocations] = await Promise.all([
    Project.findAll({ where: { isFeatured: true, isActive: true }, include: [{ model: Builder, as: 'builder', attributes: ['companyName', 'logo'] }], limit: 6, order: [['viewCount', 'DESC']] }),
    Project.findAll({ where: { status: 'NEW_LAUNCH', isActive: true }, include: [{ model: Builder, as: 'builder', attributes: ['companyName'] }], limit: 6 }),
    Property.findAll({ where: { isFeatured: true, isAvailable: true }, include: [{ model: Project, as: 'project', attributes: ['name', 'locality'] }, { model: Builder, as: 'builder', attributes: ['companyName'] }], limit: 8 }),
    Builder.findAll({ where: { isFeatured: true, isVerified: true }, limit: 8, order: [['rating', 'DESC']] }),
    Banner.findAll({ where: { isActive: true }, include: [{ model: Project, as: 'project', attributes: ['name', 'slug'] }], order: [['priority', 'DESC']], limit: 5 }),
    Project.findAll({ attributes: ['locality', 'city', [Project.sequelize.fn('COUNT', Project.sequelize.col('id')), 'count']], where: { isActive: true }, group: ['locality', 'city'], order: [[Project.sequelize.literal('count'), 'DESC']], limit: 8, raw: true }),
  ]);

  return { featuredProjects, newLaunches, featuredProperties, trustedBuilders, activeBanners, popularLocations };
}

async function getAnalyticsOverview() {
  const today = new Date();
  today.setHours(0, 0, 0, 0);

  const [totalBuilders, totalProjects, totalProperties, totalLeads, todayViews, onlineVisitors, searchTrends] = await Promise.all([
    Builder.count(),
    Project.count({ where: { isActive: true } }),
    Property.count({ where: { isAvailable: true } }),
    Lead.count(),
    PropertyView.count({ where: { createdAt: { [Op.gte]: today } } }),
    VisitorSession.count({ where: { isOnline: true, lastSeenAt: { [Op.gte]: new Date(Date.now() - 5 * 60 * 1000) } } }),
    SearchEvent.findAll({ attributes: ['parsedCriteria'], where: { createdAt: { [Op.gte]: new Date(Date.now() - 30 * 24 * 60 * 60 * 1000) } }, limit: 1000, raw: true }),
  ]);

  const cityCounts = {};
  const configCounts = {};
  searchTrends.forEach(s => {
    const c = s.parsedCriteria;
    if (c?.city) cityCounts[c.city] = (cityCounts[c.city] || 0) + 1;
    if (c?.bedrooms) configCounts[`${c.bedrooms} BHK`] = (configCounts[`${c.bedrooms} BHK`] || 0) + 1;
  });

  return {
    totalBuilders, totalProjects, totalProperties, totalLeads,
    todayPropertyViews: todayViews,
    liveVisitors: onlineVisitors,
    searchInsights: {
      topCities: Object.entries(cityCounts).sort((a, b) => b[1] - a[1]).slice(0, 5),
      topConfigurations: Object.entries(configCounts).sort((a, b) => b[1] - a[1]).slice(0, 5),
    },
  };
}

module.exports = {
  searchProperties,
  aiSearch,
  getPropertyBySlug,
  getProjectBySlug,
  getHomepageData,
  getAnalyticsOverview,
};
