import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/data/network/novel_filter_parser.dart';
import 'package:masiro/misc/current_localizations.dart';

void main() {
  // 真实页面的排序项没有 value；取值按接口实际返回的顺序核对过。
  test('排序名称对应站点实际的排序取值', () {
    final l = currentLocalizations();
    final options = parseNovelFilterOptions(
      '<div class="nv-order-box"><div class="sk-box ck">按收藏數排序</div>'
      '<div class="sk-box ck">按字數排序</div>'
      '<div class="sk-box ck">按更新時間排序</div></div>',
    );
    expect(
      {for (final order in options.orders) order.value: order.label},
      {
        '2': l.filterOrderCollections,
        '3': l.filterOrderWords,
        '1': l.filterOrderUpdated,
      },
    );
  });
}
