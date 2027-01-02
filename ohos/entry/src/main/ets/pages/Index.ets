import common from '@ohos.app.ability.common';
import { FlutterPage } from '@ohos/flutter_ohos'
import { window } from '@kit.ArkUI';
import { HdsTabs, HdsTabsController, hdsMaterial } from '@kit.UIDesignKit';
import { notifyHdsTabReselect, notifyHdsTabSelected } from '../bridge/HdsNavBridge';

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
  @StorageLink('hdsPrimary') hdsPrimary: string = '#FF6750A4';
  @StorageLink('hdsUnselected') hdsUnselected: string = '#FF79747E';
  @StorageLink('hdsSurface') hdsSurface: string = '#CCFFFFFF';
  @State safeBottom: number = 0;
  private hdsController: HdsTabsController = new HdsTabsController();

  aboutToAppear(): void {
    this.measureSafeBottom();
  }

  private measureSafeBottom(): void {
    window.getLastWindow(this.context).then((mainWindow: window.Window) => {
      try {
        const area = mainWindow.getWindowAvoidArea(
          window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR,
        );
        this.safeBottom = px2vp(area.bottomRect.height);
      } catch (_) {
        this.safeBottom = 0;
      }
    }).catch(() => {
      this.safeBottom = 0;
    });
  }

  private tabStyle(normal: Resource, selected: Resource, label: string): BottomTabBarStyle {
    return new BottomTabBarStyle({ normal: normal, selected: selected }, label)
      .iconStyle({
        selectedColor: this.hdsPrimary,
        unselectedColor: this.hdsUnselected,
      })
      .labelStyle({
        selectedColor: this.hdsPrimary,
        unselectedColor: this.hdsUnselected,
      });
  }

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
          .tabBar(this.tabStyle(
            $r('app.media.hds_home_outline'),
            $r('app.media.hds_home'),
            '首页',
          ))

          TabContent() {
          }
          .tabBar(this.tabStyle(
            $r('app.media.hds_forum_outline'),
            $r('app.media.hds_forum'),
            '论坛',
          ))

          TabContent() {
          }
          .tabBar(this.tabStyle(
            $r('app.media.hds_favorite_outline'),
            $r('app.media.hds_favorite'),
            '收藏',
          ))

          TabContent() {
          }
          .tabBar(this.tabStyle(
            $r('app.media.hds_more_outline'),
            $r('app.media.hds_more'),
            '更多',
          ))
        }
        .width('100%')
        .height(84 + this.safeBottom)
        .barOverlap(true)
        .barPosition(BarPosition.End)
        .vertical(false)
        .barBackgroundColor(this.hdsSurface)
        .barFloatingStyle({
          barSideMargin: 16,
          barBottomMargin: 8 + this.safeBottom,
          systemMaterialEffect: {
            materialType: hdsMaterial.MaterialType.IMMERSIVE,
            materialLevel: hdsMaterial.MaterialLevel.ADAPTIVE,
          },
        })
        .onChange((index: number) => {
          if (index !== this.hdsIndex) {
            AppStorage.setOrCreate('hdsIndex', index);
            notifyHdsTabSelected(index);
          }
        })
        .onTabBarClick((index: number) => {
          if (index === this.hdsIndex) {
            notifyHdsTabReselect(index);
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
