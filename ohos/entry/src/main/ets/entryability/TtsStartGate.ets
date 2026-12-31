/// 页面/快捷方式启动期间的进程级输入锁。
/// 第一次启动 TTS 后，快捷菜单的重复点击直接忽略，直到 TTS 停止。
export class TtsStartGate {
  private static locked: boolean = false;

  static lock(): void {
    TtsStartGate.locked = true;
  }

  static unlock(): void {
    TtsStartGate.locked = false;
  }

  static isLocked(): boolean {
    return TtsStartGate.locked;
  }
}
