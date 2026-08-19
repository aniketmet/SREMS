const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const CampaignRecipient = sequelize.define('CampaignRecipient', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  campaignId: { type: DataTypes.UUID, allowNull: false },
  leadId: { type: DataTypes.UUID, allowNull: false },
  status: { type: DataTypes.ENUM('PENDING', 'SENT', 'DELIVERED', 'OPENED', 'RESPONDED', 'FAILED', 'OPTED_OUT'), defaultValue: 'PENDING' },
  sentAt: { type: DataTypes.DATE },
  deliveredAt: { type: DataTypes.DATE },
  openedAt: { type: DataTypes.DATE },
  respondedAt: { type: DataTypes.DATE },
}, { tableName: 'campaign_recipients', timestamps: true });

module.exports = CampaignRecipient;
