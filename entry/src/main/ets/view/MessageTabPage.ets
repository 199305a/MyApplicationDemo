import PreferenceUtils, { fp2pxUtil } from '../common/CommonUtils';



// 定义消息项类
interface Message {
  id: number;
  name: string;
  avatar: string;
  lastMessage: string;
  time: string;
  unread: number;
}

@Component
export struct MessageTabPage {
  @StorageLink('toggleState') toggleState: boolean = false;
  @StorageLink('fontSizeOffset') fontSizeOffset: number = 0;
  @StorageLink('fontWeightOffset') fontWeightOffset: number = 400;
  @StorageLink('fontOffset') fontOffset: string = '';

  private messageList:Message[] = [
    { id: 1, name: '张三', avatar: 'avatar_blue', lastMessage: '你好，最近怎么样？', time: '14:30', unread: 2 },
    { id: 2, name: '李四', avatar: 'avatar_pink', lastMessage: '明天一起吃饭吧', time: '12:15', unread: 0 },
    { id: 3, name: '王五', avatar: 'avatar_purple', lastMessage: '项目进展如何？', time: '昨天', unread: 1 },
    { id: 4, name: '赵六', avatar: 'avatar_blue', lastMessage: '收到，谢谢！', time: '昨天', unread: 0 },
    { id: 5, name: '孙七', avatar: 'avatar_pink', lastMessage: '周末有空吗？', time: '周一', unread: 3 }
  ];


  // 生成更多测试数据
  private generateTestMessages(count: number): Message[] {
    const names = ['张三', '李四', '王五', '赵六', '孙七', '周八', '钱九', '吴十', '郑十一', '王十二'];
    const avatars = ['avatar_blue', 'avatar_pink', 'avatar_purple'];
    const messages = [
      '你好，最近怎么样？',
      '明天一起吃饭吧',
      '项目进展如何？',
      '收到，谢谢！',
      '周末有空吗？',
      '今晚打游戏吗？',
      '请尽快回复',
      '已阅',
      '下周开会',
      '祝你开心'
    ];
    const times = ['14:30', '12:15', '昨天', '周一', '09:00', '刚刚', '1小时前', '前天', '10:45', '18:20'];
    let result: Message[] = [];
    for (let i = 0; i < count; i++) {
      result.push({
        id: i + 100,
        name: names[i % names.length] + (i + 1),
        avatar: avatars[i % avatars.length],
        lastMessage: messages[i % messages.length],
        time: times[i % times.length],
        unread: Math.floor(Math.random() * 5)
      });
    }
    return result;
  }

  



  aboutToAppear(): void {
    this.fontSizeOffset = PreferenceUtils.getFontSize();
    this.fontWeightOffset = PreferenceUtils.getFontWeight();
    this.fontOffset = PreferenceUtils.getFont();
  }

  build() {
    Column() {
      // 顶部标题
      Text($r('app.string.message'))
        .fontSize(this.toggleState ? 24 : fp2pxUtil(24))
        .fontWeight(700)
        .width('100%')
        .textAlign(TextAlign.Center)
        .margin({ top: 16, bottom: 16 })
      
      // 搜索框
      Search({ placeholder: $r('app.string.search_chat') })
        .borderWidth(1.5)
        .backgroundColor('#FFF1F3F5')
        .margin({ top: 10, bottom: 12 })
        .searchIcon({ src: $r('app.media.search') })
        .placeholderFont({ size: this.toggleState ? 16 : fp2pxUtil(16), weight: 400 })
      
      // 消息列表
       List({ space: 0 }) {
        ForEach(this.messageList, (item:Message) => {
          ListItem() {
            Row() {
              // 头像
              Stack() {
                Image($r(`app.media.${item.avatar}`))
                  .width(50)
                  .height(50)
                  .borderRadius(25)
                
                // 未读消息数量
                if (item.unread > 0) {
                  Text(item.unread.toString())
                    .fontSize(10)
                    .fontColor('#FFFFFF')
                    .backgroundColor('#FF4757')
                    .borderRadius(10)
                    .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                    .position({ x: '75%', y: '-10%' })
                }
              }
              
              // 消息内容
              Column({ space: 4 }) {
                Row() {
                  Text(item.name)
                    .fontSize(this.toggleState ? 16 : fp2pxUtil(16 + this.fontSizeOffset))
                    .fontWeight(this.toggleState ? 500 : this.fontWeightOffset)
                    .fontFamily(this.fontOffset)
                    .fontColor('#333333')
                  
                  Blank()
                  
                  Text(item.time)
                    .fontSize(this.toggleState ? 12 : fp2pxUtil(12 + this.fontSizeOffset))
                    .fontColor('#999999')
                    .fontFamily(this.fontOffset)
                }
                .width('100%')
                
                Text(item.lastMessage)
                  .fontSize(this.toggleState ? 14 : fp2pxUtil(14 + this.fontSizeOffset))
                  .fontWeight(this.toggleState ? 400 : this.fontWeightOffset)
                  .fontFamily(this.fontOffset)
                  .fontColor('#666666')
                  .width('100%')
                  .textAlign(TextAlign.Start)
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
              }
              .alignItems(HorizontalAlign.Start)
              .margin({ left: 12 })
              .layoutWeight(1)
            }
            .width('100%')
            .padding(16)
            .backgroundColor('#FFFFFF')
            .onClick(() => {
              // 点击进入聊天详情
              console.log(`进入与${item.name}的聊天`);
            })
          }
        })
      }
      .width('100%')
      .height('100%')
      .padding({ bottom: 64 })
      .scrollBar(BarState.Off)
      .divider({
        strokeWidth: 0.5,
        color: '#E5E5E5',
        startMargin: 78,
        endMargin: 16
      })
    }

    // 设置组件宽度为100%，高度为100%
    .width('100%')
    .height('100%')
    // 设置左右内边距为16
    .padding({ left: 16, right: 16 })
    // 设置背景颜色为浅灰色
    .backgroundColor('#F8F9FA')
  }
}
