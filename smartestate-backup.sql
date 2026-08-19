--
-- PostgreSQL database dump
--

\restrict sgyXrdQUeKABZS8tp3AXjz3Qat5pafr5HmTuqnEeUZDKckupmipK2hebPHC6DWT

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: enum_ai_messages_role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_ai_messages_role AS ENUM (
    'user',
    'assistant',
    'system'
);


ALTER TYPE public.enum_ai_messages_role OWNER TO postgres;

--
-- Name: enum_banners_placement; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_banners_placement AS ENUM (
    'HOMEPAGE',
    'PROJECTS',
    'PROPERTIES',
    'GLOBAL'
);


ALTER TYPE public.enum_banners_placement OWNER TO postgres;

--
-- Name: enum_campaign_recipients_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_campaign_recipients_status AS ENUM (
    'PENDING',
    'SENT',
    'DELIVERED',
    'OPENED',
    'RESPONDED',
    'FAILED',
    'OPTED_OUT'
);


ALTER TYPE public.enum_campaign_recipients_status OWNER TO postgres;

--
-- Name: enum_consents_channel; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_consents_channel AS ENUM (
    'EMAIL',
    'WHATSAPP',
    'SMS',
    'PHONE'
);


ALTER TYPE public.enum_consents_channel OWNER TO postgres;

--
-- Name: enum_leads_consentStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."enum_leads_consentStatus" AS ENUM (
    'PENDING',
    'OPTED_IN',
    'OPTED_OUT'
);


ALTER TYPE public."enum_leads_consentStatus" OWNER TO postgres;

--
-- Name: enum_leads_preferredContactMethod; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."enum_leads_preferredContactMethod" AS ENUM (
    'PHONE',
    'EMAIL',
    'WHATSAPP',
    'ANY'
);


ALTER TYPE public."enum_leads_preferredContactMethod" OWNER TO postgres;

--
-- Name: enum_leads_source; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_leads_source AS ENUM (
    'WEBSITE',
    'AI_ASSISTANT',
    'PROPERTY_PAGE',
    'BROCHURE_REQUEST',
    'CALLBACK_REQUEST',
    'BUILDER_CONTACT',
    'CAMPAIGN',
    'REFERRAL'
);


ALTER TYPE public.enum_leads_source OWNER TO postgres;

--
-- Name: enum_leads_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_leads_status AS ENUM (
    'NEW',
    'CONTACTED',
    'INTERESTED',
    'FOLLOW_UP',
    'QUALIFIED',
    'CONVERTED',
    'LOST'
);


ALTER TYPE public.enum_leads_status OWNER TO postgres;

--
-- Name: enum_outreach_campaigns_channel; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_outreach_campaigns_channel AS ENUM (
    'EMAIL',
    'WHATSAPP',
    'SMS'
);


ALTER TYPE public.enum_outreach_campaigns_channel OWNER TO postgres;

--
-- Name: enum_outreach_campaigns_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_outreach_campaigns_status AS ENUM (
    'DRAFT',
    'SCHEDULED',
    'RUNNING',
    'COMPLETED',
    'CANCELLED'
);


ALTER TYPE public.enum_outreach_campaigns_status OWNER TO postgres;

--
-- Name: enum_projects_constructionStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."enum_projects_constructionStatus" AS ENUM (
    'PLANNING',
    'UNDER_CONSTRUCTION',
    'READY_TO_MOVE',
    'COMPLETED'
);


ALTER TYPE public."enum_projects_constructionStatus" OWNER TO postgres;

--
-- Name: enum_projects_propertyType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."enum_projects_propertyType" AS ENUM (
    'APARTMENT',
    'VILLA',
    'PLOT',
    'COMMERCIAL',
    'MIXED'
);


ALTER TYPE public."enum_projects_propertyType" OWNER TO postgres;

--
-- Name: enum_projects_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_projects_status AS ENUM (
    'UPCOMING',
    'ONGOING',
    'COMPLETED',
    'NEW_LAUNCH'
);


ALTER TYPE public.enum_projects_status OWNER TO postgres;

--
-- Name: enum_properties_constructionStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."enum_properties_constructionStatus" AS ENUM (
    'PLANNING',
    'UNDER_CONSTRUCTION',
    'READY_TO_MOVE',
    'COMPLETED'
);


ALTER TYPE public."enum_properties_constructionStatus" OWNER TO postgres;

--
-- Name: enum_properties_furnishing; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_properties_furnishing AS ENUM (
    'UNFURNISHED',
    'SEMI_FURNISHED',
    'FULLY_FURNISHED'
);


ALTER TYPE public.enum_properties_furnishing OWNER TO postgres;

--
-- Name: enum_properties_propertyType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."enum_properties_propertyType" AS ENUM (
    'APARTMENT',
    'VILLA',
    'PLOT',
    'COMMERCIAL'
);


ALTER TYPE public."enum_properties_propertyType" OWNER TO postgres;

--
-- Name: enum_property_images_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_property_images_type AS ENUM (
    'IMAGE',
    'FLOOR_PLAN',
    'BUILDING_PLAN',
    'VIDEO',
    'TOUR_360',
    'BROCHURE',
    'DRONE'
);


ALTER TYPE public.enum_property_images_type OWNER TO postgres;

--
-- Name: enum_users_role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_users_role AS ENUM (
    'ADMIN',
    'BUILDER',
    'SUPER_ADMIN',
    'MARKETING_MANAGER',
    'CONTENT_MANAGER'
);


