const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const OutreachCampaign = sequelize.define('OutreachCampaign', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  name: { type: DataTypes.STRING, allowNull: false },
  channel: { type: DataTypes.ENUM('EMAIL', 'WHATSAPP', 'SMS'), defaultValue: 'EMAIL' },
  subject: { type: DataTypes.STRING },
  message: { type: DataTypes.TEXT, allowNull: false },
  status: { type: DataTypes.ENUM('DRAFT', 'SCHEDULED', 'RUNNING', 'COMPLETED', 'CANCELLED'), defaultValue: 'DRAFT' },
  scheduledAt: { type: DataTypes.DATE },
  sentCount: { type: DataTypes.INTEGER, defaultValue: 0 },
  deliveredCount: { type: DataTypes.INTEGER, defaultValue: 0 },
  openedCount: { type: DataTypes.INTEGER, defaultValue: 0 },
  respondedCount: { type: DataTypes.INTEGER, defaultValue: 0 },
  optedOutCount: { type: DataTypes.INTEGER, defaultValue: 0 },
  createdBy: { type: DataTypes.UUID },
}, { tableName: 'outreach_campaigns', timestamps: true });

module.exports = OutreachCampaign;
