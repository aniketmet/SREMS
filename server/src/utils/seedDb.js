require('dotenv').config();

const sequelize = require('../config/database');
const {
  User,
  Builder,
  Project,
  Property,
  Amenity,
  Banner,
  Lead,
} = require('../models');

const { hashPassword } = require('../utils/auth');

const AMENITIES = [
  { name: 'Swimming Pool', category: 'Recreation' },
  { name: 'Gym', category: 'Recreation' },
  { name: 'Parking', category: 'Essential' },
  { name: 'Clubhouse', category: 'Essential' },
  { name: 'Garden', category: 'Essential' },
  { name: 'Security', category: 'Essential' },
  { name: 'Power Backup', category: 'Essential' },
  { name: 'Lift', category: 'Essential' },
  { name: 'Children Play Area', category: 'Essential' },
  { name: 'Jogging Track', category: 'Recreation' },
  { name: 'Indoor Games', category: 'Recreation' },
  { name: 'CCTV', category: 'Security' },
  { name: 'Internal Roads', category: 'Infrastructure' },
  { name: 'Water Supply', category: 'Infrastructure' },
  { name: 'Electricity', category: 'Infrastructure' },
];

const PROJECTS = [
  {
    name: 'Arises Godavari Heights',
    locality: 'Gangapur Road',
    city: 'Nashik',
    state: 'Maharashtra',
    type: 'APARTMENT',
    status: 'NEW_LAUNCH',
    minPrice: 3800000,
    maxPrice: 7800000,
    configs: ['1 BHK', '2 BHK', '3 BHK'],
    description:
      'A premium residential apartment community designed for modern urban living in Nashik.',
    shortDescription: 'Modern apartments on Gangapur Road, Nashik',
    coverImage:
      'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=1200&q=80',
    latitude: 20.0059,
    longitude: 73.7268,
    amenities: [
      'Swimming Pool',
      'Gym',
      'Parking',
      'Clubhouse',
      'Garden',
      'Security',
      'Power Backup',
      'Lift',
      'Children Play Area',
      'CCTV',
    ],
    properties: [
      {
        title: '1 BHK Residence at Arises Godavari Heights',
        configuration: '1 BHK',
        bedrooms: 1,
        bathrooms: 1,
        areaSqft: 680,
        price: 3900000,
        parking: 1,
        furnishing: 'UNFURNISHED',
      },
      {
        title: '2 BHK Residence at Arises Godavari Heights',
        configuration: '2 BHK',
        bedrooms: 2,
        bathrooms: 2,
        areaSqft: 1050,
        price: 5650000,
        parking: 1,
        furnishing: 'UNFURNISHED',
      },
      {
        title: '3 BHK Residence at Arises Godavari Heights',
        configuration: '3 BHK',
        bedrooms: 3,
        bathrooms: 3,
        areaSqft: 1420,
        price: 7450000,
        parking: 2,
        furnishing: 'SEMI_FURNISHED',
      },
    ],
  },

  {
    name: 'Arises Vineyard Villas',
    locality: 'Makhmalabad',
    city: 'Nashik',
    state: 'Maharashtra',
    type: 'VILLA',
    status: 'ONGOING',
    minPrice: 12500000,
    maxPrice: 21000000,
    configs: ['3 BHK', '4 BHK'],
    description:
      'A spacious villa community concept offering private outdoor spaces and premium lifestyle amenities.',
    shortDescription: 'Premium villas in Makhmalabad, Nashik',
    coverImage:
      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1200&q=80',
    latitude: 20.0189,
    longitude: 73.7508,
    amenities: [
      'Parking',
      'Garden',
      'Security',
      'Clubhouse',
      'Children Play Area',
      'CCTV',
      'Power Backup',
    ],
    properties: [
      {
        title: '3 BHK Villa at Arises Vineyard Villas',
        configuration: '3 BHK',
        bedrooms: 3,
        bathrooms: 3,
        areaSqft: 1850,
        price: 13500000,
        parking: 2,
        furnishing: 'SEMI_FURNISHED',
      },
      {
        title: '4 BHK Villa at Arises Vineyard Villas',
        configuration: '4 BHK',
        bedrooms: 4,
        bathrooms: 4,
        areaSqft: 2400,
        price: 17200000,
        parking: 2,
        furnishing: 'SEMI_FURNISHED',
      },
      {
        title: '4 BHK Premium Villa at Arises Vineyard Villas',
        configuration: '4 BHK',
        bedrooms: 4,
        bathrooms: 5,
        areaSqft: 2850,
        price: 19800000,
        parking: 3,
        furnishing: 'SEMI_FURNISHED',
      },
    ],
  },

  {
    name: 'Arises TechPark Residences',
    locality: 'Hinjewadi',
    city: 'Pune',
    state: 'Maharashtra',
    type: 'APARTMENT',
    status: 'NEW_LAUNCH',
    minPrice: 6200000,
    maxPrice: 10500000,
    configs: ['2 BHK', '3 BHK'],
    description:
      'Contemporary apartments designed for professionals seeking convenient access to Pune IT corridors.',
    shortDescription: 'Smart urban apartments in Hinjewadi, Pune',
    coverImage:
      'https://images.unsplash.com/photo-1494526585095-c41746248156?w=1200&q=80',
    latitude: 18.5912,
    longitude: 73.7389,
    amenities: [
      'Swimming Pool',
      'Gym',
      'Parking',
      'Clubhouse',
      'Security',
      'Power Backup',
      'Lift',
      'CCTV',
      'Jogging Track',
    ],
    properties: [
      {
        title: '2 BHK Residence at Arises TechPark Residences',
        configuration: '2 BHK',
        bedrooms: 2,
        bathrooms: 2,
        areaSqft: 1080,
        price: 6800000,
        parking: 1,
        furnishing: 'UNFURNISHED',
      },
      {
        title: '2 BHK Premium Residence at Arises TechPark Residences',
        configuration: '2 BHK',
        bedrooms: 2,
        bathrooms: 2,
        areaSqft: 1220,
        price: 7950000,
        parking: 1,
        furnishing: 'SEMI_FURNISHED',
      },
      {
        title: '3 BHK Residence at Arises TechPark Residences',
        configuration: '3 BHK',
        bedrooms: 3,
        bathrooms: 3,
        areaSqft: 1480,
        price: 9800000,
        parking: 2,
        furnishing: 'SEMI_FURNISHED',
      },
    ],
  },

  {
    name: 'Arises Baner Sky Villas',
    locality: 'Baner',
    city: 'Pune',
    state: 'Maharashtra',
    type: 'VILLA',
    status: 'ONGOING',
    minPrice: 14500000,
    maxPrice: 24000000,
    configs: ['3 BHK', '4 BHK'],
    description:
      'An upscale villa community concept combining privacy, spacious layouts and premium amenities in Baner.',
    shortDescription: 'Luxury villas in Baner, Pune',
    coverImage:
      'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&q=80',
    latitude: 18.559,
    longitude: 73.7868,
    amenities: [
      'Parking',
      'Garden',
      'Security',
      'Clubhouse',
      'Children Play Area',
      'CCTV',
      'Power Backup',
      'Gym',
    ],
    properties: [
      {
        title: '3 BHK Villa at Arises Baner Sky Villas',
        configuration: '3 BHK',
        bedrooms: 3,
        bathrooms: 3,
        areaSqft: 1900,
        price: 15200000,
        parking: 2,
        furnishing: 'SEMI_FURNISHED',
      },
      {
        title: '4 BHK Villa at Arises Baner Sky Villas',
        configuration: '4 BHK',
        bedrooms: 4,
        bathrooms: 4,
        areaSqft: 2350,
        price: 18800000,
        parking: 2,
        furnishing: 'SEMI_FURNISHED',
      },
      {
        title: '4 BHK Premium Villa at Arises Baner Sky Villas',
        configuration: '4 BHK',
        bedrooms: 4,
        bathrooms: 5,
        areaSqft: 2700,
        price: 22500000,
        parking: 3,
        furnishing: 'SEMI_FURNISHED',
      },
    ],
  },

  {
    name: 'Arises Metro Square',
    locality: 'Andheri East',
    city: 'Mumbai',
    state: 'Maharashtra',
    type: 'COMMERCIAL',
    status: 'COMPLETED',
    minPrice: 9500000,
    maxPrice: 32000000,
    configs: ['Office', 'Retail'],
    description:
      'A fictional commercial showcase project featuring modern office and retail spaces for the presentation demo.',
    shortDescription: 'Commercial office and retail spaces in Andheri East',
    coverImage:
      'https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=1200&q=80',
    latitude: 19.1136,
    longitude: 72.8697,
    amenities: [
      'Parking',
      'Security',
      'Power Backup',
      'Lift',
      'CCTV',
    ],
    properties: [
      {
        title: 'Office Space at Arises Metro Square',
        configuration: 'Office',
        bedrooms: 0,
        bathrooms: 1,
        areaSqft: 950,
        price: 10500000,
        parking: 1,
        furnishing: 'UNFURNISHED',
      },
      {
        title: 'Premium Office at Arises Metro Square',
        configuration: 'Office',
        bedrooms: 0,
        bathrooms: 2,
        areaSqft: 1450,
        price: 16200000,
        parking: 2,
        furnishing: 'SEMI_FURNISHED',
      },
      {
        title: 'Retail Space at Arises Metro Square',
        configuration: 'Retail',
        bedrooms: 0,
        bathrooms: 2,
        areaSqft: 1800,
        price: 22500000,
        parking: 2,
        furnishing: 'UNFURNISHED',
      },
    ],
  },

  {
    name: 'Arises Palm Grove Plots',
    locality: 'Panvel',
    city: 'Mumbai',
    state: 'Maharashtra',
    type: 'PLOT',
    status: 'ONGOING',
    minPrice: 2800000,
    maxPrice: 6500000,
    configs: ['Residential Plot'],
    description:
      'A fictional plotted-development showcase project for demonstrating land-property search and filtering.',
    shortDescription: 'Residential plots in Panvel',
    coverImage:
      'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=1200&q=80',
    latitude: 18.9894,
    longitude: 73.1175,
    amenities: [
      'Security',
      'Internal Roads',
      'Water Supply',
      'Electricity',
      'CCTV',
      'Garden',
    ],
    properties: [
      {
        title: '1200 Sq Ft Residential Plot at Arises Palm Grove Plots',
        configuration: 'Residential Plot',
        bedrooms: 0,
        bathrooms: 0,
        areaSqft: 1200,
        price: 3000000,
        parking: 0,
        furnishing: 'UNFURNISHED',
      },
      {
        title: '1800 Sq Ft Residential Plot at Arises Palm Grove Plots',
        configuration: 'Residential Plot',
        bedrooms: 0,
        bathrooms: 0,
        areaSqft: 1800,
        price: 4500000,
        parking: 0,
        furnishing: 'UNFURNISHED',
      },
      {
        title: '2400 Sq Ft Residential Plot at Arises Palm Grove Plots',
        configuration: 'Residential Plot',
        bedrooms: 0,
        bathrooms: 0,
        areaSqft: 2400,
        price: 6100000,
        parking: 0,
        furnishing: 'UNFURNISHED',
      },
    ],
  },
];

