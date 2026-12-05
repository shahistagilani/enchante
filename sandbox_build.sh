#!/bin/bash
# enchante v2
set -e
mkdir -p "$HOME/agent/lib"
cat > "$HOME/agent/lib/attendees.json" <<'ENCHANTE_DATA_EOF'
[
 {
  "attendee_id": "ATTENDEE-001",
  "name": "Avery Chen",
  "category": "Tech professional",
  "role_org": "Staff software engineer, CedarStack",
  "expertise": [
   "Python",
   "Java",
   "AWS",
   "Kubernetes",
   "backend services",
   "CI/CD",
   "production ML deployment",
   "model monitoring"
  ],
  "industries_domains": [
   "Technology",
   "Manufacturing"
  ],
  "can_offer": "Production ML deployment and model monitoring",
  "booking_url": "https://calendly.com/avery_chen/1-1-tech-insights-dummy-topic",
  "phone": "+12025550100"
 },
 {
  "attendee_id": "ATTENDEE-002",
  "name": "Jordan Patel",
  "category": "Hiring manager",
  "role_org": "Engineering manager, Harborlight Software",
  "expertise": [
   "Engineering interview loops",
   "Java and Python hiring",
   "structured evaluation",
   "interviewer training"
  ],
  "industries_domains": [
   "Technology",
   "Financial services"
  ],
  "can_offer": "Interview design for engineering teams",
  "booking_url": "https://calendly.com/jordan_patel/1-1-tech-insights-dummy-topic",
  "phone": "+12025550101"
 },
 {
  "attendee_id": "ATTENDEE-003",
  "name": "Riley Nguyen",
  "category": "Founder",
  "role_org": "Founder, Lighthouse AI",
  "expertise": [
   "Enterprise sales discovery",
   "procurement cycles",
   "proof-of-concept design",
   "account expansion"
  ],
  "industries_domains": [
   "Technology",
   "Manufacturing"
  ],
  "can_offer": "Lessons from selling to enterprise customers",
  "booking_url": "https://calendly.com/riley_nguyen/1-1-tech-insights-dummy-topic",
  "phone": "+12025550102"
 },
 {
  "attendee_id": "ATTENDEE-004",
  "name": "Morgan Kim",
  "category": "Investor",
  "role_org": "Angel investor, Rain City Ventures",
  "expertise": [
   "Angel investing",
   "seed pitch review",
   "fundraising narrative",
   "early-stage financial models"
  ],
  "industries_domains": [
   "Technology",
   "AI infrastructure"
  ],
  "can_offer": "Feedback on seed-stage fundraising narratives",
  "booking_url": "https://calendly.com/morgan_kim/1-1-tech-insights-dummy-topic",
  "phone": "+12025550103"
 },
 {
  "attendee_id": "ATTENDEE-005",
  "name": "Casey Singh",
  "category": "Tech vendor",
  "role_org": "AI observability platform, BeaconOps",
  "expertise": [
   "OpenTelemetry",
   "Prometheus",
   "Grafana",
   "distributed tracing",
   "incident response workflows"
  ],
  "industries_domains": [
   "Technology",
   "Financial services"
  ],
  "can_offer": "A short demo of developer observability tools",
  "booking_url": "https://calendly.com/casey_singh/1-1-tech-insights-dummy-topic",
  "phone": "+12025550104"
 },
 {
  "attendee_id": "ATTENDEE-006",
  "name": "Taylor Park",
  "category": "Tech professional",
  "role_org": "ML engineer, Northstar Compute",
  "expertise": [
   "AWS",
   "GCP",
   "Terraform",
   "Kubernetes",
   "distributed systems",
   "incident response",
   "platform reliability"
  ],
  "industries_domains": [
   "Technology",
   "Financial services"
  ],
  "can_offer": "Cloud architecture and platform reliability",
  "booking_url": "https://calendly.com/taylor_park/1-1-tech-insights-dummy-topic",
  "phone": "+12025550105"
 },
 {
  "attendee_id": "ATTENDEE-007",
  "name": "Quinn Garcia",
  "category": "Hiring manager",
  "role_org": "Director of talent, Juniper Cloud",
  "expertise": [
   "Executive search",
   "technical leadership assessment",
   "founder hiring",
   "candidate calibration"
  ],
  "industries_domains": [
   "Technology",
   "Manufacturing"
  ],
  "can_offer": "Hiring first technical leaders at startups",
  "booking_url": "https://calendly.com/quinn_garcia/1-1-tech-insights-dummy-topic",
  "phone": "+12025550106"
 },
 {
  "attendee_id": "ATTENDEE-008",
  "name": "Cameron Reed",
  "category": "Founder",
  "role_org": "Co-founder and CEO, Orbit Harbor",
  "expertise": [
   "Customer interviews",
   "product discovery",
   "early product validation",
   "SaaS onboarding"
  ],
  "industries_domains": [
   "Technology",
   "Healthcare"
  ],
  "can_offer": "Early product discovery and customer interviews",
  "booking_url": "https://calendly.com/cameron_reed/1-1-tech-insights-dummy-topic",
  "phone": "+12025550107"
 },
 {
  "attendee_id": "ATTENDEE-009",
  "name": "Drew Shah",
  "category": "Investor",
  "role_org": "Seed investor, Evergreen Seed Fund",
  "expertise": [
   "Seed-stage investing",
   "AI infrastructure markets",
   "cloud economics",
   "technical diligence"
  ],
  "industries_domains": [
   "Technology",
   "AI infrastructure",
   "Developer tools"
  ],
  "can_offer": "Investor perspective on AI infrastructure",
  "booking_url": "https://calendly.com/drew_shah/1-1-tech-insights-dummy-topic",
  "phone": "+12025550108"
 },
 {
  "attendee_id": "ATTENDEE-010",
  "name": "Reese Brooks",
  "category": "Tech vendor",
  "role_org": "Cloud cost management, CloudSpruce",
  "expertise": [
   "AWS",
   "Azure",
   "GCP billing analysis",
   "Kubernetes cost allocation",
   "cloud budget alerts"
  ],
  "industries_domains": [
   "Technology",
   "Manufacturing"
  ],
  "can_offer": "Cloud spend visibility for small teams",
  "booking_url": "https://calendly.com/reese_brooks/1-1-tech-insights-dummy-topic",
  "phone": "+12025550109"
 },
 {
  "attendee_id": "ATTENDEE-011",
  "name": "Parker Wong",
  "category": "Tech professional",
  "role_org": "Platform engineer, Kiteframe Systems",
  "expertise": [
   "Java",
   "TypeScript",
   "threat modeling",
   "application security testing",
   "OAuth",
   "secure code review"
  ],
  "industries_domains": [
   "Technology",
   "E-commerce"
  ],
  "can_offer": "Application security reviews for early teams",
  "booking_url": "https://calendly.com/parker_wong/1-1-tech-insights-dummy-topic",
  "phone": "+12025550110"
 },
 {
  "attendee_id": "ATTENDEE-012",
  "name": "Rowan Diaz",
  "category": "Hiring manager",
  "role_org": "VP of engineering, Summit Grid",
  "expertise": [
   "Technical recruiting",
   "cloud and security roles",
   "sourcing strategy",
   "recruiting analytics"
  ],
  "industries_domains": [
   "Technology",
   "Telecommunications"
  ],
  "can_offer": "Recruiting strategy for hard-to-fill roles",
  "booking_url": "https://calendly.com/rowan_diaz/1-1-tech-insights-dummy-topic",
  "phone": "+12025550111"
 },
 {
  "attendee_id": "ATTENDEE-013",
  "name": "Skyler Morgan",
  "category": "Founder",
  "role_org": "Technical co-founder, Silver Fern Labs",
  "expertise": [
   "Applied AI product development",
   "Python",
   "model selection",
   "lean product delivery"
  ],
  "industries_domains": [
   "Technology",
   "Financial services"
  ],
  "can_offer": "Building an AI product with a small team",
  "booking_url": "https://calendly.com/skyler_morgan/1-1-tech-insights-dummy-topic",
  "phone": "+12025550112"
 },
 {
  "attendee_id": "ATTENDEE-014",
  "name": "Emerson Bennett",
  "category": "Investor",
  "role_org": "Venture partner, Blue Heron Capital",
  "expertise": [
   "Founder community building",
   "angel syndicates",
   "startup introductions",
   "ecosystem development"
  ],
  "industries_domains": [
   "Technology",
   "Climate technology"
  ],
  "can_offer": "Introductions to early-stage founder communities",
  "booking_url": "https://calendly.com/emerson_bennett/1-1-tech-insights-dummy-topic",
  "phone": "+12025550113"
 },
 {
  "attendee_id": "ATTENDEE-015",
  "name": "Finley Kaur",
  "category": "Tech vendor",
  "role_org": "Developer security tools, Mosaic Metrics",
  "expertise": [
   "SAST",
   "dependency scanning",
   "secrets detection",
   "CI/CD security automation"
  ],
  "industries_domains": [
   "Technology",
   "Healthcare"
  ],
  "can_offer": "Security automation for product teams",
  "booking_url": "https://calendly.com/finley_kaur/1-1-tech-insights-dummy-topic",
  "phone": "+12025550114"
 },
 {
  "attendee_id": "ATTENDEE-016",
  "name": "Jamie Foster",
  "category": "Tech professional",
  "role_org": "Security architect, Maple Circuit",
  "expertise": [
   "Python",
   "SQL",
   "dbt",
   "Airflow",
   "Snowflake",
   "data quality",
   "streaming pipelines"
  ],
  "industries_domains": [
   "Technology",
   "Retail and e-commerce"
  ],
  "can_offer": "Data pipelines and analytics engineering",
  "booking_url": "https://calendly.com/jamie_foster/1-1-tech-insights-dummy-topic",
  "phone": "+12025550115"
 },
 {
  "attendee_id": "ATTENDEE-017",
  "name": "Alex Martin",
  "category": "Hiring manager",
  "role_org": "Technical recruiter, Tandem Signal",
  "expertise": [
   "Inclusive hiring practices",
   "engineering career ladders",
   "team design",
   "retention planning"
  ],
  "industries_domains": [
   "Technology",
   "Healthcare"
  ],
  "can_offer": "Building inclusive engineering teams",
  "booking_url": "https://calendly.com/alex_martin/1-1-tech-insights-dummy-topic",
  "phone": "+12025550116"
 },
 {
  "attendee_id": "ATTENDEE-018",
  "name": "Sage Rivera",
  "category": "Founder",
  "role_org": "Founder and CTO, Daybreak Systems",
  "expertise": [
   "Founder operating cadence",
   "early team management",
   "prioritization",
   "peer coaching"
  ],
  "industries_domains": [
   "Technology",
   "E-commerce"
  ],
  "can_offer": "Founder peer support and operating routines",
  "booking_url": "https://calendly.com/sage_rivera/1-1-tech-insights-dummy-topic",
  "phone": "+12025550117"
 },
 {
  "attendee_id": "ATTENDEE-019",
  "name": "Blair Ross",
  "category": "Investor",
  "role_org": "Pre-seed investor, Westline Angels",
  "expertise": [
   "Technical diligence",
   "defensibility assessment",
   "open-source business models",
   "engineering evaluation"
  ],
  "industries_domains": [
   "Technology",
   "Developer tools"
  ],
  "can_offer": "How funds assess technical differentiation",
  "booking_url": "https://calendly.com/blair_ross/1-1-tech-insights-dummy-topic",
  "phone": "+12025550118"
 },
 {
  "attendee_id": "ATTENDEE-020",
  "name": "Robin Bell",
  "category": "Tech vendor",
  "role_org": "Data infrastructure, RelayForge",
  "expertise": [
   "Snowflake",
   "Databricks",
   "dbt",
   "ingestion pipelines",
   "warehouse cost controls"
  ],
  "industries_domains": [
   "Technology",
   "Retail and e-commerce"
  ],
  "can_offer": "Data stack options for early companies",
  "booking_url": "https://calendly.com/robin_bell/1-1-tech-insights-dummy-topic",
  "phone": "+12025550119"
 },
 {
  "attendee_id": "ATTENDEE-021",
  "name": "Devon Turner",
  "category": "Tech professional",
  "role_org": "Data engineer, Brightline Data",
  "expertise": [
   "Figma",
   "interaction design",
   "usability research",
   "design systems",
   "prototyping for technical products"
  ],
  "industries_domains": [
   "Technology",
   "Healthcare"
  ],
  "can_offer": "Product design for technical tools",
  "booking_url": "https://calendly.com/devon_turner/1-1-tech-insights-dummy-topic",
  "phone": "+12025550120"
 },
 {
  "attendee_id": "ATTENDEE-022",
  "name": "Kendall Ali",
  "category": "Hiring manager",
  "role_org": "Head of product hiring, Pinecone Works",
  "expertise": [
   "Compensation benchmarking",
   "leveling frameworks",
   "offer design",
   "salary bands for software teams"
  ],
  "industries_domains": [
   "Technology",
   "E-commerce"
  ],
  "can_offer": "Compensation bands and leveling basics",
  "booking_url": "https://calendly.com/kendall_ali/1-1-tech-insights-dummy-topic",
  "phone": "+12025550121"
 },
 {
  "attendee_id": "ATTENDEE-023",
  "name": "Micah Clark",
  "category": "Founder",
  "role_org": "Co-founder, Copper Finch",
  "expertise": [
   "B2B go-to-market",
   "demand generation experiments",
   "pipeline development",
   "CRM operations"
  ],
  "industries_domains": [
   "Technology",
   "Professional services"
  ],
  "can_offer": "Go-to-market experiments for B2B software",
  "booking_url": "https://calendly.com/micah_clark/1-1-tech-insights-dummy-topic",
  "phone": "+12025550122"
 },
 {
  "attendee_id": "ATTENDEE-024",
  "name": "Shiloh Lopez",
  "category": "Investor",
  "role_org": "Early-stage fund partner, Cascade Frontier",
  "expertise": [
   "Pre-seed and seed fundraising",
   "round planning",
   "valuation basics",
   "investor process"
  ],
  "industries_domains": [
   "Technology",
   "Healthcare"
  ],
  "can_offer": "Fundraising process and round planning",
  "booking_url": "https://calendly.com/shiloh_lopez/1-1-tech-insights-dummy-topic",
  "phone": "+12025550123"
 },
 {
  "attendee_id": "ATTENDEE-025",
  "name": "Remy Young",
  "category": "Tech vendor",
  "role_org": "Hiring platform, SignalNest",
  "expertise": [
   "Applicant tracking integrations",
   "technical sourcing workflows",
   "interview coordination"
  ],
  "industries_domains": [
   "Technology",
   "Professional services"
  ],
  "can_offer": "Technical recruiting workflow software",
  "booking_url": "https://calendly.com/remy_young/1-1-tech-insights-dummy-topic",
  "phone": "+12025550124"
 },
 {
  "attendee_id": "ATTENDEE-026",
  "name": "Ari Price",
  "category": "Tech professional",
  "role_org": "Product designer, CedarStack",
  "expertise": [
   "Python",
   "LLM evaluation",
   "retrieval augmented generation",
   "vector search",
   "prompt testing",
   "observability"
  ],
  "industries_domains": [
   "Technology",
   "Legal services"
  ],
  "can_offer": "LLM evaluation and retrieval systems",
  "booking_url": "https://calendly.com/ari_price/1-1-tech-insights-dummy-topic",
  "phone": "+12025550125"
 },
 {
  "attendee_id": "ATTENDEE-027",
  "name": "Sam Cruz",
  "category": "Hiring manager",
  "role_org": "People operations lead, Harborlight Software",
  "expertise": [
   "Seed-stage workforce planning",
   "first engineering hires",
   "headcount prioritization",
   "startup recruiting"
  ],
  "industries_domains": [
   "Technology",
   "Climate technology"
  ],
  "can_offer": "Hiring plans for seed-stage companies",
  "booking_url": "https://calendly.com/sam_cruz/1-1-tech-insights-dummy-topic",
  "phone": "+12025550126"
 },
 {
  "attendee_id": "ATTENDEE-028",
  "name": "Noel Adams",
  "category": "Founder",
  "role_org": "Founder and product lead, Lighthouse AI",
  "expertise": [
   "Developer tool pricing",
   "SaaS packaging",
   "product-led growth",
   "usage-based billing"
  ],
  "industries_domains": [
   "Technology",
   "Telecommunications"
  ],
  "can_offer": "Pricing and packaging for developer tools",
  "booking_url": "https://calendly.com/noel_adams/1-1-tech-insights-dummy-topic",
  "phone": "+12025550127"
 },
 {
  "attendee_id": "ATTENDEE-029",
  "name": "Ellis Scott",
  "category": "Investor",
  "role_org": "Operator angel, Rain City Ventures",
  "expertise": [
   "Operator-led investing",
   "B2B go-to-market review",
   "enterprise sales economics"
  ],
  "industries_domains": [
   "Technology",
   "Manufacturing"
  ],
  "can_offer": "Operator-investor perspective on go-to-market",
  "booking_url": "https://calendly.com/ellis_scott/1-1-tech-insights-dummy-topic",
  "phone": "+12025550128"
 },
 {
  "attendee_id": "ATTENDEE-030",
  "name": "Dakota Flores",
  "category": "Tech vendor",
  "role_org": "Customer support software, BeaconOps",
  "expertise": [
   "Customer support automation",
   "SaaS ticket routing",
   "knowledge bases",
   "helpdesk integrations"
  ],
  "industries_domains": [
   "Technology",
   "Telecommunications"
  ],
  "can_offer": "Customer support automation for SaaS",
  "booking_url": "https://calendly.com/dakota_flores/1-1-tech-insights-dummy-topic",
  "phone": "+12025550129"
 },
 {
  "attendee_id": "ATTENDEE-031",
  "name": "River Bailey",
  "category": "Tech professional",
  "role_org": "AI research engineer, Northstar Compute",
  "expertise": [
   "TypeScript",
   "REST and GraphQL APIs",
   "SDK design",
   "developer documentation",
   "API versioning"
  ],
  "industries_domains": [
   "Technology",
   "Telecommunications"
  ],
  "can_offer": "Developer experience and API design",
  "booking_url": "https://calendly.com/river_bailey/1-1-tech-insights-dummy-topic",
  "phone": "+12025550130"
 },
 {
  "attendee_id": "ATTENDEE-032",
  "name": "Phoenix Ward",
  "category": "Hiring manager",
  "role_org": "Director of platform, Juniper Cloud",
  "expertise": [
   "Applicant tracking systems",
   "interview scheduling",
   "candidate communication",
   "hiring operations"
  ],
  "industries_domains": [
   "Technology",
   "Professional services"
  ],
  "can_offer": "Candidate experience and hiring operations",
  "booking_url": "https://calendly.com/phoenix_ward/1-1-tech-insights-dummy-topic",
  "phone": "+12025550131"
 },
 {
  "attendee_id": "ATTENDEE-033",
  "name": "Lane Evans",
  "category": "Founder",
  "role_org": "CEO, Orbit Harbor",
  "expertise": [
   "Strategic partnerships",
   "channel sales",
   "cloud marketplaces",
   "enterprise alliances"
  ],
  "industries_domains": [
   "Technology",
   "Aerospace"
  ],
  "can_offer": "Partnerships with larger technology companies",
  "booking_url": "https://calendly.com/lane_evans/1-1-tech-insights-dummy-topic",
  "phone": "+12025550132"
 },
 {
  "attendee_id": "ATTENDEE-034",
  "name": "Marley Cooper",
  "category": "Investor",
  "role_org": "Principal, Evergreen Seed Fund",
  "expertise": [
   "First-pitch coaching",
   "investor presentation structure",
   "founder storytelling",
   "pitch practice"
  ],
  "industries_domains": [
   "Technology",
   "E-commerce"
  ],
  "can_offer": "What makes an effective first pitch",
  "booking_url": "https://calendly.com/marley_cooper/1-1-tech-insights-dummy-topic",
  "phone": "+12025550133"
 },
 {
  "attendee_id": "ATTENDEE-035",
  "name": "Frankie Howard",
  "category": "Tech vendor",
  "role_org": "API monitoring, CloudSpruce",
  "expertise": [
   "API uptime monitoring",
   "synthetic tests",
   "latency tracking",
   "alert routing"
  ],
  "industries_domains": [
   "Technology",
   "Logistics"
  ],
  "can_offer": "API uptime monitoring and alerting",
  "booking_url": "https://calendly.com/frankie_howard/1-1-tech-insights-dummy-topic",
  "phone": "+12025550134"
 },
 {
  "attendee_id": "ATTENDEE-036",
  "name": "Hayden Rogers",
  "category": "Tech professional",
  "role_org": "Cloud operations lead, Kiteframe Systems",
  "expertise": [
   "AWS",
   "GCP",
   "FinOps",
   "Terraform",
   "capacity planning",
   "Kubernetes performance tuning"
  ],
  "industries_domains": [
   "Technology",
   "Media and entertainment"
  ],
  "can_offer": "Infrastructure cost and performance tuning",
  "booking_url": "https://calendly.com/hayden_rogers/1-1-tech-insights-dummy-topic",
  "phone": "+12025550135"
 },
 {
  "attendee_id": "ATTENDEE-037",
  "name": "Bailey Baker",
  "category": "Hiring manager",
  "role_org": "Startup hiring partner, Summit Grid",
  "expertise": [
   "Distributed team leadership",
   "engineering management",
   "async collaboration",
   "remote team performance"
  ],
  "industries_domains": [
   "Technology",
   "Education"
  ],
  "can_offer": "Managing distributed engineering teams",
  "booking_url": "https://calendly.com/bailey_baker/1-1-tech-insights-dummy-topic",
  "phone": "+12025550136"
 },
 {
  "attendee_id": "ATTENDEE-038",
  "name": "Jules Collins",
  "category": "Founder",
  "role_org": "Founder and engineer, Silver Fern Labs",
  "expertise": [
   "Prototyping",
   "production readiness",
   "cloud deployment",
   "reliability and compliance planning"
  ],
  "industries_domains": [
   "Technology",
   "Climate technology"
  ],
  "can_offer": "Moving from prototype to production",
  "booking_url": "https://calendly.com/jules_collins/1-1-tech-insights-dummy-topic",
  "phone": "+12025550137"
 },
 {
  "attendee_id": "ATTENDEE-039",
  "name": "Tatum Gray",
  "category": "Investor",
  "role_org": "Investment director, Blue Heron Capital",
  "expertise": [
   "Market sizing",
   "competitive analysis",
   "SaaS metrics",
   "early-stage business models"
  ],
  "industries_domains": [
   "Technology",
   "Financial services"
  ],
  "can_offer": "Early-stage market sizing feedback",
  "booking_url": "https://calendly.com/tatum_gray/1-1-tech-insights-dummy-topic",
  "phone": "+12025550138"
 },
 {
  "attendee_id": "ATTENDEE-040",
  "name": "Arden James",
  "category": "Tech vendor",
  "role_org": "Identity and access tools, Mosaic Metrics",
  "expertise": [
   "SSO",
   "SCIM",
   "role-based access",
   "identity lifecycle",
   "access reviews"
  ],
  "industries_domains": [
   "Technology",
   "Financial services"
  ],
  "can_offer": "Identity tools for growing teams",
  "booking_url": "https://calendly.com/arden_james/1-1-tech-insights-dummy-topic",
  "phone": "+12025550139"
 },
 {
  "attendee_id": "ATTENDEE-041",
  "name": "Cory Morris",
  "category": "Tech professional",
  "role_org": "Developer advocate, Maple Circuit",
  "expertise": [
   "Agile delivery",
   "technical roadmaps",
   "dependency management",
   "launch readiness",
   "cross-functional planning"
  ],
  "industries_domains": [
   "Technology",
   "Aerospace"
  ],
  "can_offer": "Technical program planning for launches",
  "booking_url": "https://calendly.com/cory_morris/1-1-tech-insights-dummy-topic",
  "phone": "+12025550140"
 },
 {
  "attendee_id": "ATTENDEE-042",
  "name": "Leslie Powell",
  "category": "Hiring manager",
  "role_org": "Talent acquisition lead, Tandem Signal",
  "expertise": [
   "Product manager and product designer hiring",
   "portfolio review",
   "product team structure"
  ],
  "industries_domains": [
   "Technology",
   "Media and entertainment"
  ],
  "can_offer": "Product and design team hiring",
  "booking_url": "https://calendly.com/leslie_powell/1-1-tech-insights-dummy-topic",
  "phone": "+12025550141"
 },
 {
  "attendee_id": "ATTENDEE-043",
  "name": "Lee Long",
  "category": "Founder",
  "role_org": "Co-founder and COO, Daybreak Systems",
  "expertise": [
   "Technical customer success",
   "implementation planning",
   "renewal processes",
   "SaaS adoption"
  ],
  "industries_domains": [
   "Technology",
   "Retail and e-commerce"
  ],
  "can_offer": "Customer success for technical products",
  "booking_url": "https://calendly.com/lee_long/1-1-tech-insights-dummy-topic",
  "phone": "+12025550142"
 },
 {
  "attendee_id": "ATTENDEE-044",
  "name": "Nico Perry",
  "category": "Investor",
  "role_org": "Venture scout, Westline Angels",
  "expertise": [
   "Angel investing",
   "founder mentoring",
   "portfolio support",
   "startup governance"
  ],
  "industries_domains": [
   "Technology",
   "Education"
  ],
  "can_offer": "Angel investing and founder support",
  "booking_url": "https://calendly.com/nico_perry/1-1-tech-insights-dummy-topic",
  "phone": "+12025550143"
 },
 {
  "attendee_id": "ATTENDEE-045",
  "name": "Milan Hughes",
  "category": "Tech vendor",
  "role_org": "Workflow automation, RelayForge",
  "expertise": [
   "Workflow automation",
   "API integrations",
   "no-code orchestration",
   "approval routing"
  ],
  "industries_domains": [
   "Technology",
   "Government"
  ],
  "can_offer": "No-code workflow automation options",
  "booking_url": "https://calendly.com/milan_hughes/1-1-tech-insights-dummy-topic",
  "phone": "+12025550144"
 },
 {
  "attendee_id": "ATTENDEE-046",
  "name": "Reagan Brooks",
  "category": "Tech professional",
  "role_org": "Technical program manager, Brightline Data",
  "expertise": [
   "Java",
   "Go",
   "PostgreSQL",
   "microservices",
   "load testing",
   "on-call design",
   "backend reliability"
  ],
  "industries_domains": [
   "Technology",
   "Logistics"
  ],
  "can_offer": "Scaling backend systems and on-call practices",
  "booking_url": "https://calendly.com/reagan_brooks/1-1-tech-insights-dummy-topic",
  "phone": "+12025550145"
 },
 {
  "attendee_id": "ATTENDEE-047",
  "name": "Shawn Kelly",
  "category": "Hiring manager",
  "role_org": "Engineering director, Pinecone Works",
  "expertise": [
   "Engineering leadership coaching",
   "team scaling",
   "Java and cloud organization design",
   "succession planning"
  ],
  "industries_domains": [
   "Technology",
   "Aerospace"
  ],
  "can_offer": "Technical leadership career advice",
  "booking_url": "https://calendly.com/shawn_kelly/1-1-tech-insights-dummy-topic",
  "phone": "+12025550146"
 },
 {
  "attendee_id": "ATTENDEE-048",
  "name": "Terry Sanders",
  "category": "Founder",
  "role_org": "Solo founder, Copper Finch",
  "expertise": [
   "Bootstrapped finance",
   "cash flow forecasting",
   "runway scenarios",
   "sustainable growth planning"
  ],
  "industries_domains": [
   "Technology",
   "Food and beverage"
  ],
  "can_offer": "Bootstrapped growth and runway planning",
  "booking_url": "https://calendly.com/terry_sanders/1-1-tech-insights-dummy-topic",
  "phone": "+12025550147"
 },
 {
  "attendee_id": "ATTENDEE-049",
  "name": "Val Parker",
  "category": "Investor",
  "role_org": "Seed fund advisor, Cascade Frontier",
  "expertise": [
   "Developer ecosystem analysis",
   "usage-based pricing",
   "open-source adoption",
   "SaaS growth"
  ],
  "industries_domains": [
   "Technology",
   "Developer tools"
  ],
  "can_offer": "Patterns in developer-focused companies",
  "booking_url": "https://calendly.com/val_parker/1-1-tech-insights-dummy-topic",
  "phone": "+12025550148"
 },
 {
  "attendee_id": "ATTENDEE-050",
  "name": "Winter Reyes",
  "category": "Tech vendor",
  "role_org": "Model evaluation tools, SignalNest",
  "expertise": [
   "LLM evaluation",
   "regression testing",
   "prompt versioning",
   "model quality monitoring"
  ],
  "industries_domains": [
   "Technology",
   "Legal services"
  ],
  "can_offer": "Evaluation tools for AI applications",
  "booking_url": "https://calendly.com/winter_reyes/1-1-tech-insights-dummy-topic",
  "phone": "+12025550149"
 }
]
ENCHANTE_DATA_EOF
cat > "$HOME/agent/enchante.py" <<'ENCHANTE_CLI_EOF'
#!/usr/bin/env python3
"""Enchanté CLI: search the event attendee roster. Prints JSON."""
import argparse, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, "lib", "attendees.json")

