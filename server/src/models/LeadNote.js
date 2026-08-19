const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const LeadNote = sequelize.define('LeadNote', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  leadId: { type: DataTypes.UUID, allowNull: false },
  userId: { type: DataTypes.UUID },
  content: { type: DataTypes.TEXT, allowNull: false },
}, { tableName: 'lead_notes', timestamps: true });

module.exports = LeadNote;
