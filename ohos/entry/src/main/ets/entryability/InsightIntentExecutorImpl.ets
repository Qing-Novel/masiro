import { insightIntent, InsightIntentExecutor } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';
import EntryAbility from './EntryAbility';

const TAG = 'MasiroPlayAudioIntent';

/// 播控中心“最近播放”点击后，由 PlayAudio 意图后台拉起 TTS。
export default class InsightIntentExecutorImpl extends InsightIntentExecutor {
  async onExecuteInUIAbilityForegroundMode(
    intentName: string,
    intentParam: Record<string, Object>,
    windowStage?: window.WindowStage,
  ): Promise<insightIntent.ExecuteResult> {
    hilog.info(0x0000, TAG, `foreground windowStage=${windowStage !== undefined}`);
    return this.execute(intentName, intentParam, 'foreground');
  }

  async onExecuteInUIAbilityBackgroundMode(
    intentName: string,
    intentParam: Record<string, Object>,
  ): Promise<insightIntent.ExecuteResult> {
    return this.execute(intentName, intentParam, 'background');
  }

  private async execute(
    intentName: string,
    intentParam: Record<string, Object>,
    mode: string,
  ): Promise<insightIntent.ExecuteResult> {
    if (intentName !== 'PlayAudio') {
      hilog.error(0x0000, TAG, `unsupported intent=${intentName} mode=${mode}`);
      return {
        code: -1,
        result: { message: 'unsupported intent' },
      } as insightIntent.ExecuteResult;
    }
    const data = intentParam as Record<string, string>;
    const entityId = `${data['entityId'] ?? ''}`.trim();
    hilog.info(0x0000, TAG, `PlayAudio enter mode=${mode} entityId=${entityId}`);
    const command = entityId.length > 0 ? `playNovel:${entityId}` : 'resume';
    // 系统已经通过 Call 拉起绑定的 EntryAbility；直接交付命令，后台不再调用被禁止的 startAbility。
    EntryAbility.submitTtsCommand(command);
    hilog.info(0x0000, TAG, `submit command mode=${mode} command=${command}`);
    return {
      code: 0,
      result: { message: 'intent accepted' },
    } as insightIntent.ExecuteResult;
  }
}
