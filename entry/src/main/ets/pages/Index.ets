import { CategoryResource } from '../model/CategoryResource'
import { ListItems } from '../component/ListItem';
import StyleConstants from '../common/constants/StyleConstants';
import { NewsPageBuilder } from '../pages/NewsPage';
import { ArticlePageBuilder } from '../pages/ArticlePage';
import { BookmarksPageBuilder } from '../pages/BookmarksPage';
import { ArcList, ArcListItem, ArcListAttribute, ArcListItemAttribute } from '@ohos.arkui.ArcList';
import { ArcScrollBar } from '@ohos.arkui.ArcScrollBar';

class CategoryDataSource implements IDataSource {
  private data: CategoryResource[] = []

  constructor(data: CategoryResource[]) {
    this.data = data
  }

  totalCount(): number {
    return this.data.length
  }

  getData(index: number): CategoryResource {
    return this.data[index]
  }

  registerDataChangeListener(_listener: DataChangeListener): void {}
  unregisterDataChangeListener(_listener: DataChangeListener): void {}
}

@Entry
@Component
struct Index {
  private dataSource: CategoryDataSource = new CategoryDataSource([])
  pageStack: NavPathStack = new NavPathStack()
  private scroller: Scroller = new Scroller()

  aboutToAppear(): void {
    const itemLists: CategoryResource[] = [
      { category: 'Bookmarks', resource: $r('sys.media.ohos_ic_public_device_matebook') },
      { category: 'Business', resource: $r('app.media.business') },
      { category: 'Entertainment', resource: $r('app.media.entertainment') },
      { category: 'General', resource: $r('app.media.general') },
      { category: 'Health', resource: $r('app.media.health') },
      { category: 'Politics', resource: $r('app.media.politics') },
      { category: 'Science', resource: $r('app.media.science') },
      { category: 'Sports', resource: $r('app.media.sports') },
      { category: 'Technology', resource: $r('app.media.technology') }
    ]
    this.dataSource = new CategoryDataSource(itemLists)
  }

  @Builder
  PageMap(name: string, param: Object) {
    if (name === 'NewsPage') {
      NewsPageBuilder(param as string)
    } else if (name === 'ArticlePage') {
      ArticlePageBuilder(param as string)
    } else if (name === 'BookmarksPage') {
      BookmarksPageBuilder()
    }
  }

  build() {
    Navigation(this.pageStack) {
      Stack() {
        ArcList({ scroller: this.scroller }) {
          ArcListItem() {
            Text($r('app.string.app_name'))
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.White)
          }

          LazyForEach(this.dataSource, (item: CategoryResource) => {
            ArcListItem() {
              ListItems({
                title: item.category,
                image: item.resource
              })
            }
            .onClick(() => {
              if (item.category === 'Bookmarks') {
                this.pageStack.pushPathByName('BookmarksPage', '')
              } else {
                this.pageStack.pushPathByName('NewsPage', item.category)
              }
            })
          }, (item: CategoryResource) => item.category)
        }
        .width(StyleConstants.FULL_PERCENT)
        .height(StyleConstants.FULL_PERCENT)
        .backgroundColor(StyleConstants.COLOR_PRIMARY)

        ArcScrollBar({ scroller: this.scroller })
      }
      .width(StyleConstants.FULL_PERCENT)
      .height(StyleConstants.FULL_PERCENT)
    }
    .navDestination(this.PageMap)
    .hideTitleBar(true)
  }
}
