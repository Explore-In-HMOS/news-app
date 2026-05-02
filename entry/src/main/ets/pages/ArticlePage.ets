import type { Article } from '../model/Article'
import { BookmarkService } from '../service/BookmarkService';
import StyleConstants from '../common/constants/StyleConstants';
import { ArcScrollBar } from '@ohos.arkui.ArcScrollBar';
import { ArcButton, ArcButtonOptions, ArcButtonStyleMode, ColorMetrics, LengthMetrics, LengthUnit } from '@kit.ArkUI';

@Component
struct ArticlePage {
  @Prop articleData: string
  @State article: Article = {
    source: { id: '', name: '' },
    author: '',
    title: '',
    description: '',
    url: '',
    urlToImage: '',
    publishedAt: '',
    content: ''
  }
  @State isBookmarked: boolean = false
  private pageStack: NavPathStack = new NavPathStack()
  private bookmarkService: BookmarkService = new BookmarkService()
  private scroller: Scroller = new Scroller()
  private backBtnOptions: ArcButtonOptions = new ArcButtonOptions({})

  aboutToAppear(): void {
    try {
      this.article = JSON.parse(this.articleData)
      this.isBookmarked = this.bookmarkService.isBookmarked(this.article)
    } catch (e) {
      console.error('ArticlePage parse error:', e)
    }

    try {
      this.backBtnOptions = new ArcButtonOptions({
        label: 'Go Back',
        styleMode: ArcButtonStyleMode.CUSTOM,
        fontSize: new LengthMetrics(15, LengthUnit.FP),
        backgroundColor: ColorMetrics.resourceColor($r('app.color.color_button_back')),
        shadowEnabled: true,
        onClick: () => {
          this.pageStack.pop();
        }
      })
    } catch (error) {
      console.error(`Error: ${error.code} ${error.message}`);
    }
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Bottom }) {
        Column() {
          Stack() {
            Scroll(this.scroller) {
              Column() {
                if (this.article.urlToImage) {
                  Image(this.article.urlToImage)
                    .height(StyleConstants.IMAGE_HEIGHT)
                    .width(StyleConstants.HALF_PERCENT)
                    .objectFit(ImageFit.Cover)
                    .borderRadius(StyleConstants.BORDER_RADIUS)
                    .margin(StyleConstants.MARGIN)
                    .alignSelf(ItemAlign.Center)
                }

                Text(this.article.title)
                  .fontSize(StyleConstants.FONT_SIZE_TITLE)
                  .fontWeight(FontWeight.Bold)
                  .margin({ top: StyleConstants.MARGIN })

                if (this.article.author) {
                  Text(`Author: ${this.article.author}`)
                    .fontSize(StyleConstants.FONT_SIZE)
                    .opacity(StyleConstants.OPACITY_NORMAL)
                    .margin({ top: StyleConstants.MARGIN_MIDDLE })
                }

                if (this.article.publishedAt) {
                  Text(`Date: ${this.article.publishedAt.slice(0, 10)}`)
                    .fontSize(StyleConstants.FONT_SIZE_SMALL)
                    .opacity(StyleConstants.OPACITY_LOW)
                    .margin({ top: StyleConstants.MARGIN_MIDDLE })
                }

                if (this.article.content || this.article.description) {
                  Text(this.article.content ?? this.article.description)
                    .fontSize(StyleConstants.FONT_SIZE)
                    .margin({ top: StyleConstants.MARGIN })
                }

                if (this.article.source?.name) {
                  Text(`Source: ${this.article.source.name}`)
                    .fontSize(StyleConstants.FONT_SIZE_SMALL)
                    .opacity(StyleConstants.OPACITY_LOW)
                    .margin({ top: StyleConstants.MARGIN_MIDDLE })
                }
                Button(this.isBookmarked ? 'Unbookmark' : 'Bookmark')
                  .backgroundColor(this.isBookmarked ? StyleConstants.COLOR_CARD_BG : StyleConstants.COLOR_BUTTON_BACK)
                  .fontColor(Color.White)
                  .margin({ top: 8, bottom: 8 })
                  .onClick(() => {
                    if (this.isBookmarked) {
                      this.bookmarkService.removeBookmark(this.article)
                    } else {
                      this.bookmarkService.addBookmark(this.article)
                    }
                    this.isBookmarked = !this.isBookmarked
                  })
                Blank().height(50)
              }
              .padding(StyleConstants.PADDING)
            }
            .width(StyleConstants.FULL_PERCENT)
            .scrollBar(BarState.Off)

            ArcScrollBar({ scroller: this.scroller })
          }
          .layoutWeight(1)
          .width(StyleConstants.FULL_PERCENT)

        }
        .width(StyleConstants.FULL_PERCENT)
        .height(StyleConstants.FULL_PERCENT)
        .backgroundColor(StyleConstants.COLOR_PRIMARY)

        ArcButton({ options: this.backBtnOptions })
          .align(Alignment.Bottom)
      }
      .width(StyleConstants.FULL_PERCENT)
      .height(StyleConstants.FULL_PERCENT)
      .backgroundColor(StyleConstants.COLOR_PRIMARY)
    }
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.pageStack = context.pathStack
    })
  }
}

@Builder
export function ArticlePageBuilder(articleData: string) {
  ArticlePage({ articleData: articleData })
}
