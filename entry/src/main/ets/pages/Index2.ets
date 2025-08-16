import { ChatPage } from './ChatPage';
import { Item, CommonConstants } from '../common/CommonConstants';


@Entry
@Component
struct Index2 {
  @State isFlag: boolean = false;
  @Provide('NavPathStack') pageStack: NavPathStack = new NavPathStack()
  @State sortedList: Item[] = [];
  @State dragItem: Item = {
    id: -1,
    image: $r('app.media.Public_avatar'),
    name: '',
    message: [],
    isNewMessage: false,
    time: '',
    isTop: false
  }

  @Builder
  PagesMap(name: string, param: string) {
    if (name === 'ChatPage') {
      ChatPage()
    }
  }

  sortList() {
    this.sortedList = CommonConstants.MESSAGE_LIST.sort((a, b) => {
      if (a.isTop && b.isTop) {
        return -1;
      } else if (!a.isTop && b.isTop) {

        return 1
      }
      return a.id - b.id
    })
  }

  aboutToAppear(): void {
    this.sortList();
    this.pageStack.disableAnimation(true);
  }

  @Builder
  dragFloatView(item: Item) {
    Row() {
      if (item.isNewMessage) {
        Badge({ value: "", position: BadgePosition.RightTop, style: { badgeSize: 8, badgeColor: '#FA2A2D' } }) {
          Image(item.image)
            .width(48)
            .height(48)
        }
      } else {
        Image(item.image)
          .width(48)
          .height(48)
      }

    }.width('100%')
    .height(72)
    .backgroundColor(item.isTop ? '#4497FF' : 'rgba(240,240,240,1)')
    .justifyContent(FlexAlign.SpaceAround)
  }
  // Switch top status.
  toggleTop(item: Item) {
    item.isTop = !item.isTop;
    this.sortList();
  }
  @Builder
  itemEnd(item:Item,index:number){
     Row(){
       Image($r(item.isTop ? 'app.media.up_off' : 'app.media.up_on'))
         .width(24)
         .height(24)
         .margin({ right: 8 })
         .onClick(() => {
           this.toggleTop(item);
         })
       Image($r('app.media.delete'))
         .width(24)
         .height(24)
         .onClick(() => {
           this.sortedList.splice(index, 1);
         })
     }
     .padding(4)
     .height('100%')
     .backgroundColor('#F1F3F5')
     .justifyContent(FlexAlign.SpaceEvenly)
  }

  private scroller: Scroller = new Scroller();
  @StorageProp('topRectHeight') topRectHeight: number = 0;

  build() {
    Navigation(this.pageStack) {
      Stack({ alignContent: Alignment.BottomEnd }) {
        Column() {
          List({ space: 1, scroller: this.scroller }) {

            ForEach(this.sortedList, (item: Item, index: number) => {
              ListItem() {
                Row() {
                  if (item.isNewMessage) {
                    Badge({
                      value: '',
                      position: BadgePosition.RightTop,
                      style: { badgeSize: 8, badgeColor: '#FA2A2D' }
                    }) {
                      Image(item.image)
                        .width(48)
                        .height(48)
                    }
                  } else {
                    Image(item.image)
                      .width(48)
                      .height(48)
                  }

                  Column() {
                    Row() {
                      Column() {
                        Text(item.name)
                          .fontSize(16)
                          .fontWeight(FontWeight.Bold)
                          .margin({ bottom: 8 })
                          .textAlign(TextAlign.Start)
                        Text(item.message[item.message.length - 1].msg)
                          .fontSize(16)
                          .maxLines(1)
                          .constraintSize({ maxWidth: '70%' })
                          .textOverflow({ overflow: TextOverflow.Ellipsis })
                      }
                      .height('100%')
                      .justifyContent(FlexAlign.Center)
                      .alignItems(HorizontalAlign.Start)

                      Text(item.time)
                        .fontSize(12)
                        .margin({ bottom: 20 })
                        .fontColor(item.isTop ? Color.Black : Color.Gray)
                    }
                    .width('80%')
                    .justifyContent(FlexAlign.SpaceBetween)
                    Line().width('328vp').height(1).stroke(Color.Black).backgroundColor('#F5F5F5')
                  }
                }
                .width('100%')
                .height(72)
                .padding({ left: 4, right: 4 })
                .borderRadius(16)
                .backgroundColor(item.isTop ? 'rgba(10, 89, 247, 0.2)' : '#FFFFFF')
                .justifyContent(FlexAlign.SpaceAround)
              }
              .visibility(item == this.dragItem ? Visibility.Hidden : Visibility.Visible)
              .onClick(() => {
                this.pageStack.pushPathByName('ChatPage', item)
              })
              .transition({ type: TransitionType.Delete, opacity: 0 })
              .swipeAction({
                end:{
                  builder:()=>{
                    this.itemEnd(item,index);
                  },
                  actionAreaDistance:56,
                  onAction:()=>{
                    this.getUIContext().animateTo({duration:1000},()=>{
                      this.sortedList.splice(index,1);
                    })
                  }
                },
                edgeEffect:SwipeEdgeEffect.Spring
              })
            }, (item: Item) => item.id.toString() + item.isTop)

          }
          .width('100%')
          .height('100%')
          .scrollBar(BarState.Off)
          .contentEndOffset(8)
          .sticky(StickyStyle.Header)
          .onWillScroll(() => {
            if (this.scroller.currentOffset().yOffset > 100) {
              this.isFlag = true;
            } else {
              this.isFlag = false;
            }
          })
          .onItemMove(() => {
            return true;
          })
          .onItemDragStart((event: ItemDragInfo, itemIndex: number) => {
            this.dragItem = this.sortedList[itemIndex];
            return this.dragFloatView(this.dragItem);
          })
          .onItemDragMove((event: ItemDragInfo, itemIndex: number, insertIndex: number) => {
              this.getUIContext().animateTo({duration:200,curve:Curve.Linear},()=>{
                let deleteIndex = this.sortedList.indexOf(this.dragItem);
                this.sortedList.splice(deleteIndex,1)
                this.sortedList.splice(insertIndex,0,this.dragItem);
              })
          })
          .onItemDrop(() => {
            this.dragItem = {
              id: -1,
              image: $r('app.media.Public_avatar'),
              name: '',
              message: [],
              isNewMessage: false,
              time: '',
              isTop: false
            };
          })
        }
        .padding(10)
        .width('100%')
        .height('100%')

        if (this.isFlag){
          Image($r('app.media.arrow_up_circle_fill'))
            .width(36)
            .height(36)
            .margin({right:10,bottom:10})
            .onClick(()=>{
              this.scroller.scrollToIndex(0,true);
              this.isFlag = false;
            })
        }

      }
      .width('100%')
      .height('100%')
    }
    .title($r('app.string.Sample_title'))
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(true)
    .mode(NavigationMode.Stack)
    .navDestination(this.PagesMap)
    .padding({ top: this.getUIContext().px2vp(this.topRectHeight) })
  }
}