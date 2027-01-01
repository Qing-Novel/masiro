import { floatView } from '@kit.ArkUI';
import { common } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';

/** HarmonyOS 标准悬浮窗（闪控窗）控制器，页面内控件通过静态回调发 TTS 命令。 */
export class TtsFloatViewManager {
  static controller: floatView.FloatViewController | undefined = undefined;
  static commandHandler: ((command: string) => void) | null = null;

  static async start(context: common.UIAbilityContext): Promise<void> {
    if (!floatView.isFloatViewEnabled() || TtsFloatViewManager.controller !== undefined) {
      return;
    }
    try {
      const controller = await floatView.create({
        context: context,
        templateType: floatView.FloatViewTemplateType.HORIZONTAL_BAR,
      });
      try {
        await controller.setWindowSize({ width: vp2px(204), height: vp2px(52) });
      } catch (_) {}
      await controller.setUIContext('pages/TtsFloatPage');
      await controller.setFloatViewVisibilityInApp(false);
      await controller.start();
      TtsFloatViewManager.controller = controller;
    } catch (error) {
      console.error(`start TTS float view failed: ${JSON.stringify(error)}`);
    }
  }

  static async stop(): Promise<void> {
    const controller = TtsFloatViewManager.controller;
    if (controller === undefined) {
      return;
    }
    TtsFloatViewManager.controller = undefined;
    try {
      await controller.stop();
    } catch (error) {
      console.error(`stop TTS float view failed: ${JSON.stringify(error)}`);
    }
  }

  static sendCommand(command: string): void {
    TtsFloatViewManager.commandHandler?.(command);
  }
}
