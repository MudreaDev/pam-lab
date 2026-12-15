import 'package:flutter/material.dart';

import 'design.dart';

const _sectionInk = Color(0xFF33302E);
const _productHeight = 1741.0;

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: DesignCanvas(
                height: _productHeight,
                children: [
                  ..._top(context),
                  ..._sheetHeader(),
                  ..._selectors(),
                  ..._accordions(),
                  ..._ratings(),
                  ..._reviews(),
                  _similarRow(),
                ],
              ),
            ),
          ),
          DesignCanvas(height: 82, children: _cartBar(context)),
        ],
      ),
    );
  }

  // ------------------------------------------------------------ image area
  List<Widget> _top(BuildContext context) => [
        box(0, 0, 375, 451, color: const Color(0xFFFFFCFA)),
        svg('p_circle', 81, 93, 234, 234),
        at(20, 12, Image.asset('assets/images/p_main.png', fit: BoxFit.cover),
            w: 355, h: 532),
        svg('back_g', 30, 60, 36, 36),
        svg('back_g1', 44, 70, 7.97, 13.94),
        tap(24, 54, 48, 48, () => Navigator.of(context).maybePop()),
        svg('heart', 308, 59, 38, 38),
        box(0, 406, 375, 1536,
            color: Colors.white,
            r: 20,
            shadow: const [
              BoxShadow(color: Color(0x40000000), blurRadius: 10, spreadRadius: -2)
            ]),
        svg('dots_prod', 167, 384, 41, 10.5),
      ];

  // ---------------------------------------------------- title, price, stars
  List<Widget> _sheetHeader() => [
        txt('Sportwear Set', 32, 463, ts(18, weight: 700, color: kInk), w: 231),
        txt('\$ 80.00', 254, 463, ts(26, weight: 700, lh: 36.56), w: 129),
        svg('stars_row', 34, 499, 119, 16),
        txt('(83)', 160, 506, ts(12, weight: 300, color: kInk, lh: 16), w: 30),
        svg('line13', 31, 535, 313, 1),
        svg('line13', 31, 648, 313, 1),
      ];

  // -------------------------------------------------------- color and size
  List<Widget> _selectors() {
    final label = ts(14, weight: 500, color: kNeutral4, lh: 20);
    Widget size(String s, double x, bool selected) => Positioned(
          left: x,
          top: 582,
          width: 33,
          height: 33,
          child: DecoratedBox(
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? const Color(0xFF515151) : const Color(0xFFFAFAFA)),
            child: Center(
              child: Text(s,
                  style: ts(12,
                      weight: 500,
                      color: selected ? Colors.white : const Color(0xFFC5C5C5),
                      ls: -0.12)),
            ),
          ),
        );
    return [
      txt('Color', 32, 551, label, w: 60),
      txt('Size', 229, 551, label, w: 60),
      svg('color_small', 30, 579, 111, 50),
      size('S', 229, false),
      size('M', 270, false),
      size('L', 311, true),
    ];
  }

  // ------------------------------------------------------ description etc.
  Widget _accordionHeader(String title, double x, double y) => Positioned(
        left: 0,
        top: 0,
        right: 0,
        bottom: 0,
        child: Stack(children: [
          svg('expand', x + 289, y + 9, 24, 24),
          svg('line13', x, y + 40, 313, 1),
          txtC(title, x, y + 20.5, 22.5, ts(16, weight: 700, color: _sectionInk)),
        ]),
      );

  List<Widget> _accordions() => [
        _accordionHeader('Description', 32, 656),
        txt(
            'Sportswear is no longer under culture, it is no longer indie or cobbled together as it once was. Sport is fashion today. The top is oversized in fit and style, may need to size down.',
            34,
            722,
            ts(12, weight: 300, color: kInk, lh: 20),
            w: 305),
        txt('Read more', 246, 782,
            ts(12, weight: 300, color: kGreen, lh: 20, decoration: TextDecoration.underline),
            w: 80),
        _accordionHeader('Reviews', 32, 830),
        _accordionHeader('Similar Product', 31, 1406),
      ];

  // --------------------------------------------------------------- ratings
  List<Widget> _ratings() {
    const ox = 31.0;
    final out = <Widget>[
      txt('4.9', ox, 899, ts(40, weight: 700, color: const Color(0xFF231F20), lh: 45, ls: 0.4824), w: 70),
      txt('OUT OF 5', ox + 62, 915,
          ts(11, color: kMuted, lh: 13, ls: 0.07, family: 'Poppins'), w: 60),
      txt('83 ratings', ox + 256, 928,
          ts(10, weight: 300, color: kMuted, lh: 12, ls: 0.0636),
          w: 57, align: TextAlign.center),
    ];
    // top-right stars
    for (var i = 0; i < 5; i++) {
      out.add(svg('star_a', ox + 207 + i * 21.32, 902, 18.96, 18.55, tint: kGreen));
    }

    const rows = [
      // number, star asset, fill width, percentage, pct-x, pct-w, pct-top
      ('5', 'star_b', 198.0, '80%', 286.0, 25.5, 4.0),
      ('4', 'star_c', 46.0, '12%', 287.0, 24.5, 33.0),
      ('3', 'star_c', 21.0, '5%', 292.0, 18.6, 60.0),
      ('2', 'star_d', 14.0, '3%', 292.0, 18.6, 89.0),
      ('1', 'star_e', 0.0, '0%', 293.0, 18.0, 118.0),
    ];
    const oy = 959.0;
    for (var i = 0; i < rows.length; i++) {
      final r = rows[i];
      final dy = i * 29.0;
      out.addAll([
        txt(r.$1, ox, oy + 2 + dy, ts(12, weight: 300, color: kMuted, lh: 16),
            w: 8, align: TextAlign.center),
        svg(r.$2, ox + 13.09, oy + 2.74 + dy, 13.06, 12.66, tint: kGreen),
        box(ox + 37.28, oy + 8 + dy, 234.48, 4, color: const Color(0xFFEFF0F1), r: 2),
        if (r.$3 > 0) box(ox + 37, oy + 8 + dy, r.$3, 4, color: kGreen, r: 2),
        txt(r.$4, ox + r.$5, oy + r.$7, ts(12, weight: 300, lh: 16),
            w: r.$6, align: TextAlign.center),
      ]);
    }
    return out;
  }

  // --------------------------------------------------------------- reviews
  List<Widget> _reviews() {
    final meta = ts(11, weight: 300, color: kMuted, lh: 17, ls: -0.055);
    Widget avatar(String asset, double y) => Positioned(
          left: 34,
          top: y,
          width: 36,
          height: 36,
          child: ClipOval(child: Image.asset(asset, fit: BoxFit.cover)),
        );
    final time = ts(11,
        weight: 600,
        color: const Color(0x4033302E),
        lh: 17,
        ls: -0.055,
        family: 'Nunito');
    final body = ts(11, weight: 300, lh: 17, ls: -0.055);

    return [
      txt('47 Reviews', 33, 1114, meta, w: 90),
      txt('WRITE A REVIEW', 238, 1114, meta, w: 90),
      svg('pen', 331, 1118, 12.3, 12.3, tint: const Color(0xFFC8C7CC)),
      // Jennifer
      avatar('assets/images/p_av1.png', 1171),
      txtC('Jennifer Rose', 82, 1181, 18.3, ts(13, weight: 700, color: _sectionInk), w: 120),
      svg('stars_row_small', 82, 1198, 70, 9),
      txtC('5m ago', 306, 1188.5, 17, time, w: 41),
      txt('I love it.  Awesome customer service!! Helped me out with adding an additional item to my order. Thanks again!',
          34, 1227, body, w: 313),
      // Kelly
      avatar('assets/images/p_av2.png', 1296),
      txtC('Kelly Rihana', 82, 1306, 18.3, ts(13, weight: 700, color: _sectionInk), w: 120),
      svg('stars_row_small', 82, 1323, 70, 9),
      txtC('9m ago', 306, 1313.5, 17, time, w: 41),
      txt("I'm very happy with order, It was delivered on and good quality. Recommended!",
          34, 1352, body, w: 313),
    ];
  }

  // --------------------------------------------------------------- similar
  Widget _similarRow() {
    Widget texts(double bx, String name, String price, double nameW) =>
        Stack(clipBehavior: Clip.none, children: [
          txt(name, bx, 186, ts(12, weight: 500, color: kInk, ls: -0.12, lh: 15), w: nameW),
          txt(price, bx, 208, ts(16, weight: 700, color: kInk, lh: 22.5), w: 90),
        ]);

    const b1 = 31.0, b2 = 197.0, b3 = 363.0;
    final r10 = BorderRadius.circular(10);
    return hScroll(1477, 227, 520, [
      photo(
        asset: 'assets/images/p_sim1.png',
        mask: const Rect.fromLTWH(b1, 0, 126, 172),
        elem: const Rect.fromLTWH(b1, -3, 126, 192),
        radius: r10,
      ),
      texts(b1, 'Rise Crop Hoodie', '\$ 43.00', 113),
      photo(
        asset: 'assets/images/p_sim2.png',
        mask: const Rect.fromLTWH(b2, 0, 126, 172),
        elem: const Rect.fromLTWH(b2 - 79, -6, 283, 205.52),
        fit: BoxFit.contain,
        radius: r10,
      ),
      texts(b2, 'Gym Crop Top', '\$ 39.99', 125),
      photo(
        asset: 'assets/images/p_sim3.png',
        mask: const Rect.fromLTWH(b3, 0, 126, 172),
        elem: const Rect.fromLTWH(b3, -6, 126, 192),
        radius: r10,
      ),
      texts(b3, 'Sport Sweatshirt', '\$ 47.99', 113),
    ]);
  }

  // ---------------------------------------------------------- add to cart
  List<Widget> _cartBar(BuildContext context) => [
        box(0, 0, 375, 120, color: const Color(0xFF343434), r: 24),
        svg('bag', 117, 24, 24, 24),
        txt('Add To Cart', 154, 28,
            ts(18, weight: 700, color: Colors.white, lh: 25.3),
            w: 108, align: TextAlign.center),
        box(144, 65, 87, 3, color: Colors.white, r: 4),
        tap(0, 0, 375, 77, () {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Added to cart')));
        }),
      ];
}
