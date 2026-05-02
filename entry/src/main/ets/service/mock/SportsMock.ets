import { Article } from '../../model/Article';
import { makeNewsResponse } from './MockNewsFactory';

const articles: Article[] = [
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Football',
    title: 'European final set between continental heavyweights',
    description: 'Two powerhouses collide in a neutral venue thriller.',
    url: '',
    urlToImage: $r('app.media.sports1'),
    publishedAt: '2025-05-06T12:00:00Z',
    content: 'AI-generated: Midfield balance and high pressing traps are expected to be decisive when the two sides meet. Both clubs navigated testing semi-final ties, with the winning goals coming in the final ten minutes of each match. Injury concerns surround key playmakers on both sides, adding tactical uncertainty to pre-match preparation. The neutral venue will host around sixty thousand supporters, with millions more watching across broadcast platforms globally. Analysts have struggled to separate the teams on expected goals and pressing intensity metrics, pointing to a closely contested final.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Hoops',
    title: 'Playoff series deliver back-to-back overtime drama',
    description: 'Clutch shooting and rotation depth swing momentum nightly.',
    url: '',
    urlToImage: $r('app.media.sports2'),
    publishedAt: '2025-05-06T11:30:00Z',
    content: 'AI-generated: Deep benches are becoming the X-factors as minutes and fatigue pile up across the series. Three of the last four games have required overtime, with the deciding baskets coming from bench contributors rather than franchise stars. Both head coaches have adjusted defensive schemes significantly from game to game, reducing the effectiveness of each team\'s primary offensive actions. Turnover and rebounding margins have proven more predictive of game outcomes than raw scoring in this series. A deciding game seven appears likely and would be played at the home arena of the higher seed.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Tennis',
    title: 'Rising star topples top seed in three-set classic',
    description: 'Shot-making and composure light up the clay courts.',
    url: '',
    urlToImage: $r('app.media.sports3'),
    publishedAt: '2025-05-06T10:00:00Z',
    content: 'AI-generated: Net approaches and precise drop shots repeatedly flipped rallying patterns mid-match to unsettle the favourite. The upset came after the twenty-year-old qualifier saved two match points in the second set, converting momentum into a dominant third-set performance. Post-match statistics showed a remarkable first-serve percentage and aggressive return positioning as key differentiators. The victor advances to a quarter-final against another clay specialist. Commentators noted that the performance may mark a definitive transition from promising junior to credible grand slam contender.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Motorsport',
    title: 'Late safety car reshapes grand prix order',
    description: 'Pit timing masterclass seals the victory under pressure.',
    url: '',
    urlToImage: $r('app.media.sports4'),
    publishedAt: '2025-05-06T09:15:00Z',
    content: 'AI-generated: Undercuts and tire degradation management dominated post-race technical analysis and team debrief discussions. The winning team called their driver in immediately after the safety car deployment, gaining track position over rivals who waited an extra lap. The choice of medium compound for the final stint proved optimal as the soft tyres of the leader degraded visibly in the closing laps. Championship standings tightened considerably as a result, with three drivers now separated by fewer than twenty points. The next round on a street circuit is expected to favour a different performance profile.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Olympics',
    title: 'Gymnastics qualifiers showcase flawless routines',
    description: 'Teams peak at the right moment ahead of the games.',
    url: '',
    urlToImage: $r('app.media.sports5'),
    publishedAt: '2025-05-06T08:20:00Z',
    content: 'AI-generated: Execution scores are trending upward while average difficulty has stabilised after last season\'s code revision. Several nations sent full-strength lineups to the qualifier, using the competition as a dress rehearsal for the major championship. A handful of new skills were debuted successfully, potentially prompting rivals to re-evaluate their own difficulty strategies. Mental preparation coaches and sports psychologists have become integral members of elite programmes as pressure management is increasingly recognised as a performance differentiator. Selection panels face difficult decisions where margins between competitors are razor thin.'
  },
  {
    source: { id: null, name: 'AI News Generator' },
    author: 'AI Transfer Wire',
    title: 'Forward\'s future sparks feverish transfer chatter',
    description: 'Multiple contenders circle with record-level bids rumored.',
    url: '',
    urlToImage: $r('app.media.sports6'),
    publishedAt: '2025-05-06T07:50:00Z',
    content: 'AI-generated: Contract structure, image rights, and sporting project ambition are emerging as the key variables beyond the headline transfer fee. The player\'s representatives have held preliminary discussions with at least three clubs, according to sources close to the negotiations. His current club has publicly stated they do not wish to sell but have not categorically ruled out a departure if an offer meets their valuation. Performance metrics from the past two seasons confirm the player as among the most productive forwards in his position globally. A resolution is expected before the summer registration window closes.'
  }
];

export const SPORTS_NEWS = makeNewsResponse(articles);
