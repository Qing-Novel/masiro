import { TtsFloatViewManager } from '../entryability/TtsFloatViewManager';

@Entry
@Component
struct TtsFloatPage {
  build() {
    Row({ space: 4 }) {
      Image($r('app.media.tts_pause_white'))
        .width(32)
        .height(32)
        .padding(6)
        .objectFit(ImageFit.Contain)
        .borderRadius(16)
        .onClick(() => TtsFloatViewManager.sendCommand('toggle'))
      Image($r('app.media.tts_speed_down_white'))
        .width(32)
        .height(32)
        .padding(6)
        .objectFit(ImageFit.Contain)
        .borderRadius(16)
        .onClick(() => TtsFloatViewManager.sendCommand('speedDown'))
      Image($r('app.media.tts_speed_up_white'))
        .width(32)
        .height(32)
        .padding(6)
        .objectFit(ImageFit.Contain)
        .borderRadius(16)
        .onClick(() => TtsFloatViewManager.sendCommand('speedUp'))
      Image($r('app.media.tts_stop_white'))
        .width(32)
        .height(32)
        .padding(6)
        .objectFit(ImageFit.Contain)
        .borderRadius(16)
        .onClick(() => TtsFloatViewManager.sendCommand('stop'))
    }
    .width('100%')
    .height('100%')
    .padding({ left: 12, right: 12 })
    .backgroundColor('#CC1E1E1E')
    .borderRadius(60)
    .alignItems(VerticalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }
}
