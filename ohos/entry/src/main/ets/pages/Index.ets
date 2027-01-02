import common from '@ohos.app.ability.common';
import { FlutterPage } from '@ohos/flutter_ohos'
import { HdsTabs, HdsTabsController, hdsMaterial } from '@kit.UIDesignKit';
import { AppStorage } from '@kit.ArkUI';
import { HdsNavBridge } from '../bridge/HdsNavBridge';

let storage = LocalStorage.getShared()
const EVENT_BACK_PRESS = 'EVENT_BACK_PRESS'

@Entry(storage)
@Component
struct Index {
  private context = getContext(this) as common.UIAbilityContext
  @LocalStorageLink('viewId') viewId: string = "";
  @StorageLink('hdsEnabled') hdsEnabled: boolean = false;
  @StorageLink('hdsVisible') hdsVisible: boolean = false;
  @StorageLink('hdsIndex') hdsIndex: number = 0;
  private hdsController: HdsTabsController = new HdsTabsController();

  build() {
    // 页面底色跟随深浅色：Flutter 首帧到来之前，ArkUI 会先绘制这层背景，
    // 不设置的话夜间模式会闪一下白屏。
    Stack({ alignContent: Alignment.Bottom }) {
      Column() {
        FlutterPage({ viewId: this.viewId })
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.start_window_background'))

      if (this.hdsEnabled && this.hdsVisible) {
        HdsTabs({ index: this.hdsIndex, controller: this.hdsController }) {
          TabContent() {
          }
          .tabBar(new BottomTabBarStyle($r('sys.media.ohos_ic_public_home'), '首页'))

          TabContent() {
          }
          .tabBar(new BottomTabBarStyle($r('sys.media.ohos_ic_public_message'), '论坛'))

          TabContent() {
          }
          .tabBar(new BottomTabBarStyle($r('sys.media.ohos_ic_public_favorite'), '收藏'))

          TabContent() {
          }
          .tabBar(new BottomTabBarStyle($r('sys.media.ohos_ic_public_more'), '更多'))
        }
        .width('100%')
        .height(84)
        .barOverlap(true)
        .barPosition(BarPosition.End)
        .vertical(false)
        .barFloatingStyle({
          barSideMargin: 16,
          barBottomMargin: 8,
          systemMaterialEffect: {
            materialType: hdsMaterial.MaterialType.IMMERSIVE,
            materialLevel: hdsMaterial.MaterialLevel.ADAPTIVE,
          },
        })
        .onChange((index: number) => {
          if (index !== this.hdsIndex) {
            AppStorage.setOrCreate('hdsIndex', index);
            HdsNavBridge.notifyTabSelected(index);
          }
        })
        .onTabBarClick((index: number) => {
          if (index === this.hdsIndex) {
            HdsNavBridge.notifyTabReselect(index);
          }
        })
      }
    }
    .width('100%')
    .height('100%')
  }

  onBackPress(): boolean {
    this.context.eventHub.emit(EVENT_BACK_PRESS)
    return true
  }
}
