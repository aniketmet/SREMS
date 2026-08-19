const User = require('./User');
const Builder = require('./Builder');
const Project = require('./Project');
const Property = require('./Property');
const Amenity = require('./Amenity');
const PropertyImage = require('./PropertyImage');
const Lead = require('./Lead');
const LeadNote = require('./LeadNote');
const Consent = require('./Consent');
const OutreachCampaign = require('./OutreachCampaign');
const CampaignRecipient = require('./CampaignRecipient');
const Banner = require('./Banner');
const PropertyView = require('./PropertyView');
const ProjectView = require('./ProjectView');
const SearchEvent = require('./SearchEvent');
const VisitorSession = require('./VisitorSession');
const Notification = require('./Notification');
const { AiConversation, AiMessage } = require('./AiConversation');

// User - Builder
User.hasOne(Builder, { foreignKey: 'userId', as: 'builder' });
Builder.belongsTo(User, { foreignKey: 'userId', as: 'user' });

// Builder - Projects/Properties
Builder.hasMany(Project, { foreignKey: 'builderId', as: 'projects' });
Project.belongsTo(Builder, { foreignKey: 'builderId', as: 'builder' });

Builder.hasMany(Property, { foreignKey: 'builderId', as: 'properties' });
Property.belongsTo(Builder, { foreignKey: 'builderId', as: 'builder' });

Project.hasMany(Property, { foreignKey: 'projectId', as: 'properties' });
Property.belongsTo(Project, { foreignKey: 'projectId', as: 'project' });

// Amenities many-to-many with projects
Project.belongsToMany(Amenity, { through: 'project_amenities', foreignKey: 'projectId', otherKey: 'amenityId', as: 'amenities' });
Amenity.belongsToMany(Project, { through: 'project_amenities', foreignKey: 'amenityId', otherKey: 'projectId', as: 'projects' });

// Media
Property.hasMany(PropertyImage, { foreignKey: 'propertyId', as: 'images' });
PropertyImage.belongsTo(Property, { foreignKey: 'propertyId' });
Project.hasMany(PropertyImage, { foreignKey: 'projectId', as: 'images' });
PropertyImage.belongsTo(Project, { foreignKey: 'projectId' });

// Leads
Lead.belongsTo(Property, { foreignKey: 'interestedPropertyId', as: 'property' });
Lead.belongsTo(Project, { foreignKey: 'interestedProjectId', as: 'project' });
Lead.belongsTo(Builder, { foreignKey: 'builderId', as: 'builder' });
Lead.hasMany(LeadNote, { foreignKey: 'leadId', as: 'leadNotes' });
LeadNote.belongsTo(Lead, { foreignKey: 'leadId' });
Lead.hasMany(Consent, { foreignKey: 'leadId', as: 'consents' });
Consent.belongsTo(Lead, { foreignKey: 'leadId' });

// Campaigns
OutreachCampaign.hasMany(CampaignRecipient, { foreignKey: 'campaignId', as: 'recipients' });
CampaignRecipient.belongsTo(OutreachCampaign, { foreignKey: 'campaignId', as: 'campaign' });
CampaignRecipient.belongsTo(Lead, { foreignKey: 'leadId', as: 'lead' });

// Banners
Banner.belongsTo(Project, { foreignKey: 'projectId', as: 'project' });

// Analytics
PropertyView.belongsTo(Property, { foreignKey: 'propertyId' });
ProjectView.belongsTo(Project, { foreignKey: 'projectId' });

// AI
AiConversation.hasMany(AiMessage, { foreignKey: 'conversationId', as: 'messages' });
AiMessage.belongsTo(AiConversation, { foreignKey: 'conversationId' });

// Notifications
Notification.belongsTo(User, { foreignKey: 'userId', as: 'user' });

module.exports = {
  User,
  Builder,
  Project,
  Property,
  Amenity,
  PropertyImage,
  Lead,
  LeadNote,
  Consent,
  OutreachCampaign,
  CampaignRecipient,
  Banner,
  PropertyView,
  ProjectView,
  SearchEvent,
  VisitorSession,
  Notification,
  AiConversation,
  AiMessage,
};
