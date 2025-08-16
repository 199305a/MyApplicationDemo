import PreferenceUtils, { fp2pxUtil } from '../common/CommonUtils';

@Component
export struct DiscoverTabPage {
  @StorageLink('toggleState') toggleState: boolean = false;
  @StorageLink('fontSizeOffset') fontSizeOffset: number = 0;
  @StorageLink('fontWeightOffset') fontWeightOffset: number = 400;
  @StorageLink('fontOffset') fontOffset: string = '';

  aboutToAppear(): void {
    this.fontSizeOffset = PreferenceUtils.getFontSize();
    this.fontWeightOffset = PreferenceUtils.getFontWeight();
    this.fontOffset = PreferenceUtils.getFont();
  }

  build() {
    Column() {
      // 顶部标题
      Text($r('app.string.discover'))
        .fontSize(this.toggleState ? 24 : fp2pxUtil(24))
        .fontWeight(700)
        .width('100%')
        .textAlign(TextAlign.Center)
        .margin({ top: 16, bottom: 16 })
      
      // 分类标签
      Row({ space: 12 }) {
        ForEach(['推荐', '热门', '最新', '关注'], (item: string) => {
          Text(item)
            .fontSize(this.toggleState ? 14 : fp2pxUtil(14 + this.fontSizeOffset))
            .fontWeight(this.toggleState ? 400 : this.fontWeightOffset)
            .fontFamily(this.fontOffset)
            .padding({ left: 16, right: 16, top: 8, bottom: 8 })
            .backgroundColor(item === '推荐' ? '#0A59F7' : '#F5F5F5')
            .fontColor(item === '推荐' ? '#FFFFFF' : '#333333')
            .borderRadius(20)
        })
      }
      .width('100%')
      .padding({ left: 16, right: 16 })
      .margin({ bottom: 16 })
      
      // 推荐内容卡片
      List({ space: 16 }) {
        ForEach([1, 2, 3, 4, 5], (index: number) => {
          ListItem() {
            Column({ space: 12 }) {
              // 卡片头部
              Row() {
                Image($r('app.media.Public_avatar'))
                  .width(40)
                  .height(40)
                  .borderRadius(20)
                Column({ space: 4 }) {
                  Text(`用户${index}`)
                    .fontSize(this.toggleState ? 16 : fp2pxUtil(16 + this.fontSizeOffset))
                    .fontWeight(this.toggleState ? 500 : this.fontWeightOffset)
                    .fontFamily(this.fontOffset)
                  Text('2小时前')
                    .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                    .fontColor('#999')
                    .fontFamily(this.fontOffset)
                }
                .alignItems(HorizontalAlign.Start)
                .margin({ left: 12 })
                Blank()
                Image($r('app.media.dot_grid'))
                  .width(20)
                  .height(20)
              }
              .width('100%')
              
              // 内容
              Text(`这是第${index}条发现内容，包含了一些有趣的信息和分享。用户可以在这里看到各种推荐的内容。`)
                .fontSize(this.toggleState ? 14 : fp2pxUtil(14 + this.fontSizeOffset))
                .fontWeight(this.toggleState ? 400 : this.fontWeightOffset)
                .fontFamily(this.fontOffset)
                .width('100%')
                .textAlign(TextAlign.Start)
              
              // 图片占位
              if (index % 2 === 0) {
                Image($r('app.media.background'))
                  .width('100%')
                  .height(200)
                  .borderRadius(8)
                  .objectFit(ImageFit.Cover)
              }
              
              // 操作按钮
              Row({ space: 16 }) {
                Row({ space: 4 }) {
                  Image($r('app.media.up_off'))
                    .width(20)
                    .height(20)
                  Text('点赞')
                    .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                    .fontColor('#666')
                    .fontFamily(this.fontOffset)
                }
                
                Row({ space: 4 }) {
                  Image($r('app.media.mine'))
                    .width(20)
                    .height(20)
                  Text('评论')
                    .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                    .fontColor('#666')
                    .fontFamily(this.fontOffset)
                }
                
                Row({ space: 4 }) {
                  Image($r('app.media.send_off'))
                    .width(20)
                    .height(20)
                  Text('分享')
                    .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                    .fontColor('#666')
                    .fontFamily(this.fontOffset)
                }
              }
              .width('100%')
              .justifyContent(FlexAlign.Start)
            }
            .width('100%')
            .padding(16)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .shadow({ radius: 4, color: '#00000010', offsetX: 0, offsetY: 2 })
          }
        })
      }
      .width('100%')
      .height('100%')
      .padding({ left: 16, right: 16, bottom: 64 })
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F8F9FA')
  }
}
