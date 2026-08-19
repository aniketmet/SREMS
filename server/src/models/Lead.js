const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Lead = sequelize.define('Lead', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  name: { type: DataTypes.STRING, allowNull: false },
  phone: { type: DataTypes.STRING, allowNull: false },
  email: { type: DataTypes.STRING },
  interestedPropertyId: { type: DataTypes.UUID },
  interestedProjectId: { type: DataTypes.UUID },
  builderId: { type: DataTypes.UUID },
  budget: { type: DataTypes.DECIMAL(15, 2) },
  preferredLocation: { type: DataTypes.STRING },
  source: { type: DataTypes.ENUM('WEBSITE', 'AI_ASSISTANT', 'PROPERTY_PAGE', 'BROCHURE_REQUEST', 'CALLBACK_REQUEST', 'BUILDER_CONTACT', 'CAMPAIGN', 'REFERRAL'), defaultValue: 'WEBSITE' },
  preferredContactMethod: { type: DataTypes.ENUM('PHONE', 'EMAIL', 'WHATSAPP', 'ANY'), defaultValue: 'ANY' },
  consentStatus: { type: DataTypes.ENUM('PENDING', 'OPTED_IN', 'OPTED_OUT'), defaultValue: 'PENDING' },
  consentTypes: { type: DataTypes.JSONB, defaultValue: [] },
  status: { type: DataTypes.ENUM('NEW', 'CONTACTED', 'INTERESTED', 'FOLLOW_UP', 'QUALIFIED', 'CONVERTED', 'LOST'), defaultValue: 'NEW' },
  notes: { type: DataTypes.TEXT },
  message: { type: DataTypes.TEXT },
  assignedTo: { type: DataTypes.UUID },
}, { tableName: 'leads', timestamps: true });

module.exports = Lead;
