import { Article } from '../../model/Article';
import { makeNewsResponse } from './MockNewsFactory';

const articles: Article[] = [
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Science',
    title: 'Radar maps hint at ancient lake under polar ice',
    description: 'Hidden reservoirs could harbor unique microbes.',
    url: '',
    urlToImage: $r('app.media.science1'),
    publishedAt: '2025-05-06T12:00:00Z',
    content: 'AI-generated: Ice cores may reveal climate snapshots from deep time, offering a continuous record stretching back hundreds of thousands of years. The subglacial feature was identified using airborne ice-penetrating radar data collected during a recent survey season. Geophysical signatures suggest a shallow, liquid water body roughly thirty kilometres in length. Astrobiologists are interested because the isolation, pressure, and chemistry of such environments may parallel conditions on icy moons like Europa. Plans for a direct sampling mission face formidable drilling and contamination-prevention challenges.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Energy Lab',
    title: 'Battery chemistries target faster charge cycles',
    description: 'New materials balance safety and longevity.',
    url: '',
    urlToImage: $r('app.media.science2'),
    publishedAt: '2025-05-06T11:30:00Z',
    content: 'AI-generated: Solid-state and silicon anode chemistries lead the candidate list for next-generation energy storage. Prototype cells are demonstrating charging times under fifteen minutes to eighty percent capacity in laboratory conditions, a significant improvement over current lithium-ion technology. Thermal stability is markedly better, reducing fire risk in automotive and grid applications. Key challenges include manufacturing yield at scale and cost reduction for the specialised electrolyte materials involved. Industry timelines suggest commercial availability in the second half of the decade for premium applications.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Space',
    title: 'Telescope snapshots reveal star-birth filaments',
    description: 'Dust lanes and jets appear in striking detail.',
    url: '',
    urlToImage: $r('app.media.science3'),
    publishedAt: '2025-05-06T10:00:00Z',
    content: 'AI-generated: Spectra reveal complex and surprising chemistry in proto-stellar regions far from our solar neighbourhood. The new images, captured in infrared wavelengths, trace the dense filaments of gas and dust within which nascent stars accumulate material over millions of years. Bipolar jets of ionised gas are visible punching through surrounding molecular clouds, shaping the environment for future star formation. Comparison with models suggests turbulent magnetic field geometries play a larger role in filament structure than previously appreciated. Follow-up spectroscopy will map molecular abundances in detail.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Earth',
    title: 'Volcanic plumes ripple through global weather',
    description: 'Aerosols nudge temperatures and sunlight scatter.',
    url: '',
    urlToImage: $r('app.media.science4'),
    publishedAt: '2025-05-06T09:45:00Z',
    content: 'AI-generated: Climate models test sensitivity to varying sulfur loads, injection altitudes, and stratospheric circulation patterns. A recent moderate eruption injected several teragrams of sulfur dioxide into the lower stratosphere, where it oxidised into reflective aerosol particles. Satellite retrievals are tracking the plume as it disperses globally over weeks. Historical analogies suggest temperature anomalies of a few tenths of a degree are plausible over one to two years. Researchers are cross-validating observations with reanalysis data to improve volcanic forcing parameterisations.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI BioMed',
    title: 'Gene editing restores vision in animal model',
    description: 'Targeted edits revive light responses in retinal cells.',
    url: '',
    urlToImage: $r('app.media.science5'),
    publishedAt: '2025-05-06T08:20:00Z',
    content: 'AI-generated: Next steps will assess long-term durability and potential off-target editing risks before any human trials. The study used a refined base-editing approach to correct a point mutation responsible for a hereditary retinal dystrophy in the animal model. Electroretinography showed partial restoration of rod photoreceptor signalling at twelve weeks post-treatment. Structural imaging confirmed photoreceptor layer preservation in treated eyes versus untreated controls. The team is working with a clinical-stage partner to design a first-in-human protocol contingent on further safety data.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Space Economy',
    title: 'Concept mission explores resource-rich asteroids',
    description: 'Prospecting tech aims at metals for in-space use.',
    url: '',
    urlToImage: $r('app.media.science6'),
    publishedAt: '2025-05-06T07:40:00Z',
    content: 'AI-generated: Mission plans assess capture, processing, and orbital logistics for platinum-group metals and water ice. The concept involves a small prospecting spacecraft dispatched to a near-Earth asteroid, deploying regolith sampling tools and spectrometers to characterise surface composition. Water ice, if confirmed, would be particularly valuable as a precursor for in-situ propellant production. Economic viability hinges on launch cost reduction trajectories and the development of orbital processing infrastructure. Legal frameworks for resource extraction in space remain unsettled, presenting regulatory as well as technical hurdles.'
  }
];

export const SCIENCE_NEWS = makeNewsResponse(articles);
