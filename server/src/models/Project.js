const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Project = sequelize.define('Project', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  builderId: { type: DataTypes.UUID, allowNull: false },
  name: { type: DataTypes.STRING, allowNull: false },
  slug: { type: DataTypes.STRING, unique: true },
  description: { type: DataTypes.TEXT },
  shortDescription: { type: DataTypes.STRING(500) },
  propertyType: { type: DataTypes.ENUM('APARTMENT', 'VILLA', 'PLOT', 'COMMERCIAL', 'MIXED'), defaultValue: 'APARTMENT' },
  status: { type: DataTypes.ENUM('UPCOMING', 'ONGOING', 'COMPLETED', 'NEW_LAUNCH'), defaultValue: 'ONGOING' },
  constructionStatus: { type: DataTypes.ENUM('PLANNING', 'UNDER_CONSTRUCTION', 'READY_TO_MOVE', 'COMPLETED'), defaultValue: 'UNDER_CONSTRUCTION' },
  possessionDate: { type: DataTypes.DATE },
  address: { type: DataTypes.STRING },
  city: { type: DataTypes.STRING, allowNull: false },
  locality: { type: DataTypes.STRING },
  state: { type: DataTypes.STRING },
  pincode: { type: DataTypes.STRING },
  latitude: { type: DataTypes.DECIMAL(10, 8) },
  longitude: { type: DataTypes.DECIMAL(11, 8) },
  minPrice: { type: DataTypes.DECIMAL(15, 2) },
  maxPrice: { type: DataTypes.DECIMAL(15, 2) },
  configurations: { type: DataTypes.JSONB, defaultValue: [] },
  coverImage: { type: DataTypes.STRING },
  brochureUrl: { type: DataTypes.STRING },
  videoUrl: { type: DataTypes.STRING },
  tour360Url: { type: DataTypes.STRING },
  seoTitle: { type: DataTypes.STRING },
  seoDescription: { type: DataTypes.STRING },
  seoKeywords: { type: DataTypes.STRING },
  isFeatured: { type: DataTypes.BOOLEAN, defaultValue: false },
  isActive: { type: DataTypes.BOOLEAN, defaultValue: true },
  viewCount: { type: DataTypes.INTEGER, defaultValue: 0 },
}, { tableName: 'projects', timestamps: true });

module.exports = Project;
