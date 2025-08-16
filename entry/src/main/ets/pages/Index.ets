import { faceDetector } from '@kit.CoreVisionKit';
import { fp2pxUtil } from '../common/CommonUtils';
import { HomeTabPage } from '../view/HomeTabPage';
import { DiscoverTabPage } from '../view/DiscoverTabPage';
import { MessageTabPage } from '../view/MessageTabPage';
import { ProfileTabPage } from '../view/ProfileTabPage';

@Entry
@Component
struct Index {

  @State currentIndex:number = 0;
  @StorageLink('toggleState') toggleState:boolean = false;
  private  tabsController:TabsController = new TabsController()

  @Builder
  tabBuilder(img:Resource,title:Resource,index:number){
    Column(){
      Image(img)
        .width(24)
        .height(24)
        .fillColor(this.currentIndex === index ? '#0a59f7' : '#66000000')
      Text(title)
        .margin({top:'4vp'})
        .fontSize(this.toggleState ? 10 : fp2pxUtil(10))
        .fontWeight(500)
        .fontColor(this.currentIndex === index ? '#0a59f7' : '#66000000' )


    }
    .justifyContent(FlexAlign.Center)
    .onClick(()=>{
      this.currentIndex = index;
      this.tabsController.changeIndex(index);
    })
  }

  build() {
    Tabs({barPosition:BarPosition.End,controller: this.tabsController}){
      TabContent(){
        HomeTabPage()
      }.tabBar(this.tabBuilder($r('app.media.person'),$r('app.string.home'),0))

      TabContent() {
        DiscoverTabPage()
      }
      .tabBar(this.tabBuilder($r('app.media.search'), $r('app.string.discover'), 1))

      TabContent() {
        MessageTabPage()
      }
      .tabBar(this.tabBuilder($r('app.media.mine'), $r('app.string.message'), 2))

      TabContent() {
        ProfileTabPage()
      }
      .tabBar(this.tabBuilder($r('app.media.setting'), $r('app.string.profile'), 3))

    }.width('100%')
    .barHeight(56)
    .vertical(false)
    .barMode(BarMode.Fixed)
    .onChange((index:number)=>{
      this.currentIndex = index;
    })
    .backgroundColor('#FFF1F3F5')
    .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])

  }
}


