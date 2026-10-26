# GemStore – Laboratorul 3 (Varianta 1)

Aplicație Flutter care folosește **State Management cu Cubit** (`flutter_bloc`) și
**programare asincronă**. Datele vin din fișierul JSON inclus în proiect,
`assets/data/gemstore_v1.json`.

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
│   ├── datasources/               # citire asincronă a JSON-ului (rootBundle + compute)
│   ├── models/                    # Product, HomeData, ProductDetails, Review ...
│   └── repositories/              # StoreRepository – cache, erori, căutare produs
├── logic/                         # Cubit-urile (State Management)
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
| Încărcare asincronă JSON | `AssetStoreDataSource.load()` (`Future.delayed`, `rootBundle.loadString`, `compute(jsonDecode)`) |
| Stările Loading / Success / Empty / Error | `HomeState` (clase `sealed`), `CatalogStatus`, `DetailsStatus` + `LoadingView`, `EmptyView`, `ErrorView` |
| Listă de elemente | Ecranul **Catalog** (grilă cu toate produsele) + listele orizontale de pe Home |
| Căutare | câmpul de căutare din Catalog (cu debounce de 300 ms) |
| Filtrare | butonul **Filter**: după secțiune și interval de preț |
| Sortare | butonul **Sort**: după preț (crescător/descrescător) și nume (A–Z / Z–A) |
| Favorite | inimioara de pe fiecare card și tab-ul **Favorites**; valoarea inițială vine din `actions.isFavorite` |
| Pagina de detalii | `ProductDetailsScreen`: galerie, culori, mărimi (S/M indisponibile conform JSON), descriere, rating, recenzii, produse similare, Add To Cart |

### Demonstrarea stărilor

Din meniul lateral (iconița ☰ de pe Home):

- **Reload data**: Loading → Success
- **Simulate empty data**: starea Empty
- **Simulate load error**: starea Error, cu butonul *Try again*

Starea Empty apare și când căutarea sau filtrele nu găsesc niciun produs, sau
când lista de favorite e goală.

## Teste

- `test/repository_test.dart`: parsarea JSON-ului și repository-ul
- `test/cubits_test.dart`: toate Cubit-urile și stările lor (`bloc_test`)
- `test/widget_test.dart`, `test/filter_sheet_test.dart`: teste de UI
