const { Op } = require('sequelize');
const config = require('../config');

let openai = null;
if (config.openai.apiKey) {
  const OpenAI = require('openai');
  openai = new OpenAI({ apiKey: config.openai.apiKey });
}

const FALLBACK_PARSE = (query) => {
  const criteria = { rawQuery: query };
  const budgetMatch = query.match(/(?:under|below|upto|max)\s*[₹]?\s*(\d+(?:\.\d+)?)\s*(lakh|lac|cr|crore)?/i);
  if (budgetMatch) {
    let amount = parseFloat(budgetMatch[1]);
    const unit = (budgetMatch[2] || 'lakh').toLowerCase();
    if (unit.startsWith('cr')) amount *= 10000000;
    else amount *= 100000;
    criteria.maxPrice = amount;
  }
  const bhkMatch = query.match(/(\d+)\s*bhk/i);
  if (bhkMatch) criteria.bedrooms = parseInt(bhkMatch[1]);
  const locations = ['hinjewadi', 'baner', 'wakad', 'kharadi', 'viman nagar', 'magarpatta', 'hadapsar', 'koregaon park'];
  for (const loc of locations) {
    if (query.toLowerCase().includes(loc)) {
      criteria.locality = loc.split(' ').map(w => w.charAt(0).toUpperCase() + w.slice(1)).join(' ');
      break;
    }
  }
  if (/pune/i.test(query)) criteria.city = 'Pune';
  if (/mumbai/i.test(query)) criteria.city = 'Mumbai';
  if (/apartment|flat/i.test(query)) criteria.propertyType = 'APARTMENT';
  if (/villa/i.test(query)) criteria.propertyType = 'VILLA';
  if (/plot/i.test(query)) criteria.propertyType = 'PLOT';
  if (/commercial/i.test(query)) criteria.propertyType = 'COMMERCIAL';
  if (/parking/i.test(query)) criteria.parking = true;
  if (/gym/i.test(query)) criteria.amenities = [...(criteria.amenities || []), 'Gym'];
  if (/pool|swimming/i.test(query)) criteria.amenities = [...(criteria.amenities || []), 'Swimming Pool'];
  return criteria;
};

async function parseNaturalLanguageSearch(query) {
  if (!openai) return FALLBACK_PARSE(query);

  try {
    const response = await openai.chat.completions.create({
      model: 'gpt-4o-mini',
      messages: [
        {
          role: 'system',
          content: `Parse real estate search queries into JSON. Return only valid JSON with fields: city, locality, minPrice, maxPrice, bedrooms, bathrooms, propertyType (APARTMENT|VILLA|PLOT|COMMERCIAL), parking (boolean), amenities (array of strings), furnishing, constructionStatus. Omit unknown fields.`,
        },
        { role: 'user', content: query },
      ],
      temperature: 0.1,
      response_format: { type: 'json_object' },
    });
    return JSON.parse(response.choices[0].message.content);
  } catch {
    return FALLBACK_PARSE(query);
  }
}

function calculateMatchScore(property, criteria) {
  const scores = {};
  let totalWeight = 0;
  let weightedSum = 0;

  if (criteria.maxPrice) {
    const weight = 25;
    totalWeight += weight;
    const price = Number(property.price);
    scores.budget = price <= criteria.maxPrice ? 100 : Math.max(0, 100 - ((price - criteria.maxPrice) / criteria.maxPrice) * 100);
    weightedSum += scores.budget * weight;
  }

  if (criteria.locality || criteria.city) {
    const weight = 25;
    totalWeight += weight;
    const loc = (criteria.locality || criteria.city || '').toLowerCase();
    const propLoc = `${property.locality || ''} ${property.city || ''}`.toLowerCase();
    scores.location = propLoc.includes(loc) ? 95 : 40;
    weightedSum += scores.location * weight;
  }

  if (criteria.bedrooms) {
    const weight = 20;
    totalWeight += weight;
    scores.bedrooms = property.bedrooms === criteria.bedrooms ? 100 : property.bedrooms > criteria.bedrooms ? 80 : 50;
    weightedSum += scores.bedrooms * weight;
  }

  if (criteria.propertyType) {
    const weight = 15;
    totalWeight += weight;
    scores.propertyType = property.propertyType === criteria.propertyType ? 100 : 60;
    weightedSum += scores.propertyType * weight;
  }

  if (criteria.parking) {
    const weight = 15;
    totalWeight += weight;
    scores.parking = property.parking > 0 ? 100 : 0;
    weightedSum += scores.parking * weight;
  }

  const matchScore = totalWeight > 0 ? Math.round(weightedSum / totalWeight) : 75;
  return { matchScore, scores };
}

