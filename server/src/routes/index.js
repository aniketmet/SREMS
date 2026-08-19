const express = require('express');
const router = express.Router();
const ctrl = require('../controllers/publicController');
const authCtrl = require('../controllers/authController');
const { authenticate, authorize } = require('../middleware/auth');

// Public routes
router.get('/homepage', ctrl.homepage);
router.get('/search', ctrl.search);
router.post('/search/ai', ctrl.aiSearch);
router.get('/properties', ctrl.listProperties);
router.get('/properties/:slug', ctrl.getProperty);
router.get('/projects', ctrl.listProjects);
router.get('/projects/:slug', ctrl.getProject);
router.get('/builders', ctrl.listBuilders);
router.get('/builders/:slug', ctrl.getBuilder);
router.get('/amenities', ctrl.listAmenities);
router.post('/compare', ctrl.compare);
router.post('/inquiries', ctrl.createLead);
router.post('/ai/chat', ctrl.aiChat);
router.post('/analytics/track', ctrl.trackSession);
router.get('/analytics/live', ctrl.liveAnalytics);

// Auth
router.post('/auth/register', authCtrl.register);
router.post('/auth/login', authCtrl.login);
router.get('/auth/me', authenticate, authCtrl.me);

// Builder routes
router.get('/builder/dashboard', authenticate, authorize('BUILDER'), ctrl.builderDashboard);
router.all('/builder/projects', authenticate, authorize('BUILDER', 'ADMIN'), ctrl.manageProjects);
router.all('/builder/properties', authenticate, authorize('BUILDER', 'ADMIN'), ctrl.manageProperties);
router.post('/builder/ai-tools', authenticate, authorize('BUILDER'), ctrl.aiBuilderTools);

// Admin routes
router.get('/admin/dashboard', authenticate, authorize('ADMIN', 'SUPER_ADMIN'), ctrl.adminDashboard);
router.get('/admin/leads', authenticate, authorize('ADMIN', 'SUPER_ADMIN', 'BUILDER'), ctrl.manageLeads);
router.patch('/admin/leads/:id', authenticate, authorize('ADMIN', 'SUPER_ADMIN', 'BUILDER'), ctrl.updateLead);
router.all('/admin/banners', authenticate, authorize('ADMIN', 'SUPER_ADMIN'), ctrl.manageBanners);
router.all('/admin/campaigns', authenticate, authorize('ADMIN', 'SUPER_ADMIN', 'MARKETING_MANAGER'), ctrl.manageCampaigns);
router.all('/admin/projects', authenticate, authorize('ADMIN', 'SUPER_ADMIN'), ctrl.manageProjects);
router.all('/admin/properties', authenticate, authorize('ADMIN', 'SUPER_ADMIN'), ctrl.manageProperties);

module.exports = router;
