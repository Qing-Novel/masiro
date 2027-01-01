import { TtsFloatViewManager } from '../entryability/TtsFloatViewManager';

@Entry
@Component
struct TtsFloatPage {
  build() {
    Row({ space: 8 }) {
      Text('听书')
        .fontSize(14)
        .fontColor(Color.White)
      Button('暂停')
        .fontSize(13)
        .height(36)
        .onClick(() => TtsFloatViewManager.sendCommand('toggle'))
      Button('−')
        .fontSize(16)
        .height(36)
        .onClick(() => TtsFloatViewManager.sendCommand('speedDown'))
      Button('+')
        .fontSize(16)
        .height(36)
        .onClick(() => TtsFloatViewManager.sendCommand('speedUp'))
      Button('■')
        .fontSize(16)
        .height(36)
        .onClick(() => TtsFloatViewManager.sendCommand('stop'))
    }
    .padding({ left: 12, right: 12 })
    .height(52)
    .backgroundColor('#CC1E1E1E')
    .borderRadius(26)
    .alignItems(VerticalAlign.Center)
  }
}