async function chatWithAssistant(messages, context = {}) {
  if (!openai) {
    const lastMsg = messages[messages.length - 1]?.content || '';
    return {
      content: `I found several properties matching "${lastMsg}". Would you like to filter by budget, location, or amenities? You can also browse our featured projects on the homepage.`,
      properties: [],
    };
  }

  try {
    const systemPrompt = `You are SmartEstate AI, a helpful real estate assistant for an Indian property platform. Answer questions about properties, projects, builders, locations, and amenities using the provided context. Never claim a property is the "best investment" without evidence. Be helpful and concise. Context: ${JSON.stringify(context)}`;

    const response = await openai.chat.completions.create({
      model: 'gpt-4o-mini',
      messages: [{ role: 'system', content: systemPrompt }, ...messages],
      temperature: 0.7,
      max_tokens: 500,
    });

    return { content: response.choices[0].message.content };
  } catch (err) {
    return { content: 'I apologize, but I am temporarily unavailable. Please try browsing our properties or contact us directly.' };
  }
}

async function generateProjectDescription(data) {
  if (!openai) {
    return `${data.name} is a premium ${data.configuration || 'residential'} project located in ${data.location}. Featuring modern amenities including ${(data.amenities || []).join(', ')}, this project offers an exceptional living experience.`;
  }

  const response = await openai.chat.completions.create({
    model: 'gpt-4o-mini',
    messages: [
      { role: 'system', content: 'Generate a professional real estate project description for an Indian market. 2-3 paragraphs.' },
      { role: 'user', content: JSON.stringify(data) },
    ],
    temperature: 0.7,
    max_tokens: 400,
  });
  return response.choices[0].message.content;
}

async function generateSeoContent(data) {
  if (!openai) {
    const slug = data.name.toLowerCase().replace(/\s+/g, '-');
    return {
      seoTitle: `${data.name} - ${data.location} | SmartEstate`,
      seoDescription: `Explore ${data.name} in ${data.location}. View floor plans, amenities, pricing and more.`,
      seoKeywords: `${data.name}, ${data.location}, real estate, apartments`,
      slug,
      socialPreview: `Discover ${data.name} in ${data.location}`,
    };
  }

  const response = await openai.chat.completions.create({
    model: 'gpt-4o-mini',
    messages: [
      { role: 'system', content: 'Generate SEO metadata as JSON with fields: seoTitle, seoDescription, seoKeywords, slug, socialPreview' },
      { role: 'user', content: JSON.stringify(data) },
    ],
    response_format: { type: 'json_object' },
    temperature: 0.5,
  });
  return JSON.parse(response.choices[0].message.content);
}

async function compareProperties(properties, userRequirements = {}) {
  if (!openai) {
    const best = properties.reduce((a, b) => (Number(a.price) < Number(b.price) ? a : b));
    return {
      summary: `${best.title} offers competitive pricing at ₹${Number(best.price).toLocaleString('en-IN')} among your selected properties.`,
      recommendation: best.id,
    };
  }

  const response = await openai.chat.completions.create({
    model: 'gpt-4o-mini',
    messages: [
      {
        role: 'system',
        content: 'Compare real estate properties objectively. Explain trade-offs. Do not make unsupported investment claims. Return JSON with summary (string) and recommendation (property id).',
      },
      { role: 'user', content: JSON.stringify({ properties, userRequirements }) },
    ],
    response_format: { type: 'json_object' },
    temperature: 0.3,
  });
  return JSON.parse(response.choices[0].message.content);
}

module.exports = {
  parseNaturalLanguageSearch,
  calculateMatchScore,
  chatWithAssistant,
  generateProjectDescription,
  generateSeoContent,
  compareProperties,
};
