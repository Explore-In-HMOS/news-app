import { Article } from '../model/Article';
import { BookmarkService } from '../service/BookmarkService';
import StyleConstants from '../common/constants/StyleConstants';
import { ArcScrollBar } from '@ohos.arkui.ArcScrollBar';
import { ArcList, ArcListItem } from '@ohos.arkui.ArcList';
import { ArcButton, ArcButtonOptions, ArcButtonStyleMode, ColorMetrics, LengthMetrics, LengthUnit } from '@kit.ArkUI';

class BookmarkDataSource implements IDataSource {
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
struct BookmarksPage {
  @State bookmarks: Article[] = []
  private pageStack: NavPathStack = new NavPathStack()
  private bookmarkService: BookmarkService = new BookmarkService()
  private dataSource: BookmarkDataSource = new BookmarkDataSource([])
  private scroller: Scroller = new Scroller()
  private backBtnOptions: ArcButtonOptions = new ArcButtonOptions({})

  aboutToAppear(): void {
    this.bookmarks = this.bookmarkService.getBookmarks()
    this.dataSource = new BookmarkDataSource(this.bookmarks)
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
        if (this.bookmarks.length === 0) {
          Text('No bookmarks yet')
            .fontColor(Color.White)
            .fontSize(StyleConstants.FONT_SIZE)
            .opacity(StyleConstants.TEXT_OPACITY_MEDIUM)
        } else {
          ArcList({ scroller: this.scroller }) {
            ArcListItem() {
              Text('Bookmarks')
                .fontSize(StyleConstants.FONT_SIZE_CATEGORY)
                .fontWeight(FontWeight.Bold)
                .fontColor(Color.White)
                .padding({ top: 8, bottom: 4 })
            }

            forEach(
              this.dataSource,
              (item: Article) => {
                ArcListItem() {
                  Column() {
                    Text(item.title)
                      .fontSize(StyleConstants.FONT_SIZE)
                      .fontWeight(FontWeight.Bold)
                      .fontColor(Color.White)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    if (item.description) {
                      Text(item.description)
                        .fontSize(StyleConstants.FONT_SIZE_SMALL)
                        .fontColor(Color.White)
                        .opacity(StyleConstants.TEXT_OPACITY_MEDIUM)
                        .margin({ top: StyleConstants.LIST_ITEM_MARGIN_TOP })
                        .maxLines(2)
                        .textOverflow({ overflow: TextOverflow.Ellipsis })
                    }
                  }
                  .padding(StyleConstants.CARD_PADDING)
                  .backgroundColor(StyleConstants.COLOR_CARD_BG)
                  .borderRadius(StyleConstants.CARD_RADIUS)
                  .width(StyleConstants.FULL_PERCENT)
                }
                .onClick(() => {
                  this.pageStack.pushPathByName('ArticlePage', JSON.stringify(item))
                })
              },
              (item: Article) => item.title.toString())
          }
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
export function BookmarksPageBuilder() {
  BookmarksPage()
}