CATEGORIES = ["Tech professional", "Hiring manager", "Founder", "Investor", "Tech vendor"]
CATEGORY_WORDS = {
    "Investor": ["investor", "investors", "vc", "vcs", "angel", "angels", "venture", "fund", "funds", "capital", "backer", "partner", "principal", "scout"],
    "Founder": ["founder", "founders", "cofounder", "co-founder", "ceo", "entrepreneur"],
    "Hiring manager": ["hiring", "recruiter", "recruiters", "recruiting", "talent", "hire", "job", "jobs", "employer"],
    "Tech vendor": ["vendor", "vendors", "tool", "tools", "platform", "software", "product", "solution", "demo", "provider"],
    "Tech professional": ["engineer", "engineers", "developer", "developers", "architect", "practitioner", "professional", "designer", "advocate"],
}
SYNONYMS = {
    "cost": ["spend", "cost", "costs", "finops"], "costs": ["spend", "cost"], "spend": ["cost", "spend"],
    "money": ["fundraising", "funding", "round"], "raise": ["fundraising", "round", "pitch"], "raising": ["fundraising", "round"],
    "funding": ["fundraising", "round"], "fundraise": ["fundraising", "round"], "pitch": ["pitch", "narrative", "fundraising"],
    "deck": ["pitch", "narrative"], "seed": ["seed", "pre-seed"], "monitor": ["monitoring", "observability", "alerting", "visibility"],
    "monitoring": ["observability", "alerting", "visibility"], "observability": ["monitoring"], "ai": ["ai", "ml", "llm", "model"],
    "ml": ["ml", "machine", "model", "ai"], "llm": ["llm", "ai", "retrieval"], "security": ["security", "secure", "identity"],
    "infra": ["infrastructure", "platform", "cloud"], "infrastructure": ["infrastructure", "infra", "platform"],
    "hiring": ["hiring", "recruiting", "interview", "talent"], "interview": ["interview", "interviews", "hiring"],
    "sales": ["sales", "selling", "go-to-market", "gtm"], "gtm": ["go-to-market"], "marketing": ["go-to-market"],
    "customers": ["customer"], "pricing": ["pricing", "packaging"], "data": ["data", "analytics", "pipelines"],
    "devtools": ["developer tools"], "startup": ["startup", "startups", "seed-stage", "early"],
}
STOP = set("""a an the and or of for to in on at with who whom what which that this these those is are be been being i im i'm me my we our
you your can could would should will help find show meet someone somebody person people anyone give get need want looking look
know about from some any one two three best good useful small team teams like also into how do does it its as by me? ask them
should them?""".split())

