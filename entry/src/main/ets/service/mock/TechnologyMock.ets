import { Article } from '../../model/Article';
import { makeNewsResponse } from './MockNewsFactory';

const articles: Article[] = [
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Dev Desk',
    title: 'New reasoning model boosts code and tooling UX',
    description: 'Faster iteration loops for builders and teams.',
    url: '',
    urlToImage: $r('app.media.technology1'),
    publishedAt: '2025-05-06T12:00:00Z',
    content: 'AI-generated: Features include better test synthesis, refactor hints, and context-aware documentation generation. The updated model shows measurable improvements on standard coding benchmarks, particularly in multi-file refactoring tasks and complex debugging scenarios. Integration with popular IDEs allows the assistant to observe the developer\'s cursor context and suggest edits in real time. Enterprise adoption has accelerated as teams report reduced time from requirements to working prototype. Security review pipelines now include AI-assisted vulnerability scanning as a standard step before code review.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Systems',
    title: 'Desktop update adds context-aware assistants',
    description: 'On-device summaries and smart actions streamline workflows.',
    url: '',
    urlToImage: $r('app.media.technology2'),
    publishedAt: '2025-05-06T11:45:00Z',
    content: 'AI-generated: Privacy controls let users tune data boundaries and choose which applications the assistant can observe. The new capabilities include meeting summaries generated locally after calls end, smart calendar scheduling that weighs priorities and preferences, and a writing assistant that adapts to the user\'s established tone. All inference runs on the device\'s dedicated neural processing unit, keeping sensitive content off cloud infrastructure. Accessibility teams highlight the features as significant for users who benefit from reduced cognitive load in managing complex schedules and communications.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Security',
    title: 'Post-quantum crypto moves from labs to pilots',
    description: 'Migration playbooks target high-value systems first.',
    url: '',
    urlToImage: $r('app.media.technology3'),
    publishedAt: '2025-05-06T10:30:00Z',
    content: 'AI-generated: Hybrid schemes help organisations bridge legacy and post-quantum algorithms without service disruption. Financial institutions and government agencies are leading the first wave of migrations, prioritising systems that protect long-lived sensitive data. The newly standardised lattice-based algorithms are being integrated into TLS libraries and key management infrastructure. Performance overhead is manageable in most contexts but remains a concern for constrained IoT endpoints. Standards bodies are coordinating to ensure interoperability across implementations from different vendors.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Hardware',
    title: 'Rollable display concept hints at pocket tablet',
    description: 'Expandable canvas without hinge lines.',
    url: '',
    urlToImage: $r('app.media.technology4'),
    publishedAt: '2025-05-06T09:00:00Z',
    content: 'AI-generated: Durability under repeated extension cycles and power draw during expansion remain the primary engineering questions to resolve. The concept device extends from a standard smartphone footprint to a tablet-like panel with a single lateral roll mechanism, eliminating the crease visible in current foldable designs. Display manufacturers have achieved sufficient flexibility in OLED substrates for the form factor to be viable. Software adaptations are needed to handle dynamic screen dimensions gracefully across existing applications. A commercial release timeline has not been confirmed, but industry insiders suggest a two-year horizon.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Networks',
    title: 'Rural 5G buildouts close connectivity gaps',
    description: 'Partnership models accelerate last-mile access.',
    url: '',
    urlToImage: $r('app.media.technology5'),
    publishedAt: '2025-05-06T08:10:00Z',
    content: 'AI-generated: Neutral host sites and shared fibre backhaul infrastructure lower per-unit costs for operators serving sparse geographies. Government subsidy programmes are contributing capital to projects that lack standalone commercial justification under current subscriber density. Fixed wireless access using 5G millimetre-wave is proving an effective complement to mobile broadband in areas where home fibre deployment is not economical. Agricultural and manufacturing businesses in newly covered zones are reporting productivity gains from reliable high-bandwidth connectivity. Community anchor institutions such as schools and health clinics are prioritised in coverage planning.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Speech',
    title: 'Real-time translation inches toward natural flow',
    description: 'Latency falls as acoustic models improve.',
    url: '',
    urlToImage: $r('app.media.technology6'),
    publishedAt: '2025-05-06T07:45:00Z',
    content: 'AI-generated: Edge acceleration trims response time in noisy venues and supports more natural conversational cadence across language pairs. The latest generation of simultaneous interpretation systems achieves sub-half-second end-to-end latency on high-resource language pairs in controlled conditions. Acoustic robustness in crowded environments such as conference halls and open offices has improved substantially through beamforming microphone arrays and noise-robust front-end processing. Professional interpreters note that machine translation handles standard register well but still struggles with idiomatic expressions and domain-specific jargon. Hybrid human-machine workflows are emerging as a practical near-term deployment model.'
  }
];

export const TECHNOLOGY_NEWS = makeNewsResponse(articles);
