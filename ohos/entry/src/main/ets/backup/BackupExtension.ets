import { BackupExtensionAbility, BundleVersion } from '@kit.CoreFileKit';
import { hilog } from '@kit.PerformanceAnalysisKit';

const TAG = 'MasiroBackupExtension';

/// 华为云备份/本地备份恢复入口。
/// 文件范围由 resources/base/profile/backup_config.json 控制。
export default class BackupExtension extends BackupExtensionAbility {
  async onBackup(): Promise<void> {
    hilog.info(0x0000, TAG, 'onBackup begin');
    // 备份框架会在回调后读取沙箱；数据层在写入后已刷盘。
    hilog.info(0x0000, TAG, 'onBackup end');
  }

  async onRestore(bundleVersion: BundleVersion): Promise<void> {
    hilog.info(0x0000, TAG, 'onRestore begin');
    // 恢复的偏好、数据库和文件已经由系统写回；应用启动时会重新初始化。
    hilog.info(0x0000, TAG, 'onRestore end');
  }
}
