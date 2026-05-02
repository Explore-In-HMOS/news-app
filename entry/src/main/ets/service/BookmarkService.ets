import { Article } from '../model/Article';

const STORAGE_KEY = 'bookmarks';

export class BookmarkService {
  getBookmarks(): Article[] {
    const raw = AppStorage.get<string>(STORAGE_KEY);
    if (!raw) {
      return [];
    }
    try {
      return JSON.parse(raw) as Article[];
    } catch {
      return [];
    }
  }

  addBookmark(article: Article): void {
    const list = this.getBookmarks();
    if (!list.find((a: Article) => a.title === article.title)) {
      list.push(article);
      AppStorage.setOrCreate(STORAGE_KEY, JSON.stringify(list));
    }
  }

  removeBookmark(article: Article): void {
    const list = this.getBookmarks().filter((a: Article) => a.title !== article.title);
    AppStorage.setOrCreate(STORAGE_KEY, JSON.stringify(list));
  }

  isBookmarked(article: Article): boolean {
    return this.getBookmarks().some((a: Article) => a.title === article.title);
  }
}
