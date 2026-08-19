const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const VisitorSession = sequelize.define('VisitorSession', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  sessionId: { type: DataTypes.STRING, unique: true, allowNull: false },
  currentPage: { type: DataTypes.STRING },
  currentLocality: { type: DataTypes.STRING },
  userAgent: { type: DataTypes.STRING },
  isOnline: { type: DataTypes.BOOLEAN, defaultValue: true },
  lastSeenAt: { type: DataTypes.DATE, defaultValue: DataTypes.NOW },
}, { tableName: 'visitor_sessions', timestamps: true });

module.exports = VisitorSession;