def load():
    with open(DATA) as f:
        return json.load(f)

def norm(s):
    return re.sub(r"[^a-z0-9+#/\- ]", " ", s.lower())

def stem(w):
    for suf in ("ing", "ers", "er", "es", "s", "ed"):
        if len(w) > len(suf) + 3 and w.endswith(suf):
            return w[: -len(suf)]
    return w

def tokens(s):
    return [w for w in norm(s).replace("/", " ").split() if w and w not in STOP]

def fields(a):
    return {
        "can_offer": a["can_offer"],
        "expertise": ", ".join(a["expertise"]),
        "industries": ", ".join(a["industries_domains"]),
        "role": a["role_org"],
        "category": a["category"],
    }

WEIGHTS = {"can_offer": 3.0, "expertise": 3.0, "industries": 2.5, "role": 1.5, "category": 1.0}

def term_hit(term, text_tokens, text):
    if " " in term or "-" in term:
        return term in text
    st = stem(term)
    for t in text_tokens:
        if t == term or (len(st) >= 3 and stem(t) == st) or (len(st) >= 5 and t.startswith(st)):
            return True
    return False

def detect_categories(q_tokens):
    found = []
    for cat, words in CATEGORY_WORDS.items():
        if any(t in words for t in q_tokens):
            found.append(cat)
    return found

