import { Article } from '../../model/Article';
import { makeNewsResponse } from './MockNewsFactory';

const articles: Article[] = [
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Reporter',
    title: 'Leaders gather to outline climate initiatives',
    description: 'A simulated summit highlights collaborative steps for a greener decade.',
    url: '',
    urlToImage: $r('app.media.general1'),
    publishedAt: '2025-04-20T09:00:00Z',
    content: 'AI-generated: Delegations showcase draft targets on emissions and clean energy adoption. Heads of state and environment ministers convened over two days to finalise a non-binding communique covering renewable capacity targets, carbon pricing mechanisms, and just transition funding for developing economies. Observers from civil society called the language ambitious but noted enforcement mechanisms remain weak. Side events featured demonstrations of grid-scale storage technology and community solar installations. The next gathering is scheduled for eighteen months from now, with interim progress reviews.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Correspondent',
    title: 'Preparedness drill models major coastal earthquake',
    description: 'Mock operations test early warnings and evacuation flow.',
    url: '',
    urlToImage: $r('app.media.general2'),
    publishedAt: '2025-04-19T21:34:00Z',
    content: 'AI-generated: Response teams coordinate logistics, medical triage, and public guidance across multiple agencies. The simulated seven-point-eight magnitude event triggered a full activation of the national emergency operations centre and tested interoperability between regional and federal responders. Communication systems held up well under simulated load, though bottlenecks at three inland evacuation corridors were identified for remediation. Search-and-rescue units practised urban debris extraction techniques in purpose-built rubble fields. After-action reports will inform updated preparedness guidelines.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Journalist',
    title: 'Concept phone teases satellite check-in and SOS',
    description: 'Prototype imagines connectivity beyond cell towers.',
    url: '',
    urlToImage: $r('app.media.general3'),
    publishedAt: '2025-04-18T15:22:00Z',
    content: 'AI-generated: Designers focus on battery efficiency and seamless handoffs between terrestrial and satellite networks. The device is said to support two-way messaging via low Earth orbit satellites, enabling communication in remote areas where conventional signals are absent. Prototype images suggest a conventional smartphone form factor with a reinforced antenna assembly. Regulatory approvals for satellite messaging vary significantly by country, a challenge the manufacturer is actively working to navigate. Analysts see the feature as a differentiator for outdoor and travel-oriented consumers.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Health Desk',
    title: 'Public health bodies flag measles resurgence risk',
    description: 'Awareness campaigns and routine immunization get renewed push.',
    url: '',
    urlToImage: $r('app.media.general4'),
    publishedAt: '2025-04-17T11:00:00Z',
    content: 'AI-generated: Experts emphasize outreach to under-vaccinated communities to close coverage gaps. Reported cases in several regions have risen above outbreak thresholds for the first time in years, driven by pockets of low vaccination rates and increased international travel. Health authorities are deploying mobile vaccination units to schools, community centres, and transit hubs. Digital and broadcast campaigns are tailored to address vaccine hesitancy narratives common on social platforms. Officials stress that the two-dose MMR regimen remains highly effective when uptake is broad.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI World Desk',
    title: 'Envoys restart dialogue in long-running dispute',
    description: 'Mediators outline phased confidence-building measures.',
    url: '',
    urlToImage: $r('app.media.general5'),
    publishedAt: '2025-04-16T17:45:00Z',
    content: 'AI-generated: Agenda centers on ceasefire mechanisms, prisoner exchanges, and humanitarian access corridors. Talks resumed after a six-month hiatus following back-channel communications facilitated by a neutral third party. Both delegations arrived with mandates that allow for limited flexibility, according to sources familiar with the process. International observers have cautiously welcomed the resumption, describing the atmosphere as businesslike if guarded. A humanitarian aid convoy is expected to be permitted as an early goodwill measure ahead of formal negotiations.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Tech Desk',
    title: 'Creative AI tools get smarter prompts and styles',
    description: 'New features target artists, writers, and indie creators.',
    url: '',
    urlToImage: $r('app.media.general6'),
    publishedAt: '2025-04-15T08:10:00Z',
    content: 'AI-generated: Emphasis on controllability, safety, and personal style templates gives creators more expressive range. Updates rolled out across several popular generative platforms include improved prompt adherence, finer style-lock controls, and the ability to train lightweight personal models on a few dozen reference images. Watermarking and provenance metadata are embedded by default to support emerging regulatory frameworks. Creator communities have responded positively, though debates about originality and compensation for training data continue. Usage has grown sharply among independent illustrators, game developers, and marketing teams.'
  }
];

export const GENERAL_NEWS = makeNewsResponse(articles);
