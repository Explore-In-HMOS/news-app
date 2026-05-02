import { Article } from '../../model/Article';
import { makeNewsResponse } from './MockNewsFactory';

const articles: Article[] = [
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Markets',
    title: 'Global stocks climb as price pressures cool in models',
    description: 'Simulated data points to easing inflation dynamics.',
    url: '',
    urlToImage: $r('app.media.business1'),
    publishedAt: '2025-05-06T10:00:00Z',
    content: 'AI-generated: Equities advance while bond yields edge lower in the scenario set. Major indices post gains of one to two percent as investors read softer consumer price data as a signal of moderating inflation. Central bank commentary reinforces a patient, data-dependent stance, keeping rate-cut speculation alive for the back half of the year. Risk assets across emerging markets also firmed, with local currencies strengthening against the dollar. Analysts caution that durable progress on core services prices remains the key variable to watch.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Finance Desk',
    title: 'Earnings season lifts growth and platform giants',
    description: 'Beat-and-raise narratives dominate the tape.',
    url: '',
    urlToImage: $r('app.media.business2'),
    publishedAt: '2025-05-06T11:30:00Z',
    content: 'AI-generated: Guidance upgrades spark broad risk-on appetite across sectors. Several mega-cap technology and consumer platform names reported revenues and margins well ahead of consensus, triggering a wave of analyst target increases. Advertising and cloud segments stood out as the strongest contributors to outperformance. Investors rotated into cyclical names on the view that better earnings momentum justifies richer valuations. The earnings beat rate for the simulated quarter sits at roughly seventy-five percent, above the long-run average.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Macro',
    title: 'Policy outlook tilts toward selective rate relief',
    description: 'Central banks weigh growth risks against sticky services prices.',
    url: '',
    urlToImage: $r('app.media.business3'),
    publishedAt: '2025-05-06T09:45:00Z',
    content: 'AI-generated: Forward paths stress data dependence and gradualism. Policymakers in several advanced economies are signalling openness to rate reductions later in the year provided inflation continues to track lower. Labor market resilience has complicated the calculus, keeping services inflation elevated even as goods prices deflate. Swap markets now price a modest number of cuts for the remainder of the calendar, a more conservative stance than earlier in the year. Emerging market central banks face additional pressure from currency volatility and commodity swings.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Energy',
    title: 'Oil steadies as traders parse supply chatter',
    description: 'Inventories and outages keep ranges tight.',
    url: '',
    urlToImage: $r('app.media.business4'),
    publishedAt: '2025-05-06T08:15:00Z',
    content: 'AI-generated: Refinery runs and shipping flows remain in focus. Crude benchmarks oscillated in a narrow band after conflicting signals from producer group output targets and unexpected inventory builds in key storage hubs. Geopolitical risk premia remain present but have moderated from recent peaks. Demand projections for the second half of the year are being revised upward in Asia, providing a partial offset to concerns about slower Western consumption. Freight and tanker rates are a closely watched leading indicator.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Retail',
    title: 'Consumers show resilience in simulated April basket',
    description: 'Discretionary categories outpace staples week-over-week.',
    url: '',
    urlToImage: $r('app.media.business5'),
    publishedAt: '2025-05-06T07:30:00Z',
    content: 'AI-generated: Promotions and loyalty programs support foot traffic. Spending data from the simulated retail panel suggests households remain willing to trade up in electronics, home goods, and personal care even as price sensitivity stays elevated in food and fuel. Buy-now-pay-later usage continues to rise among younger cohorts, smoothing big-ticket purchases. Retailers who invested in personalised recommendation engines and faster fulfilment are outperforming peers on conversion and repeat visit rates.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI VC Watch',
    title: 'Early-stage funding sets a fresh scenario high',
    description: 'Seed and Series A round sizes expand in synthetic dataset.',
    url: '',
    urlToImage: $r('app.media.business6'),
    publishedAt: '2025-05-06T06:00:00Z',
    content: 'AI-generated: Capital concentrates around AI infrastructure, climate tech, and fintech operations. Pre-seed and seed cheque sizes have grown substantially as competition among angel syndicates and micro-funds intensifies. Founders with prior exit experience are commanding valuation premiums. Climate and energy transition startups are benefiting from both strategic and financial investor interest, driven by policy incentives and corporate decarbonisation commitments. Observers note that late-stage valuations remain compressed relative to 2021 peaks, creating a bifurcated funding landscape.'
  }
];

export const BUSINESS_NEWS = makeNewsResponse(articles);