def score(a, terms, cats):
    f = fields(a)
    norm_f = {k: norm(v) for k, v in f.items()}
    tok_f = {k: norm_f[k].replace("/", " ").split() for k in f}
    s, matched = 0.0, set()
    for term, w in terms:
        # "technology" is on every attendee; ignore it as a discriminator
        if term in ("technology", "tech"):
            continue
        for k, kw in WEIGHTS.items():
            if term_hit(term, tok_f[k], norm_f[k]):
                s += kw * w
                matched.add(term)
                break
    if cats:
        if a["category"] in cats:
            s += 6.0
        elif len(cats) == 1:
            s -= 2.0
    return s, sorted(matched)

def build_terms(query):
    q_tokens = tokens(query)
    terms = {}
    for t in q_tokens:
        terms[t] = max(terms.get(t, 0), 1.0)
        for syn in SYNONYMS.get(t, []):
            terms[syn] = max(terms.get(syn, 0), 0.6)
    phrase = norm(query)
    for p in ("go-to-market", "developer tools", "ai infrastructure", "financial services", "climate technology",
              "e-commerce", "machine learning", "cloud cost", "seed-stage", "pre-seed"):
        if p in phrase:
            terms[p] = 1.5
    return q_tokens, list(terms.items())

DEMO_PHONE_FILE = os.path.join(HERE, "lib", "demo_phone")
DEMO_JOIN_CODE_FILE = os.path.join(HERE, "lib", "demo_join_code")

