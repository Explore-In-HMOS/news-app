import { MockNewsService } from '../service/MockNewsService';
import { Article } from '../model/Article';
import StyleConstants from '../common/constants/StyleConstants';
import { ArcList, ArcListItem, ArcListItemAttribute, ArcListAttribute } from '@ohos.arkui.ArcList';
import { ArcScrollBar } from '@ohos.arkui.ArcScrollBar';
import { ArcButton, ArcButtonOptions, ArcButtonStyleMode, ColorMetrics, LengthMetrics, LengthUnit } from '@kit.ArkUI';

class ArticleDataSource implements IDataSource {
  private data: Article[] = []

  constructor(data: Article[]) {
    this.data = data
  }

  totalCount(): number {
    return this.data.length
  }

  getData(index: number): Article {
    return this.data[index]
  }

  registerDataChangeListener(_listener: DataChangeListener): void {
  }

  unregisterDataChangeListener(_listener: DataChangeListener): void {
  }
}

@Component
struct NewsPage {
  @Prop category: string
  @State articles: Article[] = []
  @State isLoading: boolean = true
  private pageStack: NavPathStack = new NavPathStack()
  private dataSource: ArticleDataSource = new ArticleDataSource([])
  private scroller: Scroller = new Scroller()
  private backBtnOptions: ArcButtonOptions = new ArcButtonOptions({})

  aboutToAppear(): void {
    this.isLoading = true
    const service = new MockNewsService()
    this.articles = service.getArticlesByCategory(this.category).articles
    this.dataSource = new ArticleDataSource(this.articles)
    this.isLoading = false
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
        if (this.isLoading) {
          LoadingProgress()
            .width(40)
            .height(40)
            .color(Color.White)
        } else if (this.articles.length === 0) {
          Text('No articles available')
            .fontColor(Color.White)
            .fontSize(StyleConstants.FONT_SIZE)
        } else {
          ArcList({ scroller: this.scroller }) {
            ArcListItem() {
              Text(this.category)
                .fontSize(StyleConstants.FONT_SIZE_CATEGORY)
                .fontWeight(FontWeight.Bold)
                .fontColor(Color.White)
                .padding({ top: 8, bottom: 4 })
            }

            forEach(this.dataSource, (item: Article) => {
              ArcListItem() {
                Column() {
                  Text(item.title)
                    .fontSize(StyleConstants.FONT_SIZE)
                    .fontWeight(FontWeight.Bold)
                    .fontColor(Color.White)
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })

                  Text(item.description ?? '')
                    .fontSize(StyleConstants.FONT_SIZE_SMALL)
                    .fontColor(Color.White)
                    .opacity(StyleConstants.TEXT_OPACITY_MEDIUM)
                    .margin({ top: StyleConstants.LIST_ITEM_MARGIN_TOP })
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                }
                .padding(StyleConstants.CARD_PADDING)
                .backgroundColor(StyleConstants.COLOR_CARD_BG)
                .borderRadius(StyleConstants.CARD_RADIUS)
                .margin(StyleConstants.MARGIN_SMALL)
                .width(StyleConstants.FULL_PERCENT)
              }
              .onClick(() => {
                this.pageStack.pushPathByName('ArticlePage', JSON.stringify(item))
              })
            }, (item: Article) => item.title)
          }
          .space(LengthMetrics.px(10))
          .width(StyleConstants.FULL_PERCENT)
          .height(StyleConstants.FULL_PERCENT)
          .backgroundColor(StyleConstants.COLOR_PRIMARY)

          ArcScrollBar({ scroller: this.scroller })
        }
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
export function NewsPageBuilder(category: string) {
  NewsPage({ category: category })
}
