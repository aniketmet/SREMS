const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const PropertyImage = sequelize.define('PropertyImage', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  propertyId: { type: DataTypes.UUID },
  projectId: { type: DataTypes.UUID },
  url: { type: DataTypes.STRING, allowNull: false },
  publicId: { type: DataTypes.STRING },
  type: { type: DataTypes.ENUM('IMAGE', 'FLOOR_PLAN', 'BUILDING_PLAN', 'VIDEO', 'TOUR_360', 'BROCHURE', 'DRONE'), defaultValue: 'IMAGE' },
  title: { type: DataTypes.STRING },
  tags: { type: DataTypes.JSONB, defaultValue: [] },
  category: { type: DataTypes.STRING },
  sortOrder: { type: DataTypes.INTEGER, defaultValue: 0 },
}, { tableName: 'property_images', timestamps: true });

module.exports = PropertyImage;
