abstract final class AppRoutes {
  static const home = '/';
  static const search = '/search';
  static const wikiNew = '/wiki/new';
  static const wikiDetail = '/wiki/:id';
  static const wikiEdit = '/wiki/:id/edit';

  static String wikiDetailPath(String id) => '/wiki/$id';
  static String wikiEditPath(String id) => '/wiki/$id/edit';
}
