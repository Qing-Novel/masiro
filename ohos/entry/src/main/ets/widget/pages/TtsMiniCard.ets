import { ReadingWidgetItem } from '../ReadingWidgetData';

const storage = new LocalStorage();

@Entry(storage)
@Component
struct TtsMiniCard {
  @LocalStorageProp('playing') private playing: boolean = false;
  @LocalStorageProp('active') private active: boolean = false;
  @LocalStorageProp('style') private cardStyle: string = 'mini';
  @LocalStorageProp('items') private items: ReadingWidgetItem[] = [];

  private open(uri: string): void {
    postCardAction(this, {
      action: 'router',
      abilityName: 'EntryAbility',
      params: { masiroRoute: uri }
    });
  }

  private action(command: string): void {
    postCardAction(this, {
      action: 'call',
      abilityName: 'EntryAbility',
      params: {
        method: 'ttsControl',
        command: command
      }
    });
  }

  build() {
    Stack({ alignContent: Alignment.BottomEnd }) {
      Image(
        this.items.length > 0 && this.items[0].image.length > 0
          ? this.items[0].image
          : $r('app.media.widget_placeholder')
      )
        .width('100%')
        .height('100%')
        .objectFit(ImageFit.Cover)
        .onClick(() => this.open('masiro://tts/resume'))
      if (this.cardStyle === 'mini') {
        Column()
          .width('100%')
          .height('100%')
          .backgroundColor('#66000000')
      } else if (this.cardStyle === 'miniGradient') {
        Column()
          .width('100%')
          .height('100%')
          .linearGradient({
            angle: 180,
            colors: [['#00000000', 0.0], ['#00000000', 0.25], ['#CC000000', 1.0]]
          })
      }
      Row({ space: 8 }) {
        Image(this.playing
          ? $r('app.media.tts_pause_white')
          : $r('app.media.tts_play_white'))
          .width(32)
          .height(32)
          .padding(6)
          .objectFit(ImageFit.Contain)
          .borderRadius(16)
          .backgroundColor('#66000000')
          .onClick(() => this.action('toggle'))
        Image($r('app.media.tts_stop_white'))
          .width(32)
          .height(32)
          .padding(6)
          .objectFit(ImageFit.Contain)
          .borderRadius(16)
          .backgroundColor('#66000000')
          .onClick(() => this.action('stop'))
      }
      .padding({ right: 10, bottom: 8 })
    }
    .width('100%')
    .height('100%')
    .borderRadius(16)
    .clip(true)
  }
}
