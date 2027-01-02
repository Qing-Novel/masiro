import { MethodChannel } from '@ohos/flutter_ohos';

let hdsChannel: MethodChannel | null = null;

/** 原生 HDS 底部页签与 Flutter 路由的通信桥。 */
export function attachHdsNav(channel: MethodChannel): void {
  hdsChannel = channel;
}

export function notifyHdsTabSelected(index: number): void {
  hdsChannel?.invokeMethod('onTabSelected', index);
}

export function notifyHdsTabReselect(index: number): void {
  hdsChannel?.invokeMethod('onTabReselect', index);
}
