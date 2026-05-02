import { Article } from '../../model/Article';
import { makeNewsResponse } from './MockNewsFactory';

const articles: Article[] = [
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Politics',
    title: 'Coalition agreement signed after weeks of talks',
    description: 'Parties reach compromise on budget, climate, and social policy.',
    url: '',
    urlToImage: $r('app.media.general1'),
    publishedAt: '2025-05-06T10:00:00Z',
    content: 'AI-generated: Negotiators finalised the coalition document after thirty-two days of intensive discussions covering fiscal targets, renewable energy investment timelines, and welfare reforms. The agreement grants each partner ministry responsibility in their priority policy domain while establishing a joint steering committee to resolve disputes. Parliamentary confirmation is expected within the week, after which cabinet positions will be formally announced. Opposition leaders have criticised several provisions as insufficiently ambitious, while civil society groups offered a cautiously positive initial assessment. Markets responded calmly to the announcement.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Legislature',
    title: 'Parliamentary vote tightens ahead of key budget reading',
    description: 'Independent members hold the balance of power.',
    url: '',
    urlToImage: $r('app.media.general2'),
    publishedAt: '2025-05-06T09:30:00Z',
    content: 'AI-generated: Government whips are working intensively to secure commitments from crossbench members before the scheduled vote. The budget includes substantial infrastructure spending, health system funding, and a new business investment credit that has attracted varied reactions across the chamber. Two independent legislators have signalled conditional support contingent on amendments to rural healthcare provisions. If the budget fails its first reading, a revised version must be presented within thirty days. Analysts note that the political cost of a budget defeat would be significant for the governing party\'s standing heading into an election year.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Foreign Policy',
    title: 'Summit declaration backs multilateral trade reform',
    description: 'Signatories commit to tariff reduction and dispute frameworks.',
    url: '',
    urlToImage: $r('app.media.general3'),
    publishedAt: '2025-05-06T11:00:00Z',
    content: 'AI-generated: Leaders endorsed a joint statement calling for accelerated reform of global trade dispute mechanisms and a phased reduction of industrial tariffs across participating economies. The declaration builds on a framework agreed eighteen months ago but adds binding review milestones for the first time. Several major trading nations abstained from the agricultural chapter, reflecting domestic farm lobby pressures. Business groups praised the commitment on services and digital trade while flagging gaps in intellectual property enforcement provisions. Implementation monitoring will be conducted by a reinforced secretariat.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Electoral',
    title: 'Election commission confirms new boundary proposals',
    description: 'Redistricting affects several competitive districts.',
    url: '',
    urlToImage: $r('app.media.general4'),
    publishedAt: '2025-05-06T08:00:00Z',
    content: 'AI-generated: Electoral boundary revisions reflect updated census data and are expected to shift the competitive landscape in at least a dozen constituencies. The independent commission used population equality, community ties, and geographic compactness as primary criteria. Both major parties have signalled intent to submit formal objections to specific boundary proposals within the statutory consultation period. Academic analysts project the changes would modestly advantage the incumbent party in urban areas while creating new marginal seats in suburban regions. Final boundaries must be confirmed six months before the scheduled election date.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Governance',
    title: 'Transparency bill advances through committee stage',
    description: 'Lobbying disclosure and campaign finance reforms gain momentum.',
    url: '',
    urlToImage: $r('app.media.general5'),
    publishedAt: '2025-05-06T07:30:00Z',
    content: 'AI-generated: Legislators on the committee adopted several strengthening amendments before passing the bill to the full chamber for debate. Key provisions include mandatory real-time disclosure of large political donations, a cooling-off period for senior officials entering lobbying roles, and enhanced powers for the anti-corruption watchdog. Industry and trade association representatives testified against provisions they described as administratively burdensome, while anti-corruption campaigners called the amended bill a meaningful step forward. The bill has broad public support in polling but faces potential resistance from vested interests in the upper chamber.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Regional',
    title: 'Regional autonomy negotiations reopen under new framework',
    description: 'Central and regional governments seek updated power-sharing model.',
    url: '',
    urlToImage: $r('app.media.general6'),
    publishedAt: '2025-05-06T06:45:00Z',
    content: 'AI-generated: Talks aim to transfer additional competencies in education, infrastructure, and economic development to regional authorities under a revised intergovernmental compact. The previous framework, negotiated a decade ago, is widely regarded as outdated given demographic and economic shifts. Regional leaders are seeking greater fiscal autonomy alongside the devolved powers, while the central government is insisting on accountability mechanisms tied to outcome targets. International models of asymmetric federalism are being studied as potential templates. A draft agreement is targeted for public consultation within six months.'
  }
];

export const POLITICS_NEWS = makeNewsResponse(articles);
