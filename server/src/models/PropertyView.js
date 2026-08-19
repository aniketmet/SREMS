const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const PropertyView = sequelize.define('PropertyView', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  propertyId: { type: DataTypes.UUID, allowNull: false },
  sessionId: { type: DataTypes.STRING },
  referrer: { type: DataTypes.STRING },
  userAgent: { type: DataTypes.STRING },
}, { tableName: 'property_views', timestamps: true, updatedAt: false });

module.exports = PropertyView;
