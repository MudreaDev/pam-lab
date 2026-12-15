import 'package:flutter/material.dart';

import 'design.dart';
import 'product_page.dart';

const double _homeHeight = 1714;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: DesignCanvas(
          height: _homeHeight,
          children: [
            ..._header(),
            ..._categories(),
            ..._hero(),
            _sectionTitle('Feature Products', 418, 289),
            _featureRow(context),
            ..._partyBanner(),
            _sectionTitle('Recommended', 906, 290),
            _recommendedRow(),
            _sectionTitle('Top Collection', 1062, 289),
            ..._slimBanner(),
            ..._summerBanner(),
            ..._smallBanners(),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- header
  List<Widget> _header() => [
        svg('more', 31, 66.5, 20, 19),
        svg('bell', 318, 63, 26, 26),
        txt('GemStore', 142, 63, ts(20, weight: 700), w: 110, h: 26),
      ];

  // ------------------------------------------------------------ categories
  List<Widget> _categories() {
    const ox = 35.0, oy = 125.0;
    Widget label(String s, double l, double w, Color c) => Positioned(
          left: ox + l,
          top: oy + 48,
          width: w,
          height: 12,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(s,
                softWrap: false,
                overflow: TextOverflow.visible,
                style: ts(10, weight: 300, color: c, ls: 0.0636, lh: 12)),
          ),
        );
    const grey = Color(0xFF9D9D9D);
    return [
      svg('cat_women', ox + 3, oy + 3, 36, 36),
      svg('cat_men', ox + 91, oy + 3, 38, 36),
      svg('cat_acc', ox + 181, oy + 3, 36, 36),
      svg('cat_beauty_bg', ox + 269, oy + 3, 36, 36),
      svg('cat_beauty_icon', ox + 275, oy + 9, 24, 24),
      svg('cat_ring', ox, oy, 42, 42),
      label('Women', 3, 40, const Color(0xFF3A2C27)),
      label('Men', 98, 23, grey),
      label('Accessories', 168, 61, grey),
      label('Beauty', 269, 37, grey),
    ];
  }

  // ------------------------------------------------------------------ hero
  List<Widget> _hero() => [
        photo(
          asset: 'assets/images/hero.png',
          mask: const Rect.fromLTWH(32, 215, 312, 168),
          elem: const Rect.fromLTWH(23, 204, 321, 209),
          radius: BorderRadius.circular(15),
        ),
        txt('Autumn\nCollection\n2021', 220, 234.1,
            ts(22, weight: 700, color: Colors.white, lh: 30.93),
            w: 130, h: 93),
        svg('dots_home', 167, 364, 41, 10.5),
      ];

  Widget _sectionTitle(String title, double y, double showAllX) => Positioned(
        left: 0,
        top: 0,
        right: 0,
        bottom: 0,
        child: Stack(children: [
          txt(title, 32, y, ts(20, weight: 700), w: 240),
          txt('Show all', showAllX, y + 3,
              ts(13, weight: 500, color: const Color(0xFF9B9B9B), ls: -0.13, lh: 20),
              w: 60),
        ]),
      );

  // ------------------------------------------------------- feature products
  Widget _featureRow(BuildContext context) {
    void open() => Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const ProductPage()));

    Widget texts(double bx, String name, String price, {double dx = 0, double nameW = 113}) =>
        Stack(clipBehavior: Clip.none, children: [
          txt(name, bx + dx, 186, ts(12, weight: 500, color: kInk, ls: -0.12, lh: 15),
              w: nameW),
          txt(price, bx + dx, 208, ts(16, weight: 700, color: kInk, lh: 22.5), w: 90),
          tap(bx, 0, 126, 227, open),
        ]);

    const b1 = 35.0, b2 = 201.0, b3 = 347.0, b4 = 493.0;
    return hScroll(464, 227, 654, [
      // 1 – Turtleneck Sweater
      photo(
        asset: 'assets/images/f_feat1.png',
        mask: const Rect.fromLTWH(b1, 0, 126, 172),
        elem: const Rect.fromLTWH(b1 - 38, -14, 275, 200),
        fit: BoxFit.contain,
        radius: BorderRadius.circular(10),
      ),
      texts(b1, 'Turtleneck Sweater', '\$ 39.99', nameW: 125),
      // 2 – Long Sleeve Dress
      photo(
        asset: 'assets/images/f_feat2.png',
        mask: const Rect.fromLTWH(b2, 0, 126, 172),
        elem: const Rect.fromLTWH(b2, 0, 126, 192),
        inner: const Rect.fromLTWH(-115.8, -3, 288.1, 192),
        radius: BorderRadius.circular(10),
      ),
      texts(b2, 'Long Sleeve Dress', '\$ 45.00'),
      // 3 – Sportwear Set
      box(b3, 0, 126, 172, color: const Color(0xFFF4F4F4), r: 10),
      photo(
        asset: 'assets/images/f_feat3.png',
        mask: const Rect.fromLTWH(b3, 0, 126, 172),
        elem: const Rect.fromLTWH(b3 + 16.19, 0, 109.52, 172),
        radius: BorderRadius.circular(10),
      ),
      texts(b3, 'Sportwear Set', '\$ 80.00'),
      // 4 – Elegant Dress
      box(b4 + 3, 0, 126, 172, color: const Color(0xFFF2F2F2), r: 10),
      photo(
        asset: 'assets/images/f_feat4.png',
        mask: const Rect.fromLTWH(b4, 3, 122, 169),
        elem: const Rect.fromLTWH(b4, 3, 122, 169),
        inner: const Rect.fromLTWH(0, 0, 132, 198),
      ),
      texts(b4, 'Elegant Dress', '\$ 75.00', dx: 3),
    ]);
  }

  // ----------------------------------------------------------- party banner
  List<Widget> _partyBanner() => [
        box(-24, 711, 424, 157, color: kBannerBg, r: 10),
        svg('ell_party', 227, 716, 132, 132),
        svg('ell_party_in', 242, 731, 102, 102),
        photo(
          asset: 'assets/images/banner_party.png',
          mask: const Rect.fromLTWH(233, 710, 119, 158),
          elem: const Rect.fromLTWH(233, 710, 119, 158),
          inner: const Rect.fromLTWH(-66, -8.9, 251, 166.9),
        ),
        box(55, 746, 0.788, 12, color: kNeutral4),
        txt('NEW COLLECTION', 63.85, 747,
            ts(12, weight: 300, color: kNeutral4, lh: 16), w: 130),
        txt('HANG OUT \n& PARTY', 55, 781, ts(20, weight: 300, color: kNeutral3), w: 170),
      ];

  // ------------------------------------------------------------ recommended
  Widget _recommendedRow() {
    Widget card(double bx, String name, String price, List<Widget> pics) =>
        Stack(clipBehavior: Clip.none, children: [
          box(bx + 10, 0, 203, 66,
              color: Colors.white,
              r: 8,
              border: Border.all(color: const Color(0xFFF9F9F9)),
              shadow: const [
                BoxShadow(
                    color: Color(0x26000000),
                    offset: Offset(0, 6),
                    blurRadius: 14,
                    spreadRadius: -12)
              ]),
          ...pics,
          txt(name, bx + 75, 12.5, ts(12, weight: 500, color: kInk, ls: -0.12, lh: 15),
              w: 134),
          txt(price, bx + 75, 34.5, ts(16, weight: 700, color: kInk, lh: 22.5), w: 90),
        ]);

    Widget pic(String asset, double bx, Rect elemRel, Rect maskRel) => photo(
          asset: asset,
          mask: maskRel.shift(Offset(bx, 0)),
          elem: elemRel.shift(Offset(bx, 0)),
          radius: BorderRadius.circular(8),
        );

    const m = Rect.fromLTWH(0, 0, 66, 66);
    return hScroll(962, 66, 505, [
      card(32, 'White fashion hoodie', '\$ 29.00', [
        pic('assets/images/f_prod1.png', 32, const Rect.fromLTWH(-9, -59, 87, 129), m),
      ]),
      card(275, 'Cotton T-shirt', '\$ 30.00', [
        pic('assets/images/f_prod1.png', 275, const Rect.fromLTWH(-9, -59, 87, 129), m),
        pic('assets/images/f_prod2.png', 275, const Rect.fromLTWH(-4, -30, 74, 110), m),
      ]),
    ], bleed: 14);
  }

  // ---------------------------------------------------------------- banners
  List<Widget> _slimBanner() => [
        box(32, 1121, 312, 141, color: kBannerBg, r: 10),
        svg('ell_slim', 226, 1146, 86, 86),
        box(55, 1143, 0.788, 12, color: kNeutral4),
        txt('Sale up to 40%', 63.85, 1144,
            ts(12, weight: 300, color: kNeutral4, lh: 16), w: 130),
        txt('FOR SLIM\n& BEAUTY', 55, 1178, ts(20, weight: 300, color: kNeutral4), w: 170),
        photo(
          asset: 'assets/images/banner_slim.png',
          mask: const Rect.fromLTWH(220, 1121, 124, 141.03),
          elem: const Rect.fromLTWH(213, 1061.2, 128.62, 229.04),
          radius: const BorderRadius.horizontal(right: Radius.circular(10)),
        ),
      ];

  List<Widget> _summerBanner() => [
        box(32, 1277, 312, 209.95, color: kBannerBg, r: 10),
        svg('ell_summer', 197, 1318, 114, 114),
        box(55, 1311, 0.788, 12, color: kNeutral4),
        txt('Summer Collection 2021', 64, 1312,
            ts(12, weight: 300, color: kNeutral4, lh: 16), w: 170),
        txt('Most sexy\n& fabulous\ndesign ', 56, 1351,
            ts(20, weight: 500, color: kNeutral3, lh: 29.66), w: 187),
        at(192, 1258,
            Image.asset('assets/images/banner_summer.png', fit: BoxFit.cover),
            w: 152, h: 229),
      ];

  List<Widget> _smallBanners() {
    const roboto = 'Roboto';
    const tag = Color(0xFF737680);
    return [
      // The Office Life
      box(32, 1503, 148, 194, color: kBannerBg, r: 10),
      photo(
        asset: 'assets/images/banner_office.png',
        mask: const Rect.fromLTWH(32, 1503, 110, 194),
        elem: const Rect.fromLTWH(32 - 95, 1503 - 56, 182, 354),
        inner: const Rect.fromLTWH(-37.03, -0.28, 286.9, 354.6),
        radius: BorderRadius.circular(10),
      ),
      txt('T-Shirts', 32 + 83, 1503 + 42,
          ts(13, weight: 400, color: tag, ls: 0.26, family: roboto), w: 70),
      txt('The \nOffice\nLife', 32 + 83, 1503 + 74,
          ts(17, weight: 300, color: kInk), w: 70),
      // Elegant Design
      box(185 + 5, 1503, 151, 194, color: kBannerBg, r: 10),
      photo(
        asset: 'assets/images/banner_dress.png',
        mask: const Rect.fromLTWH(185 + 78, 1503, 78, 194),
        elem: const Rect.fromLTWH(185 + 85, 1503 - 24, 85, 232),
        inner: const Rect.fromLTWH(-28.93, 3.04, 151.9, 229),
        radius: BorderRadius.circular(10),
      ),
      txt('Dresses', 185 + 12, 1503 + 40,
          ts(13, weight: 400, color: tag, ls: 0.26, family: roboto), w: 70),
      txt('Elegant\nDesign', 185 + 12, 1503 + 76,
          ts(18, weight: 300, color: kInk), w: 80),
    ];
  }
}
