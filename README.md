# Personal Portfolio App

[![CI](https://github.com/Syabilwafi/myportofolio-mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/Syabilwafi/myportofolio-mobile/actions/workflows/main.yaml)

A Flutter mobile application for displaying and creating portfolio projects.
The app integrates with a Django REST Framework (DRF) backend through a public
project list endpoint and an authenticated project creation endpoint.

- Mobile repository: <https://github.com/Syabilwafi/myportofolio-mobile>
- API base URL: supplied at build/run time through `API_BASE_URL`.

> The deployed backend URL is intentionally not hard-coded. Set `API_BASE_URL`
> to the deployed Django API supplied for this project so the app can be
> verified end-to-end. Its API must expose `/api/v1/projects/`,
> `/api/v1/auth/token/`, and `/api/v1/auth/logout/`.

## Setup

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (the project uses
  Dart `^3.13.7`)
- An Android emulator/device, or a browser/desktop target
- A running or deployed Django REST Framework backend

### Install and generate code

```bash
git clone https://github.com/Syabilwafi/myportofolio-mobile.git
cd myportofolio-mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

Generated `*.g.dart` serializer files are ignored by Git and excluded from
static analysis. Re-run the code-generation command after changing a model
annotated with `@JsonSerializable`.

### Run the app

For an Android emulator with a Django server running locally on port 8000:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

For a deployed backend, replace the value with its HTTPS base URL:

```bash
flutter run --dart-define=API_BASE_URL=https://your-deployed-api.example
```

Do not append `/api/v1` to `API_BASE_URL`; the application constructs the API
paths itself. The default is `http://10.0.2.2:8000` for Android emulator
usage.

## Backend integration

`Project` in `lib/models/project.dart` maps the DRF serializer using
`@JsonSerializable(fieldRename: FieldRename.snake)`. The server-generated `id`
is read from responses but omitted from create requests using
`@JsonKey(includeToJson: false)`.

| Action | Endpoint | Authentication |
| --- | --- | --- |
| Fetch projects | `GET /api/v1/projects/` | Public |
| Create project | `POST /api/v1/projects/` | `Authorization: Token <key>` |
| Log in | `POST /api/v1/auth/token/` | Credentials in request body |
| Log out | `POST /api/v1/auth/logout/` | `Authorization: Token <key>` |

The Projects screen initializes its request in `initState`, uses
`FutureBuilder`, supports pull-to-refresh, and presents loading, retryable
error, and empty states. Selecting a project opens its detail screen. Creating
a project requires authentication; successful submission returns to the list,
which is refreshed automatically.

## CI/CD

GitHub Actions is defined in `.github/workflows/main.yaml`. It uses
`very_good_workflows` to analyze and test the project, runs JSON code
generation, builds a release APK, and uploads it as the downloadable
`app-release-apk` artifact. A repository Actions variable named `API_BASE_URL`
may be configured to build the APK against a deployed backend; when omitted,
the normal default is used.

## Tugas Individual

### Tugas 7

1. Widget tree adalah struktur hierarki berbentuk pohon yang merepresentasikan seluruh UI dalam aplikasi Flutter. Hubungan antara induk dan anak menentukan bagaimana widget ditampilkan, disusun, dan berinteraksi dengan widget lainnya.
2. MaterialApp mengatur aplikasi, Scaffold dan AppBar membentuk halaman, sedangkan Text, Column, Row, Card, Container, GridView, Icon, dan SnackBar membangun UI serta interaksinya. `InfoCard` dan `ItemCard` adalah custom widget pada aplikasi ini.
3. MaterialApp merupakan root aplikasi yang mengatur tema, judul, navigasi, dan halaman awal.
4. StatelessWidget cocok untuk UI tanpa state internal, sedangkan StatefulWidget digunakan saat UI perlu berubah, misalnya setelah input formulir atau respons jaringan.
5. BuildContext menunjukkan posisi widget pada widget tree dan memberi akses terhadap tema, Navigator, ukuran layar, serta provider di atasnya.
6. Hot reload mempertahankan state saat menerapkan perubahan; hot restart memulai ulang state aplikasi; full restart membangun dan menjalankan proses aplikasi kembali.

### Tugas 8

1. `Navigator.push()` menambahkan halaman ke stack sehingga pengguna dapat kembali, sedangkan `Navigator.pushReplacement()` mengganti halaman aktif dan mencegah stack navigasi menumpuk.
2. Scaffold menyediakan kerangka halaman, AppBar menyediakan judul dan navigasi, dan LeftDrawer menyediakan navigasi konsisten. `Form`, `GlobalKey<FormState>`, dan `SingleChildScrollView` mengelola input serta membuat formulir tetap dapat digunakan pada layar kecil.
3. Validator pada setiap input menolak data kosong dan format yang tidak valid. `FormState.validate()` dijalankan sebelum data dikirim.
4. AI digunakan untuk referensi struktur formulir, validasi, dan draf dokumentasi. Hasilnya ditinjau dan disesuaikan dengan kebutuhan proyek.

### Tugas 9

1. JSON serialization mengubah data JSON dari API menjadi object Dart dan sebaliknya. `json_serializable` menghasilkan kode yang konsisten, mengurangi parsing manual, dan menjaga penamaan `snake_case` API tetap terpisah dari penamaan Dart. `includeToJson: false` penting untuk ID yang ditetapkan server agar tidak terkirim ketika membuat entri baru.
2. `FutureBuilder` merender state berdasarkan satu Future—loading, error, atau data—sedangkan Future harus disimpan dan diinisialisasi pada `initState` supaya request tidak dibuat lagi setiap kali `build()` dijalankan. RefreshIndicator mengganti Future tersebut saat pengguna menarik daftar untuk memuat ulang.
3. Token autentikasi disimpan di `AuthState` dan disisipkan sebagai header `Authorization: Token <key>` untuk request yang memerlukan login. `ensureLoggedIn(context)` mencegah akses formulir sebelum login. Ketika API mengembalikan 401, sesi dibersihkan dan pengguna diminta login kembali.
4. CI menjalankan pemeriksaan secara konsisten pada push dan pull request, sedangkan artefak APK memungkinkan hasil build yang sama diunduh tanpa membangun ulang secara lokal. Variabel GitHub Actions digunakan agar URL API deployment tidak perlu ditulis sebagai rahasia atau nilai tetap dalam source code.

## AI Disclosure

AI digunakan sebagai asisten pemrograman untuk meninjau integrasi REST API,
model `json_serializable`, penanganan autentikasi, workflow CI, dan draf
dokumentasi. Semua perubahan ditinjau, disesuaikan dengan struktur proyek, dan
divalidasi melalui code generation, static analysis, serta test Flutter.
