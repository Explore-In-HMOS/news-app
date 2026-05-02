import { NewsResponse } from '../model/NewsResponse';

export abstract class NewsService {

  abstract getBusinessNewsData(): NewsResponse;

  abstract getEntertainmentNewsData(): NewsResponse;

  abstract getGeneralNewsData(): NewsResponse;

  abstract getHealthNewsData(): NewsResponse;

  abstract getScienceNewsData(): NewsResponse;

  abstract getSportsNewsData(): NewsResponse;

  abstract getTechnologyNewsData(): NewsResponse;

  abstract getPoliticsNewsData(): NewsResponse;

  getArticlesByCategory(category: string): NewsResponse {
    switch (category) {
      case 'Business':
        return this.getBusinessNewsData();
      case 'Entertainment':
        return this.getEntertainmentNewsData();
      case 'General':
        return this.getGeneralNewsData();
      case 'Health':
        return this.getHealthNewsData();
      case 'Science':
        return this.getScienceNewsData();
      case 'Sports':
        return this.getSportsNewsData();
      case 'Technology':
        return this.getTechnologyNewsData();
      case 'Politics':
        return this.getPoliticsNewsData();
      default:
        return { status: 'ok', totalResults: 0, articles: [] };
    }
  }

}
