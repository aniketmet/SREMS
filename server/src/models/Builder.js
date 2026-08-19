const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Builder = sequelize.define('Builder', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  userId: { type: DataTypes.UUID, allowNull: false },
  companyName: { type: DataTypes.STRING, allowNull: false },
  slug: { type: DataTypes.STRING, unique: true },
  logo: { type: DataTypes.STRING },
  establishedYear: { type: DataTypes.INTEGER },
  description: { type: DataTypes.TEXT },
  website: { type: DataTypes.STRING },
  email: { type: DataTypes.STRING },
  phone: { type: DataTypes.STRING },
  address: { type: DataTypes.STRING },
  city: { type: DataTypes.STRING },
  state: { type: DataTypes.STRING },
  socialLinks: { type: DataTypes.JSONB, defaultValue: {} },
  awards: { type: DataTypes.JSONB, defaultValue: [] },
  rating: { type: DataTypes.DECIMAL(3, 2), defaultValue: 0 },
  isVerified: { type: DataTypes.BOOLEAN, defaultValue: false },
  isFeatured: { type: DataTypes.BOOLEAN, defaultValue: false },
}, { tableName: 'builders', timestamps: true });

module.exports = Builder;
