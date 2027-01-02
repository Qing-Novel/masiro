import { insightIntent, InsightIntentExecutor, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';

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
    try {
      const want: Want = {
        bundleName: 'com.qingnovel.masiro.harmony',
        abilityName: 'EntryAbility',
        parameters: {
          method: 'ttsControl',
          command: command,
        },
      };
      await this.context.startAbility(want);
      hilog.info(0x0000, TAG, `start ability mode=${mode} command=${command}`);
      return {
        code: 0,
        result: { message: 'intent accepted' },
      } as insightIntent.ExecuteResult;
    } catch (error) {
      hilog.error(0x0000, TAG, `start ability failed mode=${mode}: ${error}`);
      return {
        code: -1,
        result: { message: 'start ability failed' },
      } as insightIntent.ExecuteResult;
    }
  }
}
