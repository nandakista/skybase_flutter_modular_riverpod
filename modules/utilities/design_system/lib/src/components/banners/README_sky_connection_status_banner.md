# Connection Status Banner

Status bar kecil yang muncul di antara AppBar dan content untuk menampilkan status koneksi internet.

## Fitur

- ✅ Muncul otomatis saat status koneksi berubah
- ✅ Animasi smooth muncul/hilang (300ms)
- ✅ Bisa di-dismiss manual oleh user
- ✅ Auto-hide banner "connected" setelah 5 detik
- ✅ Responsive dan mengikuti design system
- ✅ Menggunakan AppColors yang sudah ada
- ✅ Integrasi dengan ConnectivityService yang sudah ada

## Komponen

### 1. SkyConnectionStatusBanner Widget

Widget utama untuk menampilkan banner koneksi.

```dart
// Uses design system context automatically
SkyConnectionStatusBanner(
  state: SkyConnectionBannerState.connected,
  onClose: () => notifier.hideBanner(),
)

// Colors: context.appColors.bgSuccessSoft, context.appColors.bgSuccess
// Typography: context.appTypography.bodyMediumRegular.copyWith(fontSize: 12, height: 18/12)
// Icon color: context.appColors.icnPrimary
```

### 2. SkyConnectionBannerState Enum

```dart
enum SkyConnectionBannerState {
  hidden,      // Banner tersembunyi
  connected,   // "Kembali online! Data Kamu akan disinkronkan dengan aman."
  disconnected // "Koneksi terputus, tapi jangan takut data Kamu akan tersinkron saat online."
}
```

### 3. ConnectivityBannerNotifier

Notifier untuk mengelola state banner dan integrasi dengan ConnectivityService.

```dart
final notifier = ConnectivityBannerNotifier(connectivityService);

// Listen perubahan state
notifier.bannerStateStream.listen((state) {
  // Update UI
});

// Manual hide
notifier.hideBanner();
```

## Cara Penggunaan

### 1. Setup Provider (DI Container)

Tambahkan provider ke dependency injection container:

```dart
// Di file providers/connectivity_providers.dart
final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

final connectivityBannerProvider = Provider<ConnectivityBannerNotifier>((ref) {
  return ConnectivityBannerNotifier(ref.watch(connectivityServiceProvider));
});
```

### 2. Integrasi di Page

#### Opsi A: Menggunakan SkyConnectionBannerSection (Recommended)

```dart
import 'package:package_name/features/home/presentation/widgets/connection_status_banner_section.dart';

class MyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Page")),
      body: Column(
        children: [
          const SkyConnectionBannerSection(), // ← Tambahkan ini
          Expanded(
            child: MyPageContent(),
          ),
        ],
      ),
    );
  }
}
```

#### Opsi B: Manual State Management

```dart
class MyPage extends StatefulWidget {
  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  late ConnectivityBannerNotifier _bannerNotifier;
  ConnectionBannerState _bannerState = ConnectionBannerState.hidden;

  @override
  void initState() {
    super.initState();
    _bannerNotifier = ConnectivityBannerNotifier(
      // Inject ConnectivityService dari DI container
      context.read(connectivityServiceProvider)
    );

    _bannerNotifier.bannerStateStream.listen((state) {
      setState(() => _bannerState = state);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Page")),
      body: Column(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: ConnectionStatusBanner(
              key: ValueKey(_bannerState),
              state: _bannerState,
              onClose: _bannerNotifier.hideBanner,
            ),
          ),
          Expanded(
            child: MyPageContent(),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _bannerNotifier.dispose();
    super.dispose();
  }
}
```

### 3. Testing Banner (Development Only)

```dart
// Di debug menu atau button test
ElevatedButton(
  onPressed: () {
    // Test connected banner
    notifier.showConnectedBanner();

    // Test disconnected banner
    notifier.showDisconnectedBanner();
  },
  child: Text("Test Banner"),
)
```

## Design Specifications

### Icons
- **Connected**: `assets/icons/general/connection-on.svg` (24x24)
- **Disconnected**: `assets/icons/outline/connection-off.svg` (24x24)
- **Close**: Material Icons `close` with `context.appColors.icnPrimary`

### Colors
- **Connected**: Background `context.appColors.bgSuccessSoft`, Border `context.appColors.bgSuccess`
- **Disconnected**: Background `context.appColors.bgSecondary`, Border `context.appColors.bdPrimary`

### Typography
- **Font Family**: Open Sans
- **Font Weight**: 400 (Regular)
- **Font Size**: 12px
- **Line Height**: 18px (height: 1.5)
- **Letter Spacing**: 0%
- **Color**: `context.appColors.textPrimary`
- **Base Style**: `context.appTypography.bodyMediumRegular.copyWith(fontSize: 12, height: 18/12)`

### Spacing
- **Padding**: `EdgeInsets.symmetric(horizontal: 16, vertical: 12)`
- **Icon Size**: 24px
- **Gap between icon and text**: 12px

### Layout
- **Cross Axis Alignment**: Center (icons vertically centered with text)
- **Main Axis**: Start (icons and text aligned to start)

### Animation
- **Duration**: 300ms
- **Type**: Fade + Slide from top
- **Curve**: `Curves.easeOutCubic`
- **Auto-hide**: 5 detik untuk connected banner
- **Manual dismiss**: Tombol X di kanan atas

## Integration dengan ConnectivityService

Banner otomatis merespons perubahan koneksi:

1. **Disconnected → Connected**: Tampil banner hijau dengan pesan "Kembali online..."
2. **Connected → Disconnected**: Tampil banner abu dengan pesan "Koneksi terputus..."
3. **Banner Connected**: Auto-hide setelah 5 detik
4. **Manual Dismiss**: User bisa tap tombol X untuk hide banner

## Files

```
lib/design_system/components/banners/
├── connection_status_banner.dart          # Main widget
└── README_connection_status_banner.md     # This documentation

lib/core/connectivity/
├── connectivity_banner_notifier.dart    # State management
└── connectivity_service.dart             # Existing service

lib/features/home/presentation/widgets/
└── connection_status_banner_section.dart  # Ready-to-use section
```

## Best Practices

1. **Selalu gunakan provider** untuk dependency injection
2. **Dispose notifier** di `dispose()` method
3. **Gunakan AnimatedSwitcher** untuk animasi smooth
4. **Letakkan banner tepat di bawah AppBar** dalam Column
5. **Test di berbagai kondisi koneksi** (wifi, mobile, offline)

## Troubleshooting

### Banner tidak muncul
- Pastikan `ConnectivityService` ter-inject dengan benar
- Cek permission internet di AndroidManifest.xml dan Info.plist
- Verify provider setup di DI container

### Banner tidak hilang otomatis
- Banner connected auto-hide setelah 5 detik
- Override `autoHideDuration` jika perlu durasi berbeda

### State tidak update
- Pastikan `listen()` di dalam `initState()` atau `useEffect()`
- Cek `StreamController` tidak di-close prematurely
