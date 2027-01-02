enum ShopKind {
  item(endpoint: 'itemShopIndex'),
  style(endpoint: 'styleShopIndex');

  const ShopKind({required this.endpoint});

  final String endpoint;

  String get url => 'https://masiro.me/admin/$endpoint';

  String get referer => url;
}
