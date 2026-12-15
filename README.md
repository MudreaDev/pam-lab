# GemStore – HTTP, JSON și Clean Architecture (Varianta 1)

Aplicație Flutter cu **Cubit**, **HTTP REST**, **serializare/deserializare JSON**
și separarea responsabilităților în **Presentation, Domain și Data**.
Datele sunt încărcate prin GET din:

- https://test-api-jlbn.onrender.com/lab2026/v1/feed
- https://test-api-jlbn.onrender.com/lab2026/v1/feed/details

Fișierul `assets/data/gemstore_v1.json` rămâne pentru testele deterministe;
aplicația pornește cu `HttpStoreDataSource`, fără fallback la date locale.

## Rulare

```bash
flutter pub get
flutter run
flutter test
```

## Arhitectură

```
lib/
├── main.dart                      # creează repository-ul și pornește aplicația
├── app.dart                       # RepositoryProvider + MultiBlocProvider + MaterialApp
├── core/
│   ├── theme/app_theme.dart       # culori, stiluri de text, tema
│   └── utils/formatters.dart      # formatare preț, culoare din hex
├── data/
│   ├── datasources/               # HTTP GET v1, timeout, coduri de status, JSON
│   ├── models/                    # mapare JSON ↔ entități (fromJson / toJson)
│   └── repositories/              # implementarea StoreRepository, cache și erori
├── domain/
│   ├── entities/                  # Product, HomeData, ProductDetails, Review ...
│   └── repositories/              # contractul StoreRepository și StoreException
├── logic/                         # partea de state management a Presentation
│   ├── home/                      # HomeCubit: Loading / Success / Empty / Error
│   ├── catalog/                   # CatalogCubit: căutare, filtrare, sortare
│   ├── favorites/                 # FavoritesCubit: adăugare/eliminare favorite
│   ├── product_details/           # ProductDetailsCubit: culoare, mărime, descriere
│   └── navigation/                # TabCubit: tab-ul activ
└── presentation/
    ├── screens/                   # Home, Catalog, Favorites, ProductDetails, Root
    └── widgets/                   # componente UI reutilizabile
```

## Funcționalități

| Cerință | Unde |
|---|---|
| Încărcare asincronă HTTP/JSON | `HttpStoreDataSource.load()`: două cereri GET în paralel, `jsonDecode`, timeout de 60 secunde, validare status și structură |
| Stările Loading / Success / Empty / Error | `HomeState` (clase `sealed`), `CatalogStatus`, `DetailsStatus` + `LoadingView`, `EmptyView`, `ErrorView` |
| Listă de elemente | Ecranul **Catalog** (grilă cu toate produsele) + listele orizontale de pe Home |
| Căutare | câmpul de căutare din Catalog (cu debounce de 300 ms) |
| Filtrare | meniul **Catalog → Filter**: după secțiune și interval de preț |
| Sortare | butonul **Sort**: după preț (crescător/descrescător) și nume (A–Z / Z–A) |
| Favorite | inimioara din Catalog sau pagina de detalii și meniul **Favorites**; valoarea inițială vine din `actions.isFavorite` |
| Pagina de detalii | `ProductDetailsScreen`: galerie, culori, mărimi (S/M indisponibile conform JSON), descriere, rating, recenzii, produse similare, Add To Cart |

### Demonstrarea stărilor

Din meniul lateral (iconița ☰ de pe Home):

- **Reload data**: Loading → Success
- **Simulate empty data**: starea Empty
- **Simulate load error**: starea Error, cu butonul *Try again*

Starea Empty apare și când căutarea sau filtrele nu găsesc niciun produs, sau
când lista de favorite e goală.

## Teste

- `test/http_store_data_source_test.dart`: endpointurile v1, erori HTTP/rețea/JSON, timeout, retry și conversie JSON în ambele sensuri
- `test/repository_test.dart`: parsarea JSON-ului și repository-ul
- `test/cubits_test.dart`: toate Cubit-urile și stările lor (`bloc_test`)
- `test/widget_test.dart`, `test/filter_sheet_test.dart`: teste de UI

## Design V1 și versiuni Git

- `lab3-actual`: versiunea Lab 3 de dinaintea refacerii UI-ului (`20ca99d`).
- `lab3-figma-v1`: UI refăcut după ecranele V1, cu logica Cubit existentă.
- Referință: https://www.figma.com/design/E3jbOQxGdP5aBeryFtoums/Laboratoare-2026--Copy-?node-id=0-1

Produsele, prețurile, textele, culorile, mărimile, ratingurile, recenziile și
stările inițiale vin din API. Imaginile de prezentare sunt cele originale
exportate din Figma și incluse local în assets/images. DesignImage asociază
imaginile produselor și avatarurile cu ID-urile din JSON; pentru produse noi,
fără asociere, este folosit imageUrl din JSON. Bannerele V1 folosesc imaginile
locale și textele încărcate din JSON.

Home nu mai are bara Material de navigare și nici inimioare suprapuse pe produse.
Catalogul și Favoritele se deschid din meniul lateral; Show all deschide Catalogul.
În Catalog rămân căutarea, filtrarea, sortarea și butoanele de favorite.

Diferențe intenționate de conținut: JSON-ul are trei produse Feature (Figma are
patru), două intrări în galeria produsului și valorile proprii pentru recenzii.
Nu sunt adăugate produse sau statistici inventate pentru a umple designul.
Fontul principal rămâne Outfit din proiect; Product Sans din Figma nu este inclus.
Roboto este inclus cu licența OFL pentru etichetele promoționale.

Verificare vizuală: flutter test test/figma_visual_test.dart generează capturi
cu fonturile și imaginile reale în build/design-review/home.png și product.png.
Capturile nu simulează pictogramele barei de stare a telefonului.

## Fluxul datelor pentru prezentarea laboratorului

1. Ecranul urmărește starea unui Cubit din Presentation (`lib/logic`).
2. Cubit-ul emite Loading și apelează contractul `StoreRepository` din Domain.
3. Implementarea din Data cere datele de la `HttpStoreDataSource`.
4. Sursa execută GET pentru `/feed` și `/feed/details`, verifică statusurile și
   decodează JSON-ul. Cele două răspunsuri sunt reunite în structura internă.
5. Mapper-ele din `store_json.dart` transformă JSON-ul în entități Domain.
   Metodele `toJson` permit conversia inversă, verificată prin teste.
6. Repository-ul păstrează rezultatul în cache; Cubit-ul emite Success/Empty,
   iar ecranul se reconstruiește. La eroare emite Error, cu posibilitate de retry.

Domain nu importă Data, HTTP sau Flutter. Ecranele și Cubit-urile depind de
contractul Domain; implementarea este injectată la pornire în `main.dart`.
Refresh invalidează cache-ul, iar o cerere eșuată poate fi reîncercată.

Endpointul de detalii furnizează produsul `p003`, fără un parametru de ID în
contractul furnizat. Pentru celelalte produse se păstrează comportamentul
existent: detalii minimale din feed, fără recenzii sau opțiuni inventate.
Favoritele și selecțiile rămân locale; nu sunt introduse operații POST/PUT/DELETE
pentru care laboratorul nu furnizează endpointuri.
