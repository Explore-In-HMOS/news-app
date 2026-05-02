import { Article } from '../../model/Article';
import { makeNewsResponse } from './MockNewsFactory';

const articles: Article[] = [
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Health',
    title: 'Diet patterns linked to sharper mood in review model',
    description: 'Whole foods and fiber correlate with well-being in simulations.',
    url: '',
    urlToImage: $r('app.media.health1'),
    publishedAt: '2025-05-06T10:00:00Z',
    content: 'AI-generated: Balanced plates show consistent benefits across simulated cohorts spanning age groups and activity levels. Diets rich in legumes, leafy greens, whole grains, and fermented foods were associated with lower rates of self-reported low mood and anxiety in the model. Researchers caution that dietary studies face inherent confounding from lifestyle factors like sleep and exercise. Nonetheless, the findings add to a growing body of nutritional psychiatry literature. Clinical dietitians recommend a Mediterranean-style approach as a practical and evidence-informed baseline for most adults.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Medical Desk',
    title: 'Novel therapy shows tumor shrinkage in early scenario',
    description: 'Targeted approaches reduce burden in modeled trials.',
    url: '',
    urlToImage: $r('app.media.health2'),
    publishedAt: '2025-05-06T09:30:00Z',
    content: 'AI-generated: Safety monitoring and dosing protocols remain central to the early development programme. The investigational agent targets a specific mutation present in roughly a third of the cancer type studied, allowing for biomarker-driven patient selection. Preliminary response rates in the simulated Phase I cohort were described as encouraging, with a manageable side-effect profile at the doses tested. Investigators plan to advance to an expanded cohort to refine optimal dosing. Regulatory pathway discussions with health authorities are expected to begin within the next twelve months.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Wellness',
    title: 'Regular movement tied to lower chronic risk',
    description: 'Activity minutes accumulate into meaningful protection.',
    url: '',
    urlToImage: $r('app.media.health3'),
    publishedAt: '2025-05-06T08:45:00Z',
    content: 'AI-generated: Even short bouts of walking add up substantially over weeks and months of consistent practice. A large-scale modelled analysis found that adults who accumulated one hundred and fifty minutes of moderate activity per week had significantly lower risk of cardiovascular disease, type two diabetes, and certain cancers compared to sedentary peers. The benefits were robust across body mass categories, suggesting physical activity is beneficial independent of weight. Public health recommendations increasingly emphasise breaking up prolonged sitting with brief standing or walking breaks throughout the day.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Youth Health',
    title: 'Teen mental health needs broader support channels',
    description: 'Schools, clinics, and families coordinate in new pilots.',
    url: '',
    urlToImage: $r('app.media.health4'),
    publishedAt: '2025-05-06T07:20:00Z',
    content: 'AI-generated: Early screening and peer support programs show promise in simulated school district models. The pilot involved embedding trained counsellors within school health teams, offering drop-in sessions, and using digital check-in tools to identify students experiencing distress. Parents received brief training modules on recognising warning signs and initiating supportive conversations. Preliminary data showed meaningful reductions in crisis referrals at participating schools. Funding sustainability and workforce supply remain the main challenges to scaling the approach nationally.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Workplace',
    title: 'Clinicians call for safer, sustainable staffing',
    description: 'Burnout mitigation becomes an operational priority.',
    url: '',
    urlToImage: $r('app.media.health5'),
    publishedAt: '2025-05-06T06:50:00Z',
    content: 'AI-generated: Proposals include shift redesign, mandatory rest intervals, and enhanced mental health coverage for healthcare workers. A coalition of nursing and physician associations published joint recommendations citing data on burnout, error rates, and attrition. Shift lengths exceeding twelve hours are associated with elevated risk of clinical mistakes and staff exhaustion in the cited literature. Several health systems have begun piloting four-day work weeks and self-scheduling models with positive early results. Administrators acknowledge that staffing reform requires capital investment and cultural change at the leadership level.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Sleep Lab',
    title: 'Immune readiness improves with consistent sleep',
    description: 'Modeled studies tie sleep quality to stronger defenses.',
    url: '',
    urlToImage: $r('app.media.health6'),
    publishedAt: '2025-05-06T06:10:00Z',
    content: 'AI-generated: Depth and regularity appear more impactful than total duration alone in shaping immune function outcomes. Participants in modelled sleep studies who maintained consistent bedtimes and achieved adequate slow-wave sleep showed higher antibody responses to vaccination and faster recovery from experimental viral exposure. Disrupted sleep architecture, even without reducing total hours, was associated with elevated inflammatory markers. Sleep hygiene guidance increasingly emphasises stable schedules, cool dark environments, and pre-bed wind-down routines over simply targeting eight hours.'
  }
];

export const HEALTH_NEWS = makeNewsResponse(articles);
