const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const AiConversation = sequelize.define('AiConversation', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  sessionId: { type: DataTypes.STRING, allowNull: false },
  context: { type: DataTypes.JSONB, defaultValue: {} },
}, { tableName: 'ai_conversations', timestamps: true });

const AiMessage = sequelize.define('AiMessage', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  conversationId: { type: DataTypes.UUID, allowNull: false },
  role: { type: DataTypes.ENUM('user', 'assistant', 'system'), allowNull: false },
  content: { type: DataTypes.TEXT, allowNull: false },
  metadata: { type: DataTypes.JSONB },
}, { tableName: 'ai_messages', timestamps: true });

module.exports = { AiConversation, AiMessage };
