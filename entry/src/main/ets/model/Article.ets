import { NewsSource } from './NewsSource'

export interface Article {
  source: NewsSource
  author: string | null
  title: string
  description: string
  url: string
  urlToImage: Resource | string
  publishedAt: string
  content: string
}
