import { MethodChannel } from '@ohos/flutter_ohos';

/** 原生 HDS 底部页签与 Flutter 路由的通信桥。 */
export class HdsNavBridge {
  private static channel: MethodChannel | null = null;

  static attach(channel: MethodChannel): void {
    this.channel = channel;
  }

  static notifyTabSelected(index: number): void {
    this.channel?.invokeMethod('onTabSelected', index);
  }

  static notifyTabReselect(index: number): void {
    this.channel?.invokeMethod('onTabReselect', index);
  }
}
