const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Property = sequelize.define('Property', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  projectId: { type: DataTypes.UUID, allowNull: false },
  builderId: { type: DataTypes.UUID, allowNull: false },
  title: { type: DataTypes.STRING, allowNull: false },
  slug: { type: DataTypes.STRING, unique: true },
  propertyType: { type: DataTypes.ENUM('APARTMENT', 'VILLA', 'PLOT', 'COMMERCIAL'), defaultValue: 'APARTMENT' },
  configuration: { type: DataTypes.STRING },
  bedrooms: { type: DataTypes.INTEGER },
  bathrooms: { type: DataTypes.INTEGER },
  areaSqft: { type: DataTypes.DECIMAL(10, 2) },
  carpetArea: { type: DataTypes.DECIMAL(10, 2) },
  price: { type: DataTypes.DECIMAL(15, 2), allowNull: false },
  pricePerSqft: { type: DataTypes.DECIMAL(10, 2) },
  furnishing: { type: DataTypes.ENUM('UNFURNISHED', 'SEMI_FURNISHED', 'FULLY_FURNISHED'), defaultValue: 'UNFURNISHED' },
  parking: { type: DataTypes.INTEGER, defaultValue: 0 },
  floor: { type: DataTypes.INTEGER },
  totalFloors: { type: DataTypes.INTEGER },
  facing: { type: DataTypes.STRING },
  possession: { type: DataTypes.STRING },
  constructionStatus: { type: DataTypes.ENUM('PLANNING', 'UNDER_CONSTRUCTION', 'READY_TO_MOVE', 'COMPLETED'), defaultValue: 'UNDER_CONSTRUCTION' },
  description: { type: DataTypes.TEXT },
  coverImage: { type: DataTypes.STRING },
  isAvailable: { type: DataTypes.BOOLEAN, defaultValue: true },
  isFeatured: { type: DataTypes.BOOLEAN, defaultValue: false },
  viewCount: { type: DataTypes.INTEGER, defaultValue: 0 },
  city: { type: DataTypes.STRING },
  locality: { type: DataTypes.STRING },
}, { tableName: 'properties', timestamps: true });

module.exports = Property;
