const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const SearchEvent = sequelize.define('SearchEvent', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  sessionId: { type: DataTypes.STRING },
  query: { type: DataTypes.TEXT },
  parsedCriteria: { type: DataTypes.JSONB },
  isAiSearch: { type: DataTypes.BOOLEAN, defaultValue: false },
  resultCount: { type: DataTypes.INTEGER, defaultValue: 0 },
  filters: { type: DataTypes.JSONB },
}, { tableName: 'search_events', timestamps: true, updatedAt: false });

module.exports = SearchEvent;