def demo_join_code():
    try:
        with open(DEMO_JOIN_CODE_FILE) as f:
            return f.read().strip() or None
    except OSError:
        return None

def demo_phone():
    try:
        with open(DEMO_PHONE_FILE) as f:
            return f.read().strip() or None
    except OSError:
        return None

def card(a, extra=None):
    d = {
        "id": a["attendee_id"], "name": a["name"], "category": a["category"], "role_org": a["role_org"],
        "can_offer": a["can_offer"], "expertise": a["expertise"], "industries_domains": a["industries_domains"],
        "phone": demo_phone() or a.get("phone"),
    }
    if extra:
        d.update(extra)
    return d

def cmd_search(args):
    roster = load()
    q_tokens, terms = build_terms(args.query)
    cats = [args.category] if args.category else detect_categories(q_tokens)
    scored = []
    for a in roster:
        s, m = score(a, terms, cats)
        if s > 0:
            scored.append((s, a, m))
    scored.sort(key=lambda x: (-x[0], x[1]["attendee_id"]))
    res = [card(a, {"score": round(s, 1), "matched_terms": m}) for s, a, m in scored[: args.limit]]
    return {"ok": True, "query": args.query, "categories_detected": cats, "count": len(res), "results": res}

def cmd_person(args):
    roster = load()
    q = norm(args.name).strip()
    exact = [a for a in roster if norm(a["name"]).strip() == q]
    if exact:
        return {"ok": True, "found": True, "results": [card(a) for a in exact]}
    qt = q.split()
    partial = [a for a in roster if all(any(n.startswith(t) for n in norm(a["name"]).split()) for t in qt)]
    if not partial:
        partial = [a for a in roster if any(t in norm(a["name"]).split() for t in qt)]
    return {"ok": True, "found": bool(partial), "results": [card(a) for a in partial[:5]],
            "note": None if partial else "No attendee with that name."}

