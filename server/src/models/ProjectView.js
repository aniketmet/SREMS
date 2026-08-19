const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const ProjectView = sequelize.define('ProjectView', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  projectId: { type: DataTypes.UUID, allowNull: false },
  sessionId: { type: DataTypes.STRING },
  referrer: { type: DataTypes.STRING },
  userAgent: { type: DataTypes.STRING },
}, { tableName: 'project_views', timestamps: true, updatedAt: false });

module.exports = ProjectView;
