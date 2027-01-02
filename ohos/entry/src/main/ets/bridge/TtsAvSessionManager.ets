import { avSession as avSessionManager } from '@kit.AVSessionKit';
import { common, wantAgent } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { fileIo as fs } from '@kit.CoreFileKit';
import { image } from '@kit.ImageKit';

const TAG = 'MasiroTtsAvSession';

interface TtsSnapshotItem {
  id?: string;
  type?: string;
  title?: string;
  coverPath?: string;
  progress?: string;
}

/// 把 Masiro 的 TTS 状态同步到系统媒体会话，并为播控中心最近播放提供小说级歌单信息。
export class TtsAvSessionManager {
  private context: common.UIAbilityContext;
  private readonly onCommand: (command: string) => void;
  private session?: avSessionManager.AVSession;
  private active = false;

  constructor(context: common.UIAbilityContext, onCommand: (command: string) => void) {
    this.context = context;
    this.onCommand = onCommand;
  }

  private coverExists(path: string): boolean {
    if (path.length === 0) return false;
    let local = path;
    if (local.startsWith('file://')) local = local.substring('file://'.length);
    try {
      fs.accessSync(local);
      return true;
    } catch (_) {
      return false;
    }
  }

  private async loadCoverPixelMap(
    path: string,
  ): Promise<image.PixelMap | undefined> {
    if (path.length === 0 || /^https?:\/\//.test(path)) return undefined;
    let local = path;
    if (local.startsWith('file://')) local = local.substring('file://'.length);
    try {
      const file = fs.openSync(local, fs.OpenMode.READ_ONLY);
      try {
        const source = image.createImageSource(file.fd);
        try {
          const pixel = await source.createPixelMap();
          hilog.info(0x0000, TAG, `cover pixelMap created path=${local}`);
          return pixel;
        } finally {
          source.release();
        }
      } finally {
        fs.closeSync(file);
      }
    } catch (error) {
      hilog.error(0x0000, TAG, `cover pixelMap failed path=${local}: ${error}`);
      return undefined;
    }
  }

  async update(raw: string): Promise<void> {
    let data: Record<string, Object>;
    try {
      data = JSON.parse(raw) as Record<string, Object>;
    } catch (_) {
      return;
    }
    const active = data['active'] === true;
    const novelTitle = `${data['title'] ?? ''}`.trim();
    const chapterTitle = `${data['subtitle'] ?? ''}`.trim();
    const items = Array.isArray(data['items'])
      ? data['items'] as TtsSnapshotItem[]
      : [];
    const item: TtsSnapshotItem = items.length > 0
      ? items[0]
      : { id: '', type: '', title: '', coverPath: '', progress: '' };
    const novelId = `${item.id ?? data['id'] ?? ''}`.trim();
    const chapterId = `${item.type ?? data['type'] ?? ''}`.trim();
    const rawCoverPath = `${item.coverPath ?? data['coverPath'] ?? ''}`.trim();
    const cachedCover = novelId.length > 0
      ? `${this.context.filesDir}/tts_widget_covers/tts-${novelId}.png`
      : '';
    // 不要因为 accessSync 失败丢弃 Flutter 传来的可用路径（file:// 等）；
    // 封面回归会导致所有 TTS 播放路径都没有封面。
    let coverPath = rawCoverPath;
    const rawIsRemote = /^https?:\/\//.test(rawCoverPath);
    if (coverPath.length === 0 ||
      (!rawIsRemote && !this.coverExists(rawCoverPath))) {
      if (this.coverExists(cachedCover)) coverPath = cachedCover;
    }
    hilog.info(
      0x0000,
      TAG,
      `cover raw=${rawCoverPath} cached=${cachedCover} exists=${this.coverExists(coverPath)}`,
    );
    const coverImage = await this.loadCoverPixelMap(coverPath);
    const title = chapterTitle.length > 0 ? chapterTitle : novelTitle;
    if (title.length === 0) {
      if (!active) {
        await this.stop();
      }
      return;
    }
    try {
      if (this.session === undefined) {
        this.session = await avSessionManager.createAVSession(
          this.context,
          'masiro_tts',
          'audio',
        );
        try {
          const launchInfo: wantAgent.WantAgentInfo = {
            wants: [{
              bundleName: 'com.qingnovel.masiro.harmony',
              abilityName: 'EntryAbility',
              uri: 'masiro://tts/card?from=avsession',
              parameters: {
                masiroRoute: 'masiro://tts/card?from=avsession',
              },
            }],
            operationType: wantAgent.OperationType.START_ABILITIES,
            requestCode: 0,
            wantAgentFlags: [wantAgent.WantAgentFlags.UPDATE_PRESENT_FLAG],
          };
          const launchAgent = await wantAgent.getWantAgent(launchInfo);
          await this.session.setLaunchAbility(launchAgent);
          hilog.info(0x0000, TAG, 'launch ability route=masiro://tts/card');
        } catch (error) {
          hilog.error(0x0000, TAG, `launch ability failed: ${error}`);
        }
        this.session.on('play', () => {
          hilog.info(0x0000, TAG, 'AVSession play callback');
          this.onCommand('resume');
        });
        this.session.on('pause', () => {
          hilog.info(0x0000, TAG, 'AVSession pause callback');
          this.onCommand('pause');
        });
        this.session.on('stop', () => {
          hilog.info(0x0000, TAG, 'AVSession stop callback');
          this.onCommand('stop');
        });
        this.session.on('skipToQueueItem', (itemId: number) => {
          hilog.info(0x0000, TAG, `AVSession queue item=${itemId}`);
          if (itemId > 0) {
            this.onCommand(`playNovel:${itemId}`);
          }
        });
      }
      const metadata: avSessionManager.AVMetadata = {
        assetId: chapterId.length > 0 ? chapterId : novelId,
        title: title,
        artist: novelTitle,
        mediaImage: coverImage !== undefined ? coverImage : coverPath,
        avQueueName: novelTitle,
        avQueueId: novelId.length > 0 ? novelId : novelTitle,
        avQueueImage: coverImage !== undefined ? coverImage : coverPath,
      };
      await this.session.setAVMetadata(metadata);
      const queueItemDescription: avSessionManager.AVMediaDescription = {
        // PlayAudio 的 entityId 必须稳定映射到小说；章节 ID 会无法恢复。
        assetId: novelId.length > 0 ? novelId : chapterId,
        title: title,
        subtitle: novelTitle,
        mediaImage: coverImage !== undefined ? coverImage : coverPath,
        extras: {
          novelId: novelId,
          chapterId: chapterId,
        },
      };
      const queueItem: avSessionManager.AVQueueItem = {
        itemId: Number.parseInt(novelId, 10) > 0
          ? Number.parseInt(novelId, 10)
          : 1,
        description: queueItemDescription,
      };
      await this.session.setBackgroundPlayMode(
        avSessionManager.BackgroundPlayMode.ENABLE_BACKGROUND_PLAY,
      );
      await this.session.setAVQueueTitle(novelTitle);
      await this.session.setAVQueueItems([queueItem]);
      const parsedRate = Number.parseFloat(
        `${item.progress ?? ''}`.replace('×', ''),
      );
      const state: avSessionManager.AVPlaybackState = {
        state: data['playing'] === true
          ? avSessionManager.PlaybackState.PLAYBACK_STATE_PLAY
          : avSessionManager.PlaybackState.PLAYBACK_STATE_PAUSE,
        speed: Number.isFinite(parsedRate) ? parsedRate : 1.0,
      };
      await this.session.setAVPlaybackState(state);
      if (!this.active) {
        await this.session.activate();
      }
      this.active = true;
      if (!active) {
        hilog.info(0x0000, TAG, `update paused novel=${novelId} chapter=${chapterId}`);
        return;
      }
      hilog.info(0x0000, TAG, `update novel=${novelId} chapter=${chapterId}`);
    } catch (error) {
      hilog.error(0x0000, TAG, `update failed: ${error}`);
    }
  }

  private async stop(): Promise<void> {
    this.active = false;
    const session = this.session;
    this.session = undefined;
    if (session === undefined) {
      return;
    }
    try {
      await session.destroy();
    } catch (_) {
    }
  }
}
