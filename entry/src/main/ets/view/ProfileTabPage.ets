import PreferenceUtils, { fp2pxUtil } from '../common/CommonUtils';

// 定义消息项接口
interface Message {
  title: string;
  subtitle: string;
  icon: string;

}

@Component
export struct ProfileTabPage {
  @StorageLink('toggleState') toggleState: boolean = false;
  @StorageLink('fontSizeOffset') fontSizeOffset: number = 0;
  @StorageLink('fontWeightOffset') fontWeightOffset: number = 400;
  @StorageLink('fontOffset') fontOffset: string = '';



  private menuItems:Message[] = [
    { icon: 'setting', title: '设置', subtitle: '账户设置、隐私设置等' },
    { icon: 'person', title: '个人资料', subtitle: '编辑个人信息' },
    { icon: 'search', title: '帮助与反馈', subtitle: '常见问题、意见反馈' },
    { icon: 'mine', title: '关于我们', subtitle: '版本信息、用户协议' }
  ];

  aboutToAppear(): void {
    this.fontSizeOffset = PreferenceUtils.getFontSize();
    this.fontWeightOffset = PreferenceUtils.getFontWeight();
    this.fontOffset = PreferenceUtils.getFont();
  }

  build() {
    Column() {
      // 顶部标题
      Text($r('app.string.profile'))
        .fontSize(this.toggleState ? 24 : fp2pxUtil(24))
        .fontWeight(700)
        .width('100%')
        .textAlign(TextAlign.Center)
        .margin({ top: 16, bottom: 16 })
      
      // 用户信息卡片
      Column() {
        Row() {
          Image($r('app.media.Public_avatar'))
            .width(80)
            .height(80)
            .borderRadius(40)
          
          Column({ space: 8 }) {
            Text($r('app.string.user_nickname'))
              .fontSize(this.toggleState ? 20 : fp2pxUtil(20 + this.fontSizeOffset))
              .fontWeight(this.toggleState ? 600 : this.fontWeightOffset)
              .fontFamily(this.fontOffset)
              .fontColor('#333333')
            
            Text($r('app.string.user_id'))
              .fontSize(this.toggleState ? 14 : fp2pxUtil(14 + this.fontSizeOffset))
              .fontColor('#666666')
              .fontFamily(this.fontOffset)
            
            Row({ space: 16 }) {
              Column() {
                Text('128')
                  .fontSize(this.toggleState ? 18 : fp2pxUtil(18 + this.fontSizeOffset))
                  .fontWeight(this.toggleState ? 600 : this.fontWeightOffset)
                  .fontFamily(this.fontOffset)
                  .fontColor('#333333')
                Text($r('app.string.follow'))
                  .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                  .fontColor('#666666')
                  .fontFamily(this.fontOffset)
              }
              
              Column() {
                Text('256')
                  .fontSize(this.toggleState ? 18 : fp2pxUtil(18 + this.fontSizeOffset))
                  .fontWeight(this.toggleState ? 600 : this.fontWeightOffset)
                  .fontFamily(this.fontOffset)
                  .fontColor('#333333')
                Text($r('app.string.fans'))
                  .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                  .fontColor('#666666')
                  .fontFamily(this.fontOffset)
              }
              
              Column() {
                Text('512')
                  .fontSize(this.toggleState ? 18 : fp2pxUtil(18 + this.fontSizeOffset))
                  .fontWeight(this.toggleState ? 600 : this.fontWeightOffset)
                  .fontFamily(this.fontOffset)
                  .fontColor('#333333')
                Text($r('app.string.likes'))
                  .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                  .fontColor('#666666')
                  .fontFamily(this.fontOffset)
              }
            }
          }
          .alignItems(HorizontalAlign.Start)
          .margin({ left: 16 })
          .layoutWeight(1)
        }
        .width('100%')
        
        // 编辑资料按钮
        Button($r('app.string.edit_profile'))
          .width('100%')
          .height(40)
          .margin({ top: 16 })
          .backgroundColor('#0A59F7')
          .fontColor('#FFFFFF')
          .borderRadius(20)
          .fontSize(this.toggleState ? 14 : fp2pxUtil(14 + this.fontSizeOffset))
          .fontWeight(this.toggleState ? 500 : this.fontWeightOffset)
          .fontFamily(this.fontOffset)
      }
      .width('100%')
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius(16)
      .margin({ bottom: 16 })
      
      // 功能菜单
      List({ space: 8 }) {
        ForEach(this.menuItems, (item:Message) => {
          ListItem() {
            Row() {
              Image($r(`app.media.${item.icon}`))
                .width(24)
                .height(24)
                .fillColor('#666666')
              
              Column({ space: 2 }) {
                Text(item.title)
                  .fontSize(this.toggleState ? 16 : fp2pxUtil(16 + this.fontSizeOffset))
                  .fontWeight(this.toggleState ? 500 : this.fontWeightOffset)
                  .fontFamily(this.fontOffset)
                  .fontColor('#333333')
                
                Text(item.subtitle)
                  .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                  .fontColor('#999999')
                  .fontFamily(this.fontOffset)
              }
              .alignItems(HorizontalAlign.Start)
              .margin({ left: 12 })
              .layoutWeight(1)
              
              Image($r('app.media.arrow_up'))
                .width(16)
                .height(16)
                .fillColor('#CCCCCC')
                .rotate({ angle: 90 })
            }
            .width('100%')
            .padding(16)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .onClick(() => {
              console.log(`点击了${item.title}`);
            })
          }
        })
      }
      .width('100%')
      .height('100%')
      .padding({ bottom: 64 })
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .padding({ left: 16, right: 16 })
    .backgroundColor('#F8F9FA')
  }
}
