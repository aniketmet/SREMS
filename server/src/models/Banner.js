const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Banner = sequelize.define('Banner', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  title: { type: DataTypes.STRING, allowNull: false },
  description: { type: DataTypes.STRING },
  imageUrl: { type: DataTypes.STRING },
  projectId: { type: DataTypes.UUID },
  linkUrl: { type: DataTypes.STRING },
  ctaText: { type: DataTypes.STRING, defaultValue: 'Explore Project' },
  startDate: { type: DataTypes.DATE },
  endDate: { type: DataTypes.DATE },
  isActive: { type: DataTypes.BOOLEAN, defaultValue: true },
  priority: { type: DataTypes.INTEGER, defaultValue: 0 },
  placement: { type: DataTypes.ENUM('HOMEPAGE', 'PROJECTS', 'PROPERTIES', 'GLOBAL'), defaultValue: 'HOMEPAGE' },
  clickCount: { type: DataTypes.INTEGER, defaultValue: 0 },
  impressionCount: { type: DataTypes.INTEGER, defaultValue: 0 },
}, { tableName: 'banners', timestamps: true });

module.exports = Banner;
