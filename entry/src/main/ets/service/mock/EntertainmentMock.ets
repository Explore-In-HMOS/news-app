import { Article } from '../../model/Article';
import { makeNewsResponse } from './MockNewsFactory';

const articles: Article[] = [
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Entertainment',
    title: 'Summer action epic smashes mock opening records',
    description: 'Crowds flock to a high-octane, VFX-heavy spectacle—on paper.',
    url: '',
    urlToImage: $r('app.media.entertainment1'),
    publishedAt: '2025-05-06T12:00:00Z',
    content: 'AI-generated: Word-of-mouth and premium screens amplify momentum across markets. The film scored particularly well with audiences in the eighteen-to-thirty-four demographic, who turned out in force for Thursday night previews. IMAX and Dolby auditoriums accounted for a disproportionate share of gross, reflecting the spectacle-driven appeal of the production. Overseas markets are expected to add substantially to the domestic tally over the following weeks. Critics praised the set-piece choreography while noting a thinner emotional core than the director\'s prior work.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Music',
    title: 'Iconic group maps out farewell circuit',
    description: 'A celebratory run revisits fan-favorite eras.',
    url: '',
    urlToImage: $r('app.media.entertainment2'),
    publishedAt: '2025-05-06T11:15:00Z',
    content: 'AI-generated: Setlists blend classics with refreshed arrangements and surprise guests. The announcement drew an immediate wave of ticket demand, temporarily overwhelming booking platforms in multiple countries. The tour spans five continents and will incorporate state-of-the-art lighting rigs and a custom video package curated from four decades of archive footage. Fan communities have already begun coordinating travel plans for once-in-a-lifetime shows. The band emphasised that every element of the production has been designed to give long-time supporters an unforgettable send-off.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Celeb Desk',
    title: 'Beloved duo welcomes first child in privacy',
    description: 'Family shares a short, heartfelt note with supporters.',
    url: '',
    urlToImage: $r('app.media.entertainment3'),
    publishedAt: '2025-05-06T10:30:00Z',
    content: 'AI-generated: Colleagues respond with warm congratulations and kind messages. The couple, who have been together for six years, chose to keep the news private until after the birth. Their representatives confirmed the arrival via a brief statement, thanking fans for respecting the family\'s need for rest and quiet bonding time. Both partners are expected to take extended leave from their respective projects. The announcement generated widespread goodwill across social media platforms.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Streaming',
    title: 'Hit series goes exclusive on major platform',
    description: 'Back catalog and new season arrive under one roof.',
    url: '',
    urlToImage: $r('app.media.entertainment4'),
    publishedAt: '2025-05-06T09:45:00Z',
    content: 'AI-generated: Fans anticipate bonus features, creator commentary, and behind-the-scenes content. The licensing deal, valued in the hundreds of millions, signals the platform\'s intent to anchor its drama library with proven properties. A new season was greenlit alongside the deal, with the original writers and show-runner confirmed to return. Subscriber analytics suggest cult series like this one punch above their weight in driving sign-ups and reducing churn. The platform will host a virtual watch party for the season premiere.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Charts',
    title: 'Breakout pop act debuts at number one',
    description: 'A confident first album finds instant audience connection.',
    url: '',
    urlToImage: $r('app.media.entertainment5'),
    publishedAt: '2025-05-06T09:00:00Z',
    content: 'AI-generated: Hooks, storytelling, and tight production drive streams to record levels. The debut set accumulated over two hundred million streams in its opening week, breaking several platform records for new artists. Lead singles had been steadily building momentum for three months, priming an already-loyal listener base. The artist\'s visual identity and social media strategy have been widely praised for their authenticity. Industry observers note that the album\'s success represents a meaningful shift toward bedroom-pop and indie-influenced sounds in mainstream pop.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Film Desk',
    title: 'Acclaimed director teases minimalist drama',
    description: 'Production slated for mid-summer with a compact crew.',
    url: '',
    urlToImage: $r('app.media.entertainment6'),
    publishedAt: '2025-05-06T08:15:00Z',
    content: 'AI-generated: Script explores resilience, loss, and small-town bonds in intimate detail. The director, known for visually sparse but emotionally dense work, will shoot on location over six weeks with a cast of emerging and veteran talent. The project eschews a traditional studio model in favour of an independent financing structure that preserves creative control. A festival premiere is targeted before a limited theatrical run and streaming release. Early readers of the script describe it as the director\'s most personal and affecting work to date.'
  }
];

export const ENTERTAINMENT_NEWS = makeNewsResponse(articles);
