require('dotenv').config();
const sequelize = require('../config/database');
require('../models');

async function sync() {
  try {
    await sequelize.authenticate();
    await sequelize.sync({ force: process.argv.includes('--force'), alter: !process.argv.includes('--force') });
    console.log('Database synced successfully');
    process.exit(0);
  } catch (err) {
    console.error('Sync failed:', err.message);
    process.exit(1);
  }
}

sync();
