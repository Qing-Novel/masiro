/// 打开着的阅读页登记在这里，托盘等外部入口可以让它从当前位置开始朗读。
class ReaderTtsEntry {
  ReaderTtsEntry._();

  static final List<Future<void> Function()> _starters = [];

  /// 最上层阅读页的开始方法；没有打开阅读页时为 null。
  static Future<void> Function()? get current => _starters.lastOrNull;

  static void attach(Future<void> Function() start) => _starters.add(start);

  static void detach(Future<void> Function() start) => _starters.remove(start);
}
