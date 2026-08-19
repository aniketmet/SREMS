const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Consent = sequelize.define('Consent', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  leadId: { type: DataTypes.UUID, allowNull: false },
  channel: { type: DataTypes.ENUM('EMAIL', 'WHATSAPP', 'SMS', 'PHONE'), allowNull: false },
  purpose: { type: DataTypes.STRING, allowNull: false },
  isGranted: { type: DataTypes.BOOLEAN, defaultValue: false },
  grantedAt: { type: DataTypes.DATE },
  revokedAt: { type: DataTypes.DATE },
}, { tableName: 'consents', timestamps: true });

module.exports = Consent;