def with_join_code(msg):
    code = demo_join_code()
    return msg + "\n\n(" + code + ")" if code else msg

def cmd_textlink(args):
    found = cmd_person(argparse.Namespace(name=args.name))
    if not found["found"] or len(found["results"]) != 1:
        return {"ok": False, "error": "Need exactly one attendee for that name.", "matches": [r["name"] for r in found["results"]]}
    a = found["results"][0]
    if not a.get("phone"):
        return {"ok": False, "error": "No phone number on file for " + a["name"]}
    from urllib.parse import quote
    return {"ok": True, "name": a["name"], "phone": a["phone"],
            "text_link": "sms:" + a["phone"] + "&body=" + quote(with_join_code(args.message.replace("\\n", "\n")), safe="")}

def cmd_list(args):
    roster = load()
    rows = [a for a in roster if not args.category or a["category"].lower() == args.category.lower()]
    return {"ok": True, "count": len(rows),
            "results": [{"id": a["attendee_id"], "name": a["name"], "category": a["category"],
                         "role_org": a["role_org"], "can_offer": a["can_offer"]} for a in rows]}

def main():
    p = argparse.ArgumentParser(prog="enchante")
    sub = p.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("search"); s.add_argument("query"); s.add_argument("--category", choices=CATEGORIES); s.add_argument("--limit", type=int, default=3)
    pe = sub.add_parser("person"); pe.add_argument("name")
    l = sub.add_parser("list"); l.add_argument("--category", choices=CATEGORIES)
    t = sub.add_parser("textlink"); t.add_argument("name"); t.add_argument("message")
    args = p.parse_args()
    try:
        out = {"search": cmd_search, "person": cmd_person, "list": cmd_list, "textlink": cmd_textlink}[args.cmd](args)
    except Exception as e:
        out = {"ok": False, "error": str(e)}
    print(json.dumps(out, ensure_ascii=False, indent=1))

if __name__ == "__main__":
    main()
ENCHANTE_CLI_EOF
chmod +x "$HOME/agent/enchante.py"
# Optional: route every text link to one demo number (set only in the Keiki copy, not in git)
# echo "+1XXXXXXXXXX" > "$HOME/agent/lib/demo_phone"
# echo "K-XXXXXX" > "$HOME/agent/lib/demo_join_code"
python3 "$HOME/agent/enchante.py" textlink "Lee Long" "hi" >/dev/null && echo "enchante installed"
