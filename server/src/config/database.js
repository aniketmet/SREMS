const { Sequelize } = require('sequelize');
require('dotenv').config();

const sequelize = new Sequelize(process.env.DATABASE_URL || 'postgresql://postgres:postgres@localhost:5432/smartestate', {
  dialect: 'postgres',
  logging: process.env.NODE_ENV === 'development' ? false : false,
  dialectOptions: process.env.DATABASE_URL?.includes('neon') ? {
    ssl: { require: true, rejectUnauthorized: false },
  } : {},
});

module.exports = sequelize;