ALTER TYPE public.enum_users_role OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ai_conversations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ai_conversations (
    id uuid NOT NULL,
    "sessionId" character varying(255) NOT NULL,
    context jsonb DEFAULT '{}'::jsonb,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.ai_conversations OWNER TO postgres;

--
-- Name: ai_messages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ai_messages (
    id uuid NOT NULL,
    "conversationId" uuid NOT NULL,
    role public.enum_ai_messages_role NOT NULL,
    content text NOT NULL,
    metadata jsonb,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.ai_messages OWNER TO postgres;

--
-- Name: amenities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.amenities (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    icon character varying(255),
    category character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.amenities OWNER TO postgres;

--
-- Name: banners; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.banners (
    id uuid NOT NULL,
    title character varying(255) NOT NULL,
    description character varying(255),
    "imageUrl" character varying(255),
    "projectId" uuid,
    "linkUrl" character varying(255),
    "ctaText" character varying(255) DEFAULT 'Explore Project'::character varying,
    "startDate" timestamp with time zone,
    "endDate" timestamp with time zone,
    "isActive" boolean DEFAULT true,
    priority integer DEFAULT 0,
    placement public.enum_banners_placement DEFAULT 'HOMEPAGE'::public.enum_banners_placement,
    "clickCount" integer DEFAULT 0,
    "impressionCount" integer DEFAULT 0,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.banners OWNER TO postgres;

--
-- Name: builders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.builders (
    id uuid NOT NULL,
    "userId" uuid NOT NULL,
    "companyName" character varying(255) NOT NULL,
    slug character varying(255),
    logo character varying(255),
    "establishedYear" integer,
    description text,
    website character varying(255),
    email character varying(255),
    phone character varying(255),
    address character varying(255),
    city character varying(255),
    state character varying(255),
    "socialLinks" jsonb DEFAULT '{}'::jsonb,
    awards jsonb DEFAULT '[]'::jsonb,
    rating numeric(3,2) DEFAULT 0,
    "isVerified" boolean DEFAULT false,
    "isFeatured" boolean DEFAULT false,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.builders OWNER TO postgres;

--
-- Name: campaign_recipients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.campaign_recipients (
    id uuid NOT NULL,
    "campaignId" uuid NOT NULL,
    "leadId" uuid NOT NULL,
    status public.enum_campaign_recipients_status DEFAULT 'PENDING'::public.enum_campaign_recipients_status,
    "sentAt" timestamp with time zone,
    "deliveredAt" timestamp with time zone,
    "openedAt" timestamp with time zone,
    "respondedAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.campaign_recipients OWNER TO postgres;

--
-- Name: consents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.consents (
    id uuid NOT NULL,
    "leadId" uuid NOT NULL,
    channel public.enum_consents_channel NOT NULL,
    purpose character varying(255) NOT NULL,
    "isGranted" boolean DEFAULT false,
    "grantedAt" timestamp with time zone,
    "revokedAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.consents OWNER TO postgres;

--
-- Name: lead_notes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lead_notes (
    id uuid NOT NULL,
    "leadId" uuid NOT NULL,
    "userId" uuid,
    content text NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.lead_notes OWNER TO postgres;

--
-- Name: leads; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.leads (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    phone character varying(255) NOT NULL,
    email character varying(255),
    "interestedPropertyId" uuid,
    "interestedProjectId" uuid,
    "builderId" uuid,
    budget numeric(15,2),
    "preferredLocation" character varying(255),
    source public.enum_leads_source DEFAULT 'WEBSITE'::public.enum_leads_source,
    "preferredContactMethod" public."enum_leads_preferredContactMethod" DEFAULT 'ANY'::public."enum_leads_preferredContactMethod",
    "consentStatus" public."enum_leads_consentStatus" DEFAULT 'PENDING'::public."enum_leads_consentStatus",
    "consentTypes" jsonb DEFAULT '[]'::jsonb,
    status public.enum_leads_status DEFAULT 'NEW'::public.enum_leads_status,
    notes text,
    message text,
    "assignedTo" uuid,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.leads OWNER TO postgres;

--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    id uuid NOT NULL,
    "userId" uuid,
    type character varying(255) NOT NULL,
    title character varying(255) NOT NULL,
    message text,
    data jsonb,
    "isRead" boolean DEFAULT false,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: outreach_campaigns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.outreach_campaigns (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    channel public.enum_outreach_campaigns_channel DEFAULT 'EMAIL'::public.enum_outreach_campaigns_channel,
    subject character varying(255),
    message text NOT NULL,
    status public.enum_outreach_campaigns_status DEFAULT 'DRAFT'::public.enum_outreach_campaigns_status,
    "scheduledAt" timestamp with time zone,
    "sentCount" integer DEFAULT 0,
    "deliveredCount" integer DEFAULT 0,
    "openedCount" integer DEFAULT 0,
    "respondedCount" integer DEFAULT 0,
    "optedOutCount" integer DEFAULT 0,
    "createdBy" uuid,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.outreach_campaigns OWNER TO postgres;

--
-- Name: project_amenities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project_amenities (
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "projectId" uuid NOT NULL,
    "amenityId" uuid NOT NULL
);


ALTER TABLE public.project_amenities OWNER TO postgres;

--
-- Name: project_views; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project_views (
    id uuid NOT NULL,
    "projectId" uuid NOT NULL,
    "sessionId" character varying(255),
    referrer character varying(255),
    "userAgent" character varying(255),
    "createdAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.project_views OWNER TO postgres;

--
-- Name: projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.projects (
    id uuid NOT NULL,
    "builderId" uuid NOT NULL,
    name character varying(255) NOT NULL,
    slug character varying(255),
    description text,
    "shortDescription" character varying(500),
    "propertyType" public."enum_projects_propertyType" DEFAULT 'APARTMENT'::public."enum_projects_propertyType",
    status public.enum_projects_status DEFAULT 'ONGOING'::public.enum_projects_status,
    "constructionStatus" public."enum_projects_constructionStatus" DEFAULT 'UNDER_CONSTRUCTION'::public."enum_projects_constructionStatus",
    "possessionDate" timestamp with time zone,
    address character varying(255),
    city character varying(255) NOT NULL,
    locality character varying(255),
    state character varying(255),
    pincode character varying(255),
    latitude numeric(10,8),
    longitude numeric(11,8),
    "minPrice" numeric(15,2),
    "maxPrice" numeric(15,2),
    configurations jsonb DEFAULT '[]'::jsonb,
    "coverImage" character varying(255),
    "brochureUrl" character varying(255),
    "videoUrl" character varying(255),
    "tour360Url" character varying(255),
    "seoTitle" character varying(255),
    "seoDescription" character varying(255),
    "seoKeywords" character varying(255),
    "isFeatured" boolean DEFAULT false,
    "isActive" boolean DEFAULT true,
    "viewCount" integer DEFAULT 0,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.projects OWNER TO postgres;

--
-- Name: properties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.properties (
    id uuid NOT NULL,
    "projectId" uuid NOT NULL,
    "builderId" uuid NOT NULL,
    title character varying(255) NOT NULL,
    slug character varying(255),
    "propertyType" public."enum_properties_propertyType" DEFAULT 'APARTMENT'::public."enum_properties_propertyType",
    configuration character varying(255),
    bedrooms integer,
    bathrooms integer,
    "areaSqft" numeric(10,2),
    "carpetArea" numeric(10,2),
    price numeric(15,2) NOT NULL,
    "pricePerSqft" numeric(10,2),
    furnishing public.enum_properties_furnishing DEFAULT 'UNFURNISHED'::public.enum_properties_furnishing,
    parking integer DEFAULT 0,
    floor integer,
    "totalFloors" integer,
    facing character varying(255),
    possession character varying(255),
    "constructionStatus" public."enum_properties_constructionStatus" DEFAULT 'UNDER_CONSTRUCTION'::public."enum_properties_constructionStatus",
    description text,
    "coverImage" character varying(255),
    "isAvailable" boolean DEFAULT true,
    "isFeatured" boolean DEFAULT false,
    "viewCount" integer DEFAULT 0,
    city character varying(255),
    locality character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.properties OWNER TO postgres;

--
-- Name: property_images; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.property_images (
    id uuid NOT NULL,
    "propertyId" uuid,
    "projectId" uuid,
    url character varying(255) NOT NULL,
    "publicId" character varying(255),
    type public.enum_property_images_type DEFAULT 'IMAGE'::public.enum_property_images_type,
    title character varying(255),
    tags jsonb DEFAULT '[]'::jsonb,
    category character varying(255),
    "sortOrder" integer DEFAULT 0,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.property_images OWNER TO postgres;

--
-- Name: property_views; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.property_views (
    id uuid NOT NULL,
    "propertyId" uuid NOT NULL,
    "sessionId" character varying(255),
    referrer character varying(255),
    "userAgent" character varying(255),
    "createdAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.property_views OWNER TO postgres;

--
-- Name: search_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.search_events (
    id uuid NOT NULL,
    "sessionId" character varying(255),
    query text,
    "parsedCriteria" jsonb,
    "isAiSearch" boolean DEFAULT false,
    "resultCount" integer DEFAULT 0,
    filters jsonb,
    "createdAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.search_events OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id uuid NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    phone character varying(255),
    role public.enum_users_role DEFAULT 'BUILDER'::public.enum_users_role,
    "isActive" boolean DEFAULT true,
    avatar character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: visitor_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.visitor_sessions (
    id uuid NOT NULL,
    "sessionId" character varying(255) NOT NULL,
    "currentPage" character varying(255),
    "currentLocality" character varying(255),
    "userAgent" character varying(255),
    "isOnline" boolean DEFAULT true,
    "lastSeenAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public.visitor_sessions OWNER TO postgres;

--
-- Data for Name: ai_conversations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ai_conversations (id, "sessionId", context, "createdAt", "updatedAt") FROM stdin;
6a9bb12a-e51d-4861-b511-e11da8a2e6b8	5f06cb81-ae38-4265-aae9-d40c31d5ed73	{}	2026-08-13 14:28:19.55+05:30	2026-08-13 14:28:19.55+05:30
\.


--
-- Data for Name: ai_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ai_messages (id, "conversationId", role, content, metadata, "createdAt", "updatedAt") FROM stdin;
7aa277d8-4f45-42b3-8a94-c5e7c5991501	6a9bb12a-e51d-4861-b511-e11da8a2e6b8	user	search properties in Pune	\N	2026-08-13 14:28:19.554+05:30	2026-08-13 14:28:19.554+05:30
06c83ca5-a4bf-48d8-9470-1213b6146fa7	6a9bb12a-e51d-4861-b511-e11da8a2e6b8	assistant	I found several properties matching "search properties in Pune". Would you like to filter by budget, location, or amenities? You can also browse our featured projects on the homepage.	\N	2026-08-13 14:28:19.558+05:30	2026-08-13 14:28:19.558+05:30
090abdab-89aa-4622-bd99-3d731fc7bc81	6a9bb12a-e51d-4861-b511-e11da8a2e6b8	user	yes	\N	2026-08-13 14:28:28.866+05:30	2026-08-13 14:28:28.866+05:30
b9b6aa39-74bf-47e9-b117-5ce5aef79753	6a9bb12a-e51d-4861-b511-e11da8a2e6b8	assistant	I found several properties matching "yes". Would you like to filter by budget, location, or amenities? You can also browse our featured projects on the homepage.	\N	2026-08-13 14:28:28.868+05:30	2026-08-13 14:28:28.868+05:30
3ecc4103-dfb8-4fc9-9869-5745d15eea49	6a9bb12a-e51d-4861-b511-e11da8a2e6b8	user	Location : Hinjewadi	\N	2026-08-13 14:29:10.59+05:30	2026-08-13 14:29:10.59+05:30
2d1cc1fb-24d4-4ba1-bfbd-452928c4cebd	6a9bb12a-e51d-4861-b511-e11da8a2e6b8	assistant	I found several properties matching "Location : Hinjewadi". Would you like to filter by budget, location, or amenities? You can also browse our featured projects on the homepage.	\N	2026-08-13 14:29:10.594+05:30	2026-08-13 14:29:10.594+05:30
\.


--
-- Data for Name: amenities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.amenities (id, name, icon, category, "createdAt", "updatedAt") FROM stdin;
d9cbfc98-1b84-4615-9037-48a15b2e6956	Swimming Pool	\N	Recreation	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
fb2dac38-fc7e-4600-8175-6262a4c376e4	Gym	\N	Recreation	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
aa57d2c2-1bdf-4d75-8185-21fd8f771c77	Parking	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
f3684e1f-a52d-44cf-8f21-eb72ea0b3329	Clubhouse	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
d086f396-fa54-4b74-a793-0c5c4a4beb8d	Garden	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
c07344c7-db4d-4cd1-8415-3781b639b672	Security	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
d9aaff69-d4d0-4130-b2db-7dc91ad129c5	Power Backup	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
46b9c4bc-238a-463d-ba45-ab4754dd4ed4	Lift	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
1c615387-c492-47eb-8764-508a6d4ecb6a	Children Play Area	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
5f09c3d4-8de0-4573-952b-879400d3c25e	Jogging Track	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
5a868e13-17a2-47fe-83fb-390f61a5ea17	Indoor Games	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
ca91352d-deae-484d-b794-7a5d37598811	CCTV	\N	Essential	2026-08-13 14:23:47.537+05:30	2026-08-13 14:23:47.537+05:30
\.


--
-- Data for Name: banners; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.banners (id, title, description, "imageUrl", "projectId", "linkUrl", "ctaText", "startDate", "endDate", "isActive", priority, placement, "clickCount", "impressionCount", "createdAt", "updatedAt") FROM stdin;
1fe25ca7-c359-4b68-baaf-9e43f6e4a845	NEW LAUNCH - Skyline Residency	2 & 3 BHK Apartments in Hinjewadi	https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=1200&q=80	\N	\N	Explore Project	\N	\N	t	10	HOMEPAGE	0	0	2026-08-13 14:23:48.015+05:30	2026-08-13 14:23:48.015+05:30
\.


--
-- Data for Name: builders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.builders (id, "userId", "companyName", slug, logo, "establishedYear", description, website, email, phone, address, city, state, "socialLinks", awards, rating, "isVerified", "isFeatured", "createdAt", "updatedAt") FROM stdin;
a3ebee91-5749-40ac-9612-b7532167e7d7	ffc3ddf3-dbb7-40a4-8f90-45cca253d6d1	ABC Developers	abc-developers	\N	2010	ABC Developers is a trusted name in Pune real estate with over 15 years of experience delivering quality residential and commercial projects.	https://abcdevelopers.com	contact@abcdevelopers.com	+91 9876543210	\N	Pune	Maharashtra	{"facebook": "#", "linkedin": "#", "instagram": "#"}	[{"year": 2024, "title": "Best Builder 2024"}]	4.50	t	t	2026-08-13 14:23:47.985+05:30	2026-08-13 14:23:47.985+05:30
\.


--
-- Data for Name: campaign_recipients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.campaign_recipients (id, "campaignId", "leadId", status, "sentAt", "deliveredAt", "openedAt", "respondedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: consents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.consents (id, "leadId", channel, purpose, "isGranted", "grantedAt", "revokedAt", "createdAt", "updatedAt") FROM stdin;
d519d21f-1c7d-43b2-9e60-1c0ba0dd7584	a73bbeb3-8cc3-4fff-9e7c-a90793af5170	WHATSAPP	property_updates	t	2026-08-13 15:48:16.874+05:30	\N	2026-08-13 15:48:16.874+05:30	2026-08-13 15:48:16.874+05:30
\.


--
-- Data for Name: lead_notes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lead_notes (id, "leadId", "userId", content, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: leads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.leads (id, name, phone, email, "interestedPropertyId", "interestedProjectId", "builderId", budget, "preferredLocation", source, "preferredContactMethod", "consentStatus", "consentTypes", status, notes, message, "assignedTo", "createdAt", "updatedAt") FROM stdin;
d22c7311-86ff-495e-a59a-0dd64fb6b55a	Rahul Sharma	+91 9988776655	rahul@example.com	\N	\N	\N	8000000.00	Hinjewadi	WEBSITE	WHATSAPP	OPTED_IN	[{"channel": "WHATSAPP", "purpose": "property_updates"}]	NEW	\N	Interested in 2 BHK near IT parks	\N	2026-08-13 14:23:48.016+05:30	2026-08-13 14:23:48.016+05:30
a73bbeb3-8cc3-4fff-9e7c-a90793af5170	Aniket Deshmukh	7972064071	aniketdeshmukhsoul0@gmail.com	\N	\N	\N	2000000.00	\N	WEBSITE	ANY	OPTED_IN	[{"channel": "WHATSAPP", "purpose": "property_updates"}]	NEW	\N	I want the villa in Nashik near Gangapur Road	\N	2026-08-13 15:48:16.853+05:30	2026-08-13 15:48:16.853+05:30
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (id, "userId", type, title, message, data, "isRead", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: outreach_campaigns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.outreach_campaigns (id, name, channel, subject, message, status, "scheduledAt", "sentCount", "deliveredCount", "openedCount", "respondedCount", "optedOutCount", "createdBy", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: project_amenities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project_amenities ("createdAt", "updatedAt", "projectId", "amenityId") FROM stdin;
2026-08-13 14:23:47.993+05:30	2026-08-13 14:23:47.993+05:30	8ad41e05-4124-4e10-a770-a2da628dda2d	d9cbfc98-1b84-4615-9037-48a15b2e6956
2026-08-13 14:23:47.993+05:30	2026-08-13 14:23:47.993+05:30	8ad41e05-4124-4e10-a770-a2da628dda2d	fb2dac38-fc7e-4600-8175-6262a4c376e4
2026-08-13 14:23:47.993+05:30	2026-08-13 14:23:47.993+05:30	8ad41e05-4124-4e10-a770-a2da628dda2d	aa57d2c2-1bdf-4d75-8185-21fd8f771c77
2026-08-13 14:23:47.993+05:30	2026-08-13 14:23:47.993+05:30	8ad41e05-4124-4e10-a770-a2da628dda2d	f3684e1f-a52d-44cf-8f21-eb72ea0b3329
2026-08-13 14:23:47.993+05:30	2026-08-13 14:23:47.993+05:30	8ad41e05-4124-4e10-a770-a2da628dda2d	d086f396-fa54-4b74-a793-0c5c4a4beb8d
2026-08-13 14:23:47.993+05:30	2026-08-13 14:23:47.993+05:30	8ad41e05-4124-4e10-a770-a2da628dda2d	c07344c7-db4d-4cd1-8415-3781b639b672
2026-08-13 14:23:47.993+05:30	2026-08-13 14:23:47.993+05:30	8ad41e05-4124-4e10-a770-a2da628dda2d	d9aaff69-d4d0-4130-b2db-7dc91ad129c5
2026-08-13 14:23:47.993+05:30	2026-08-13 14:23:47.993+05:30	8ad41e05-4124-4e10-a770-a2da628dda2d	46b9c4bc-238a-463d-ba45-ab4754dd4ed4
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	d9cbfc98-1b84-4615-9037-48a15b2e6956
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	fb2dac38-fc7e-4600-8175-6262a4c376e4
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	aa57d2c2-1bdf-4d75-8185-21fd8f771c77
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	f3684e1f-a52d-44cf-8f21-eb72ea0b3329
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	d086f396-fa54-4b74-a793-0c5c4a4beb8d
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	c07344c7-db4d-4cd1-8415-3781b639b672
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	d9aaff69-d4d0-4130-b2db-7dc91ad129c5
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	46b9c4bc-238a-463d-ba45-ab4754dd4ed4
2026-08-13 14:23:47.999+05:30	2026-08-13 14:23:47.999+05:30	2d800396-c42e-4059-b1b1-d35859496a37	1c615387-c492-47eb-8764-508a6d4ecb6a
2026-08-13 14:23:48.004+05:30	2026-08-13 14:23:48.004+05:30	095e1392-6626-4105-a5d1-edd8cbdd120c	d9cbfc98-1b84-4615-9037-48a15b2e6956
2026-08-13 14:23:48.004+05:30	2026-08-13 14:23:48.004+05:30	095e1392-6626-4105-a5d1-edd8cbdd120c	fb2dac38-fc7e-4600-8175-6262a4c376e4
2026-08-13 14:23:48.004+05:30	2026-08-13 14:23:48.004+05:30	095e1392-6626-4105-a5d1-edd8cbdd120c	aa57d2c2-1bdf-4d75-8185-21fd8f771c77
2026-08-13 14:23:48.004+05:30	2026-08-13 14:23:48.004+05:30	095e1392-6626-4105-a5d1-edd8cbdd120c	f3684e1f-a52d-44cf-8f21-eb72ea0b3329
2026-08-13 14:23:48.004+05:30	2026-08-13 14:23:48.004+05:30	095e1392-6626-4105-a5d1-edd8cbdd120c	d086f396-fa54-4b74-a793-0c5c4a4beb8d
2026-08-13 14:23:48.004+05:30	2026-08-13 14:23:48.004+05:30	095e1392-6626-4105-a5d1-edd8cbdd120c	c07344c7-db4d-4cd1-8415-3781b639b672
2026-08-13 14:23:48.004+05:30	2026-08-13 14:23:48.004+05:30	095e1392-6626-4105-a5d1-edd8cbdd120c	d9aaff69-d4d0-4130-b2db-7dc91ad129c5
2026-08-13 14:23:48.007+05:30	2026-08-13 14:23:48.007+05:30	07f2ae0c-602a-4641-811d-9d400b0b35fe	d9cbfc98-1b84-4615-9037-48a15b2e6956
2026-08-13 14:23:48.007+05:30	2026-08-13 14:23:48.007+05:30	07f2ae0c-602a-4641-811d-9d400b0b35fe	fb2dac38-fc7e-4600-8175-6262a4c376e4
2026-08-13 14:23:48.007+05:30	2026-08-13 14:23:48.007+05:30	07f2ae0c-602a-4641-811d-9d400b0b35fe	aa57d2c2-1bdf-4d75-8185-21fd8f771c77
2026-08-13 14:23:48.007+05:30	2026-08-13 14:23:48.007+05:30	07f2ae0c-602a-4641-811d-9d400b0b35fe	f3684e1f-a52d-44cf-8f21-eb72ea0b3329
2026-08-13 14:23:48.007+05:30	2026-08-13 14:23:48.007+05:30	07f2ae0c-602a-4641-811d-9d400b0b35fe	d086f396-fa54-4b74-a793-0c5c4a4beb8d
2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	d9cbfc98-1b84-4615-9037-48a15b2e6956
2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	fb2dac38-fc7e-4600-8175-6262a4c376e4
2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	aa57d2c2-1bdf-4d75-8185-21fd8f771c77
2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	f3684e1f-a52d-44cf-8f21-eb72ea0b3329
2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	d086f396-fa54-4b74-a793-0c5c4a4beb8d
2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	c07344c7-db4d-4cd1-8415-3781b639b672
2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	d9aaff69-d4d0-4130-b2db-7dc91ad129c5
2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	46b9c4bc-238a-463d-ba45-ab4754dd4ed4
2026-08-13 14:23:48.014+05:30	2026-08-13 14:23:48.014+05:30	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	d9cbfc98-1b84-4615-9037-48a15b2e6956
2026-08-13 14:23:48.014+05:30	2026-08-13 14:23:48.014+05:30	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	fb2dac38-fc7e-4600-8175-6262a4c376e4
2026-08-13 14:23:48.014+05:30	2026-08-13 14:23:48.014+05:30	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	aa57d2c2-1bdf-4d75-8185-21fd8f771c77
2026-08-13 14:23:48.014+05:30	2026-08-13 14:23:48.014+05:30	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	f3684e1f-a52d-44cf-8f21-eb72ea0b3329
2026-08-13 14:23:48.014+05:30	2026-08-13 14:23:48.014+05:30	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	d086f396-fa54-4b74-a793-0c5c4a4beb8d
2026-08-13 14:23:48.014+05:30	2026-08-13 14:23:48.014+05:30	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	c07344c7-db4d-4cd1-8415-3781b639b672
2026-08-13 14:23:48.014+05:30	2026-08-13 14:23:48.014+05:30	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	d9aaff69-d4d0-4130-b2db-7dc91ad129c5
2026-08-13 14:23:48.014+05:30	2026-08-13 14:23:48.014+05:30	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	46b9c4bc-238a-463d-ba45-ab4754dd4ed4
\.


--
-- Data for Name: project_views; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project_views (id, "projectId", "sessionId", referrer, "userAgent", "createdAt") FROM stdin;
\.


--
-- Data for Name: projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.projects (id, "builderId", name, slug, description, "shortDescription", "propertyType", status, "constructionStatus", "possessionDate", address, city, locality, state, pincode, latitude, longitude, "minPrice", "maxPrice", configurations, "coverImage", "brochureUrl", "videoUrl", "tour360Url", "seoTitle", "seoDescription", "seoKeywords", "isFeatured", "isActive", "viewCount", "createdAt", "updatedAt") FROM stdin;
8ad41e05-4124-4e10-a770-a2da628dda2d	a3ebee91-5749-40ac-9612-b7532167e7d7	Skyline Residency	skyline-residency	Skyline Residency is a premium apartment project in Hinjewadi, Pune. Offering 2 BHK and 3 BHK configurations with world-class amenities.	Premium apartment in Hinjewadi	APARTMENT	NEW_LAUNCH	UNDER_CONSTRUCTION	\N	\N	Pune	Hinjewadi	Maharashtra	\N	18.59120000	73.73890000	5500000.00	9500000.00	["2 BHK", "3 BHK"]	https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800&q=80	\N	\N	\N	\N	\N	\N	t	t	0	2026-08-13 14:23:47.989+05:30	2026-08-13 14:23:47.989+05:30
2d800396-c42e-4059-b1b1-d35859496a37	a3ebee91-5749-40ac-9612-b7532167e7d7	Green Valley	green-valley	Green Valley is a premium apartment project in Baner, Pune. Offering 2 BHK and 3 BHK and 4 BHK configurations with world-class amenities.	Premium apartment in Baner	APARTMENT	ONGOING	UNDER_CONSTRUCTION	\N	\N	Pune	Baner	Maharashtra	\N	18.59120000	73.73890000	7200000.00	12000000.00	["2 BHK", "3 BHK", "4 BHK"]	https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800&q=80	\N	\N	\N	\N	\N	\N	f	t	0	2026-08-13 14:23:47.997+05:30	2026-08-13 14:23:47.997+05:30
095e1392-6626-4105-a5d1-edd8cbdd120c	a3ebee91-5749-40ac-9612-b7532167e7d7	Urban Heights	urban-heights	Urban Heights is a premium apartment project in Wakad, Pune. Offering 1 BHK and 2 BHK configurations with world-class amenities.	Premium apartment in Wakad	APARTMENT	ONGOING	UNDER_CONSTRUCTION	\N	\N	Pune	Wakad	Maharashtra	\N	18.59120000	73.73890000	4800000.00	7800000.00	["1 BHK", "2 BHK"]	https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800&q=80	\N	\N	\N	\N	\N	\N	f	t	0	2026-08-13 14:23:48.003+05:30	2026-08-13 14:23:48.003+05:30
07f2ae0c-602a-4641-811d-9d400b0b35fe	a3ebee91-5749-40ac-9612-b7532167e7d7	Lakeview Villas	lakeview-villas	Lakeview Villas is a premium villa project in Kharadi, Pune. Offering 3 BHK and 4 BHK configurations with world-class amenities.	Premium villa in Kharadi	VILLA	UPCOMING	UNDER_CONSTRUCTION	\N	\N	Pune	Kharadi	Maharashtra	\N	18.59120000	73.73890000	15000000.00	28000000.00	["3 BHK", "4 BHK"]	https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800&q=80	\N	\N	\N	\N	\N	\N	f	t	0	2026-08-13 14:23:48.006+05:30	2026-08-13 14:23:48.006+05:30
f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	a3ebee91-5749-40ac-9612-b7532167e7d7	Magarpatta Commercial Hub	magarpatta-commercial-hub	Magarpatta Commercial Hub is a premium commercial project in Magarpatta, Pune. Offering Office and Retail configurations with world-class amenities.	Premium commercial in Magarpatta	COMMERCIAL	COMPLETED	COMPLETED	\N	\N	Pune	Magarpatta	Maharashtra	\N	18.59120000	73.73890000	10000000.00	45000000.00	["Office", "Retail"]	https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800&q=80	\N	\N	\N	\N	\N	\N	f	t	0	2026-08-13 14:23:48.009+05:30	2026-08-13 14:23:48.009+05:30
0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	a3ebee91-5749-40ac-9612-b7532167e7d7	Sunrise Plots	sunrise-plots	Sunrise Plots is a premium plot project in Hadapsar, Pune. Offering Residential Plot configurations with world-class amenities.	Premium plot in Hadapsar	PLOT	ONGOING	UNDER_CONSTRUCTION	\N	\N	Pune	Hadapsar	Maharashtra	\N	18.59120000	73.73890000	2500000.00	6000000.00	["Residential Plot"]	https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800&q=80	\N	\N	\N	\N	\N	\N	f	t	0	2026-08-13 14:23:48.013+05:30	2026-08-13 14:23:48.013+05:30
\.


--
-- Data for Name: properties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.properties (id, "projectId", "builderId", title, slug, "propertyType", configuration, bedrooms, bathrooms, "areaSqft", "carpetArea", price, "pricePerSqft", furnishing, parking, floor, "totalFloors", facing, possession, "constructionStatus", description, "coverImage", "isAvailable", "isFeatured", "viewCount", city, locality, "createdAt", "updatedAt") FROM stdin;
9c81935e-bb66-4a77-bdfc-6c8d1de7a086	8ad41e05-4124-4e10-a770-a2da628dda2d	a3ebee91-5749-40ac-9612-b7532167e7d7	2 BHK in Skyline Residency	2-bhk-skyline-residency	APARTMENT	2 BHK	2	2	1150.00	\N	7225276.00	6283.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 2 BHK unit in Skyline Residency, Hinjewadi.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	4530	Pune	Hinjewadi	2026-08-13 14:23:47.995+05:30	2026-08-13 14:23:47.995+05:30
3bda17f1-ef48-4f8b-a0e8-c7bfea3fd9ea	2d800396-c42e-4059-b1b1-d35859496a37	a3ebee91-5749-40ac-9612-b7532167e7d7	2 BHK in Green Valley	2-bhk-green-valley	APARTMENT	2 BHK	2	2	1150.00	\N	9239443.00	8034.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 2 BHK unit in Green Valley, Baner.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	4190	Pune	Baner	2026-08-13 14:23:48+05:30	2026-08-13 14:23:48+05:30
fbda4242-29ab-45ea-a67e-b7263b971e5a	2d800396-c42e-4059-b1b1-d35859496a37	a3ebee91-5749-40ac-9612-b7532167e7d7	3 BHK in Green Valley	3-bhk-green-valley	APARTMENT	3 BHK	3	3	1400.00	\N	8561667.00	6115.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 3 BHK unit in Green Valley, Baner.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	4205	Pune	Baner	2026-08-13 14:23:48.001+05:30	2026-08-13 14:23:48.001+05:30
d5f9ef2c-69cc-4f02-be2d-fa3bc11d2ca2	2d800396-c42e-4059-b1b1-d35859496a37	a3ebee91-5749-40ac-9612-b7532167e7d7	4 BHK in Green Valley	4-bhk-green-valley	APARTMENT	4 BHK	4	4	1650.00	\N	9375854.00	5682.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 4 BHK unit in Green Valley, Baner.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	2036	Pune	Baner	2026-08-13 14:23:48.002+05:30	2026-08-13 14:23:48.002+05:30
6bf594ad-1eaf-4ac0-aed2-b0dce6613d49	095e1392-6626-4105-a5d1-edd8cbdd120c	a3ebee91-5749-40ac-9612-b7532167e7d7	1 BHK in Urban Heights	1-bhk-urban-heights	APARTMENT	1 BHK	1	1	900.00	\N	5045227.00	5606.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 1 BHK unit in Urban Heights, Wakad.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	3649	Pune	Wakad	2026-08-13 14:23:48.005+05:30	2026-08-13 14:23:48.005+05:30
e740b31b-f6da-4e9a-b4a8-b2fc5b4406bb	095e1392-6626-4105-a5d1-edd8cbdd120c	a3ebee91-5749-40ac-9612-b7532167e7d7	2 BHK in Urban Heights	2-bhk-urban-heights	APARTMENT	2 BHK	2	2	1150.00	\N	4925611.00	4283.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 2 BHK unit in Urban Heights, Wakad.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	3891	Pune	Wakad	2026-08-13 14:23:48.005+05:30	2026-08-13 14:23:48.005+05:30
72c8102d-011e-4a32-9097-51cb4984097a	07f2ae0c-602a-4641-811d-9d400b0b35fe	a3ebee91-5749-40ac-9612-b7532167e7d7	3 BHK in Lakeview Villas	3-bhk-lakeview-villas	VILLA	3 BHK	3	3	1400.00	\N	18866698.00	13476.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 3 BHK unit in Lakeview Villas, Kharadi.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	t	4135	Pune	Kharadi	2026-08-13 14:23:48.008+05:30	2026-08-13 14:23:48.008+05:30
a7c60414-f3e4-40ce-9081-e18d36249bc0	07f2ae0c-602a-4641-811d-9d400b0b35fe	a3ebee91-5749-40ac-9612-b7532167e7d7	4 BHK in Lakeview Villas	4-bhk-lakeview-villas	VILLA	4 BHK	4	4	1650.00	\N	15725087.00	9530.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 4 BHK unit in Lakeview Villas, Kharadi.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	3680	Pune	Kharadi	2026-08-13 14:23:48.009+05:30	2026-08-13 14:23:48.009+05:30
013a6fcb-831a-4d33-ab61-1835a9eb9013	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	a3ebee91-5749-40ac-9612-b7532167e7d7	Office in Magarpatta Commercial Hub	office-magarpatta-commercial-hub	COMMERCIAL	Office	2	2	1150.00	\N	24233726.00	21073.00	UNFURNISHED	1	\N	\N	\N	\N	COMPLETED	Spacious Office unit in Magarpatta Commercial Hub, Magarpatta.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	151	Pune	Magarpatta	2026-08-13 14:23:48.011+05:30	2026-08-13 14:23:48.011+05:30
08228f22-432f-48db-aab8-250795c5f34c	f8f1d9a6-4ed8-484a-adcf-14b0e9bb30bc	a3ebee91-5749-40ac-9612-b7532167e7d7	Retail in Magarpatta Commercial Hub	retail-magarpatta-commercial-hub	COMMERCIAL	Retail	2	2	1150.00	\N	22130143.00	19244.00	UNFURNISHED	1	\N	\N	\N	\N	COMPLETED	Spacious Retail unit in Magarpatta Commercial Hub, Magarpatta.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	t	4018	Pune	Magarpatta	2026-08-13 14:23:48.012+05:30	2026-08-13 14:23:48.012+05:30
ecc479be-c393-48ca-9b34-70406f235b52	0b7e79d4-c6e8-4ec0-bc00-5578050ad16d	a3ebee91-5749-40ac-9612-b7532167e7d7	Residential Plot in Sunrise Plots	residential-plot-sunrise-plots	PLOT	Residential Plot	2	2	1150.00	\N	3160222.00	2748.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious Residential Plot unit in Sunrise Plots, Hadapsar.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	3194	Pune	Hadapsar	2026-08-13 14:23:48.015+05:30	2026-08-13 14:23:48.015+05:30
03f00d1d-9ed6-4536-8dec-0320e96aada2	8ad41e05-4124-4e10-a770-a2da628dda2d	a3ebee91-5749-40ac-9612-b7532167e7d7	3 BHK in Skyline Residency	3-bhk-skyline-residency	APARTMENT	3 BHK	3	3	1400.00	\N	7207776.00	5148.00	UNFURNISHED	1	\N	\N	\N	\N	UNDER_CONSTRUCTION	Spacious 3 BHK unit in Skyline Residency, Hinjewadi.	https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800&q=80	t	f	4819	Pune	Hinjewadi	2026-08-13 14:23:47.996+05:30	2026-08-13 16:07:43.724+05:30
\.


--
-- Data for Name: property_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.property_images (id, "propertyId", "projectId", url, "publicId", type, title, tags, category, "sortOrder", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: property_views; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.property_views (id, "propertyId", "sessionId", referrer, "userAgent", "createdAt") FROM stdin;
\.


--
-- Data for Name: search_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.search_events (id, "sessionId", query, "parsedCriteria", "isAiSearch", "resultCount", filters, "createdAt") FROM stdin;
25c447c0-4c32-4dc8-bb34-0a10e11a21a4	5f06cb81-ae38-4265-aae9-d40c31d5ed73	Search properties in pune	{"city": "Pune", "rawQuery": "Search properties in pune"}	t	0	\N	2026-08-13 14:26:48.613+05:30
afd09efc-6ba2-46aa-8a21-372bd4008b72	5f06cb81-ae38-4265-aae9-d40c31d5ed73	Search properties in nashik	{"rawQuery": "Search properties in nashik"}	t	0	\N	2026-08-13 14:27:11.141+05:30
b309da3a-a5bc-40b4-a245-4808e344aaef	5f06cb81-ae38-4265-aae9-d40c31d5ed73	2 BHK apartment in Pune under 80 lakh with parking	{"city": "Pune", "parking": true, "bedrooms": 2, "maxPrice": 8000000, "rawQuery": "2 BHK apartment in Pune under 80 lakh with parking", "propertyType": "APARTMENT"}	t	0	\N	2026-08-13 14:37:33.445+05:30
e9075892-5989-4075-a94f-9524117a0703	5f06cb81-ae38-4265-aae9-d40c31d5ed73	2 BHK apartment in Pune under 80 lakh with parking	{"city": "Pune", "parking": true, "bedrooms": 2, "maxPrice": 8000000, "rawQuery": "2 BHK apartment in Pune under 80 lakh with parking", "propertyType": "APARTMENT"}	t	0	\N	2026-08-13 14:37:36.403+05:30
a3e90158-fa62-4576-b710-8be467a45060	5f06cb81-ae38-4265-aae9-d40c31d5ed73	2 BHK apartment in Pune under 80 lakh with parking	{"city": "Pune", "parking": true, "bedrooms": 2, "maxPrice": 8000000, "rawQuery": "2 BHK apartment in Pune under 80 lakh with parking", "propertyType": "APARTMENT"}	t	0	\N	2026-08-13 14:37:37.93+05:30
bd0cbc57-2c43-4eac-a019-fd8402882679	5f06cb81-ae38-4265-aae9-d40c31d5ed73	2 BHK apartment in Pune under 80 lakh with parking	{"city": "Pune", "parking": true, "bedrooms": 2, "maxPrice": 8000000, "rawQuery": "2 BHK apartment in Pune under 80 lakh with parking", "propertyType": "APARTMENT"}	t	0	\N	2026-08-13 14:37:38.545+05:30
53c596fc-2a13-4a0c-886b-05811864c43c	5f06cb81-ae38-4265-aae9-d40c31d5ed73	2 BHK apartment in Pune under 80 lakh with parking	{"city": "Pune", "parking": true, "bedrooms": 2, "maxPrice": 8000000, "rawQuery": "2 BHK apartment in Pune under 80 lakh with parking", "propertyType": "APARTMENT"}	t	0	\N	2026-08-13 14:37:38.703+05:30
3f42d1f0-f1ee-4147-8dd0-f93cbc8fdd29	demo-session-1	3 BHK apartment in Hinjewadi Pune under 1 crore with gym and parking	{"city": "Pune", "parking": true, "bedrooms": 3, "locality": "Hinjewadi", "maxPrice": 10000000, "rawQuery": "3 BHK apartment in Hinjewadi Pune under 1 crore with gym and parking", "amenities": ["Gym"], "propertyType": "APARTMENT"}	t	0	\N	2026-08-13 16:05:14.566+05:30
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, email, password, name, phone, role, "isActive", avatar, "createdAt", "updatedAt") FROM stdin;
7d2d544e-d78d-4f06-b775-8150379a6320	admin@smartestate.com	$2b$12$pMAdmp2fqVIi0lajIGyaN.5z00B7IQvbXecEur0J6QXb2ERBX73um	Platform Admin	\N	ADMIN	t	\N	2026-08-13 14:23:47.772+05:30	2026-08-13 14:23:47.772+05:30
ffc3ddf3-dbb7-40a4-8f90-45cca253d6d1	builder@abc.com	$2b$12$4KWjZipWZ6mY5R0IuH7kB.11BsMnPnjkaDhztfmerOmqwW4ywLSP2	ABC Developers	+91 9876543210	BUILDER	t	\N	2026-08-13 14:23:47.983+05:30	2026-08-13 14:23:47.983+05:30
\.


--
-- Data for Name: visitor_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.visitor_sessions (id, "sessionId", "currentPage", "currentLocality", "userAgent", "isOnline", "lastSeenAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Name: ai_conversations ai_conversations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_conversations
    ADD CONSTRAINT ai_conversations_pkey PRIMARY KEY (id);


--
-- Name: ai_messages ai_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_messages
    ADD CONSTRAINT ai_messages_pkey PRIMARY KEY (id);


--
-- Name: amenities amenities_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amenities
    ADD CONSTRAINT amenities_name_key UNIQUE (name);


--
-- Name: amenities amenities_name_key1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amenities
    ADD CONSTRAINT amenities_name_key1 UNIQUE (name);


--
-- Name: amenities amenities_name_key2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amenities
    ADD CONSTRAINT amenities_name_key2 UNIQUE (name);


--
-- Name: amenities amenities_name_key3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amenities
    ADD CONSTRAINT amenities_name_key3 UNIQUE (name);


--
-- Name: amenities amenities_name_key4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amenities
    ADD CONSTRAINT amenities_name_key4 UNIQUE (name);


--
-- Name: amenities amenities_name_key5; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amenities
    ADD CONSTRAINT amenities_name_key5 UNIQUE (name);


--
-- Name: amenities amenities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amenities
    ADD CONSTRAINT amenities_pkey PRIMARY KEY (id);


--
-- Name: banners banners_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.banners
    ADD CONSTRAINT banners_pkey PRIMARY KEY (id);


--
-- Name: builders builders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.builders
    ADD CONSTRAINT builders_pkey PRIMARY KEY (id);


--
-- Name: builders builders_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.builders
    ADD CONSTRAINT builders_slug_key UNIQUE (slug);


--
-- Name: builders builders_slug_key1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.builders
    ADD CONSTRAINT builders_slug_key1 UNIQUE (slug);


--
-- Name: builders builders_slug_key2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.builders
    ADD CONSTRAINT builders_slug_key2 UNIQUE (slug);


--
-- Name: builders builders_slug_key3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.builders
    ADD CONSTRAINT builders_slug_key3 UNIQUE (slug);


--
-- Name: builders builders_slug_key4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.builders
    ADD CONSTRAINT builders_slug_key4 UNIQUE (slug);


--
-- Name: builders builders_slug_key5; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.builders
    ADD CONSTRAINT builders_slug_key5 UNIQUE (slug);


--
-- Name: campaign_recipients campaign_recipients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campaign_recipients
    ADD CONSTRAINT campaign_recipients_pkey PRIMARY KEY (id);


--
-- Name: consents consents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.consents
    ADD CONSTRAINT consents_pkey PRIMARY KEY (id);


--
-- Name: lead_notes lead_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lead_notes
    ADD CONSTRAINT lead_notes_pkey PRIMARY KEY (id);


--
-- Name: leads leads_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT leads_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: outreach_campaigns outreach_campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.outreach_campaigns
    ADD CONSTRAINT outreach_campaigns_pkey PRIMARY KEY (id);


--
-- Name: project_amenities project_amenities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_amenities
    ADD CONSTRAINT project_amenities_pkey PRIMARY KEY ("projectId", "amenityId");


--
-- Name: project_views project_views_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_views
    ADD CONSTRAINT project_views_pkey PRIMARY KEY (id);


--
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY (id);


--
-- Name: projects projects_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_slug_key UNIQUE (slug);


--
-- Name: projects projects_slug_key1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_slug_key1 UNIQUE (slug);


--
-- Name: projects projects_slug_key2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_slug_key2 UNIQUE (slug);


--
-- Name: projects projects_slug_key3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_slug_key3 UNIQUE (slug);


--
-- Name: projects projects_slug_key4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_slug_key4 UNIQUE (slug);


--
-- Name: projects projects_slug_key5; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_slug_key5 UNIQUE (slug);


--
-- Name: properties properties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_pkey PRIMARY KEY (id);


--
-- Name: properties properties_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_slug_key UNIQUE (slug);


--
-- Name: properties properties_slug_key1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_slug_key1 UNIQUE (slug);


--
-- Name: properties properties_slug_key2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_slug_key2 UNIQUE (slug);


--
-- Name: properties properties_slug_key3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_slug_key3 UNIQUE (slug);


--
-- Name: properties properties_slug_key4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_slug_key4 UNIQUE (slug);


--
-- Name: properties properties_slug_key5; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT properties_slug_key5 UNIQUE (slug);


--
-- Name: property_images property_images_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.property_images
    ADD CONSTRAINT property_images_pkey PRIMARY KEY (id);


--
-- Name: property_views property_views_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.property_views
    ADD CONSTRAINT property_views_pkey PRIMARY KEY (id);


--
-- Name: search_events search_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.search_events
    ADD CONSTRAINT search_events_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_email_key1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key1 UNIQUE (email);


--
-- Name: users users_email_key2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key2 UNIQUE (email);


--
-- Name: users users_email_key3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key3 UNIQUE (email);


--
-- Name: users users_email_key4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key4 UNIQUE (email);


--
-- Name: users users_email_key5; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key5 UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: visitor_sessions visitor_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visitor_sessions
    ADD CONSTRAINT visitor_sessions_pkey PRIMARY KEY (id);


--
-- Name: visitor_sessions visitor_sessions_sessionId_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visitor_sessions
    ADD CONSTRAINT "visitor_sessions_sessionId_key" UNIQUE ("sessionId");


--
-- Name: visitor_sessions visitor_sessions_sessionId_key1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visitor_sessions
    ADD CONSTRAINT "visitor_sessions_sessionId_key1" UNIQUE ("sessionId");


--
-- Name: visitor_sessions visitor_sessions_sessionId_key2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visitor_sessions
    ADD CONSTRAINT "visitor_sessions_sessionId_key2" UNIQUE ("sessionId");


--
-- Name: visitor_sessions visitor_sessions_sessionId_key3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visitor_sessions
    ADD CONSTRAINT "visitor_sessions_sessionId_key3" UNIQUE ("sessionId");


--
-- Name: visitor_sessions visitor_sessions_sessionId_key4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visitor_sessions
    ADD CONSTRAINT "visitor_sessions_sessionId_key4" UNIQUE ("sessionId");


--
-- Name: visitor_sessions visitor_sessions_sessionId_key5; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visitor_sessions
    ADD CONSTRAINT "visitor_sessions_sessionId_key5" UNIQUE ("sessionId");


--
-- Name: ai_messages ai_messages_conversationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_messages
    ADD CONSTRAINT "ai_messages_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES public.ai_conversations(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: banners banners_projectId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.banners
    ADD CONSTRAINT "banners_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES public.projects(id) ON UPDATE CASCADE;


--
-- Name: builders builders_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.builders
    ADD CONSTRAINT "builders_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: campaign_recipients campaign_recipients_campaignId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campaign_recipients
    ADD CONSTRAINT "campaign_recipients_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES public.outreach_campaigns(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: campaign_recipients campaign_recipients_leadId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campaign_recipients
    ADD CONSTRAINT "campaign_recipients_leadId_fkey" FOREIGN KEY ("leadId") REFERENCES public.leads(id) ON UPDATE CASCADE;


--
-- Name: consents consents_leadId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.consents
    ADD CONSTRAINT "consents_leadId_fkey" FOREIGN KEY ("leadId") REFERENCES public.leads(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: lead_notes lead_notes_leadId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lead_notes
    ADD CONSTRAINT "lead_notes_leadId_fkey" FOREIGN KEY ("leadId") REFERENCES public.leads(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: leads leads_builderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT "leads_builderId_fkey" FOREIGN KEY ("builderId") REFERENCES public.builders(id) ON UPDATE CASCADE;


--
-- Name: leads leads_interestedProjectId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT "leads_interestedProjectId_fkey" FOREIGN KEY ("interestedProjectId") REFERENCES public.projects(id) ON UPDATE CASCADE;


--
-- Name: leads leads_interestedPropertyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT "leads_interestedPropertyId_fkey" FOREIGN KEY ("interestedPropertyId") REFERENCES public.properties(id) ON UPDATE CASCADE;


--
-- Name: notifications notifications_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT "notifications_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE;


--
-- Name: project_amenities project_amenities_amenityId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_amenities
    ADD CONSTRAINT "project_amenities_amenityId_fkey" FOREIGN KEY ("amenityId") REFERENCES public.amenities(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: project_amenities project_amenities_projectId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_amenities
    ADD CONSTRAINT "project_amenities_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES public.projects(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: project_views project_views_projectId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_views
    ADD CONSTRAINT "project_views_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES public.projects(id) ON UPDATE CASCADE;


--
-- Name: projects projects_builderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT "projects_builderId_fkey" FOREIGN KEY ("builderId") REFERENCES public.builders(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: properties properties_builderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT "properties_builderId_fkey" FOREIGN KEY ("builderId") REFERENCES public.builders(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: properties properties_projectId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.properties
    ADD CONSTRAINT "properties_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES public.projects(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: property_images property_images_projectId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.property_images
    ADD CONSTRAINT "property_images_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES public.projects(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: property_images property_images_propertyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.property_images
    ADD CONSTRAINT "property_images_propertyId_fkey" FOREIGN KEY ("propertyId") REFERENCES public.properties(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: property_views property_views_propertyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.property_views
    ADD CONSTRAINT "property_views_propertyId_fkey" FOREIGN KEY ("propertyId") REFERENCES public.properties(id) ON UPDATE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict sgyXrdQUeKABZS8tp3AXjz3Qat5pafr5HmTuqnEeUZDKckupmipK2hebPHC6DWT

