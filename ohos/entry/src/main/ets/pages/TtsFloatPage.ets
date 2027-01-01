import { TtsFloatViewManager } from '../entryability/TtsFloatViewManager';

@Entry
@Component
struct TtsFloatPage {
  build() {
    Row({ space: 4 }) {
      Image($r('app.media.tts_pause_white'))
        .width(36)
        .height(40)
        .padding(8)
        .objectFit(ImageFit.Contain)
        .borderRadius(16)
        .onClick(() => TtsFloatViewManager.sendCommand('toggle'))
      Image($r('app.media.tts_speed_down_white'))
        .width(36)
        .height(40)
        .padding(8)
        .objectFit(ImageFit.Contain)
        .borderRadius(16)
        .onClick(() => TtsFloatViewManager.sendCommand('speedDown'))
      Image($r('app.media.tts_speed_up_white'))
        .width(36)
        .height(40)
        .padding(8)
        .objectFit(ImageFit.Contain)
        .borderRadius(16)
        .onClick(() => TtsFloatViewManager.sendCommand('speedUp'))
      Image($r('app.media.tts_stop_white'))
        .width(36)
        .height(40)
        .padding(8)
        .objectFit(ImageFit.Contain)
        .borderRadius(16)
        .onClick(() => TtsFloatViewManager.sendCommand('stop'))
    }
    .width('100%')
    .height('100%')
    .padding({ left: 9, right: 9 })
    .backgroundColor('#CC1E1E1E')
    .borderRadius(26)
    .alignItems(VerticalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }
}