function slugify(value) {
  return value
    .toLowerCase()
    .trim()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '');
}

async function seed() {
  try {
    // Basic configuration validation
    const requiredEnv = [
      'ADMIN_EMAIL',
      'ADMIN_PASSWORD',
      'ADMIN_NAME',
      'BUILDER_EMAIL',
      'BUILDER_PASSWORD',
      'BUILDER_NAME',
      'BUILDER_COMPANY',
      'BUILDER_PHONE',
      'BUILDER_CITY',
    ];

    const missingEnv = requiredEnv.filter(
      (key) => !process.env[key] || !process.env[key].trim()
    );

    if (missingEnv.length) {
      throw new Error(
        `Missing required environment variables: ${missingEnv.join(', ')}`
      );
    }

    await sequelize.authenticate();

    // IMPORTANT:
    // This deletes the existing SmartEstate database contents.
    // A backup has already been created before this change.
    await sequelize.sync({ force: true });

    console.log('Database reset and synced');

    const amenities = await Amenity.bulkCreate(AMENITIES);

    // =========================
    // ADMIN USER
    // =========================
    await User.create({
      email: process.env.ADMIN_EMAIL.trim().toLowerCase(),
      password: await hashPassword(process.env.ADMIN_PASSWORD),
      name: process.env.ADMIN_NAME.trim(),
      role: 'ADMIN',
    });

    // =========================
    // BUILDER USER
    // =========================
    const builderUser = await User.create({
      email: process.env.BUILDER_EMAIL.trim().toLowerCase(),
      password: await hashPassword(process.env.BUILDER_PASSWORD),
      name: process.env.BUILDER_NAME.trim(),
      role: 'BUILDER',
      phone: process.env.BUILDER_PHONE.trim(),
    });

    // =========================
    // BUILDER PROFILE
    // =========================
    const builder = await Builder.create({
      userId: builderUser.id,
      companyName: process.env.BUILDER_COMPANY.trim(),
      slug: slugify(process.env.BUILDER_COMPANY),
      establishedYear: 2010,
      description:
        'Arises Real Estate is a fictional presentation/demo builder profile created for SmartEstate.',
      website: null,
      email: process.env.BUILDER_EMAIL.trim().toLowerCase(),
      phone: process.env.BUILDER_PHONE.trim(),
      city: process.env.BUILDER_CITY.trim(),
      state: 'Maharashtra',
      isVerified: true,
      isFeatured: true,
      rating: 4.8,
      socialLinks: {},
      awards: [],
    });

    // =========================
    // PROJECTS + PROPERTIES
    // =========================
    for (const projectData of PROJECTS) {
      const project = await Project.create({
        builderId: builder.id,
        name: projectData.name,
        slug: slugify(projectData.name),
        description: projectData.description,
        shortDescription: projectData.shortDescription,
        propertyType: projectData.type,
        status: projectData.status,
        constructionStatus:
          projectData.status === 'COMPLETED'
            ? 'COMPLETED'
            : 'UNDER_CONSTRUCTION',
        city: projectData.city,
        locality: projectData.locality,
        state: projectData.state,
        minPrice: projectData.minPrice,
        maxPrice: projectData.maxPrice,
        configurations: projectData.configs,
        coverImage: projectData.coverImage,
        isFeatured:
          projectData.status === 'NEW_LAUNCH' ||
          projectData.name === 'Arises Godavari Heights',
        isActive: true,
        latitude: projectData.latitude,
        longitude: projectData.longitude,
        viewCount: 0,
      });

      // Attach the project's selected amenities
      const projectAmenities = amenities.filter((amenity) =>
        projectData.amenities.includes(amenity.name)
      );

      if (projectAmenities.length) {
        await project.setAmenities(projectAmenities);
      }

      // Create fixed, deterministic properties
      for (const propertyData of projectData.properties) {
        const usableArea = Number(propertyData.areaSqft) || 1;

        await Property.create({
          projectId: project.id,
          builderId: builder.id,
          title: propertyData.title,
          slug: slugify(propertyData.title),
          propertyType: projectData.type,
          configuration: propertyData.configuration,
          bedrooms: propertyData.bedrooms,
          bathrooms: propertyData.bathrooms,
          areaSqft: propertyData.areaSqft,
          price: propertyData.price,
          pricePerSqft: Math.round(propertyData.price / usableArea),
          parking: propertyData.parking,
          furnishing: propertyData.furnishing,
          constructionStatus:
            projectData.status === 'COMPLETED'
              ? 'COMPLETED'
              : 'UNDER_CONSTRUCTION',
          description:
            `${propertyData.configuration} ${projectData.type.toLowerCase()} ` +
            `in ${projectData.name}, ${projectData.locality}, ${projectData.city}.`,
          coverImage: projectData.coverImage,
          city: projectData.city,
          locality: projectData.locality,
          isAvailable: true,
          isFeatured:
            propertyData.price ===
            Math.min(...projectData.properties.map((p) => p.price)),
          viewCount: 0,
        });
      }
    }

    // =========================
    // HOMEPAGE BANNER
    // =========================
    await Banner.create({
      title: 'ARISES REAL ESTATE — NEW PROJECTS',
      description:
        'Explore apartments, villas, commercial spaces and plotted developments across Nashik, Pune and Mumbai.',
      imageUrl:
        'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=1200&q=80',
      ctaText: 'Explore Projects',
      isActive: true,
      priority: 10,
      placement: 'HOMEPAGE',
    });

    // =========================
    // DEMO LEAD
    // =========================
    await Lead.create({
      name: 'Demo Visitor',
      phone: '+91 9000000000',
      email: 'demo.visitor@smartestate.local',
      preferredLocation: 'Nashik',
      budget: 7000000,
      source: 'WEBSITE',
      preferredContactMethod: 'EMAIL',
      consentStatus: 'OPTED_IN',
      consentTypes: [
        {
          channel: 'EMAIL',
          purpose: 'demo_property_updates',
        },
      ],
      status: 'NEW',
      message:
        'Demo inquiry for presentation purposes — interested in a 2 BHK apartment in Nashik.',
    });

    console.log('\nSeed completed successfully!');
    console.log(`Admin: ${process.env.ADMIN_EMAIL}`);
    console.log(`Builder: ${process.env.BUILDER_EMAIL}`);
    console.log(`Projects created: ${PROJECTS.length}`);
    console.log(
      `Properties created: ${PROJECTS.reduce(
        (total, project) => total + project.properties.length,
        0
      )}`
    );
    console.log(
      '\nNOTE: All project/property records in this seed are fictional demo data for presentation purposes.'
    );

    process.exit(0);
  } catch (err) {
    console.error('Seed failed:', err);
    process.exit(1);
  }
}

seed();