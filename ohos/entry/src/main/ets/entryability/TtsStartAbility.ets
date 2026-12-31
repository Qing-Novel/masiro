import { AbilityConstant, Caller, UIAbility, Want } from '@kit.AbilityKit';
import { window } from '@kit.ArkUI';
import { TtsStartGate } from './TtsStartGate';

/// 快捷菜单「继续播放」的轻量启动入口。
/// 只负责把 headless TTS 拉起并结束；不显示 Toast，不加载可见页面。
export default class TtsStartAbility extends UIAbility {
  private started: boolean = false;
  private command: string = 'resume';
  private blocked: boolean = false;

  onCreate(want: Want, _launchParam: AbilityConstant.LaunchParam): void {
    const params = want.parameters as Record<string, Object> | undefined;
    const command = params?.['command'];
    if (typeof command === 'string' && command.length > 0) {
      this.command = command;
    }
    if (TtsStartGate.isLocked()) {
      this.blocked = true;
      this.context.terminateSelf().catch(() => {});
    }
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    if (this.blocked) return;
    try {
      const mainWindow = windowStage.getMainWindowSync();
      mainWindow.setWindowBackgroundColor('#00000000');
      mainWindow.resize(1, 1).catch(() => {});
      mainWindow.moveWindowTo(0, 0).catch(() => {});
    } catch (_) {
      // 窗口缩小失败不影响 TTS 启动。
    }
    windowStage.loadContent('pages/TtsStartPage');
    this.startTts();
  }

  private finishSoon(): void {
    setTimeout(() => {
      this.context.terminateSelf().catch(() => {});
    }, 300);
  }

  private async startTts(): Promise<void> {
    if (this.started) return;
    this.started = true;
    const backgroundWant: Want = {
      bundleName: this.context.abilityInfo.bundleName,
      moduleName: 'entry',
      abilityName: 'EntryAbility',
      deviceId: '',
      parameters: {
        method: 'ttsControl',
        command: this.command,
        shortcut: true,
      },
    };
    try {
      const caller: Caller = await this.context.startAbilityByCall(backgroundWant);
      try {
        caller.release();
      } catch (_) {
        // 释放失败不影响已发送的命令。
      }
    } catch (_error) {
      // 不回退 startAbility，避免进入主界面或首页。
    }
    this.finishSoon();
  }
}
