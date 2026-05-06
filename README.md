# CRM Works

Bu repo, eski nesil SugarCRM mimarisini öğrenmek ve yerelde ayağa kaldırmak için hazırlanmış Dockerize bir `SuiteCRM 7.15.1` kurulumudur.

Amaç sadece bir CRM çalıştırmak değil; modül yapısı, `vardefs`, `metadata`, `logic hooks`, `custom/` katmanı ve eski Sugar tabanlı sistemlerin nasıl organize edildiğini pratik olarak görmek.

`SuiteCRM 7`, köken olarak `SugarCRM Community Edition` çizgisinden gelir. Bu yüzden özellikle eski ve heavily customized SugarCRM projelerini devralmadan önce iyi bir çalışma zemini sağlar.

## Neden bu repo var

- Eski SugarCRM benzeri sistemlere aşinalık kazanmak
- Localde hızlı çalışan bir CRM sandbox ortamı kurmak
- Portfolyoda CRM tarafında çalışma örneği göstermek
- Daha sonra custom modül, hook ve entegrasyon denemeleri için temiz bir başlangıç noktası sağlamak

## Stack

- SuiteCRM `7.15.1`
- Sugar tabanı `6.5.25 CE`
- PHP `8.3`
- Apache
- MariaDB `10.11`
- Docker Compose

## Local kurulum

Gerekenler:

- Docker Desktop
- Git

Çalıştır:

```bash
docker compose up -d
```

Uygulama:

- URL: [http://localhost:8081](http://localhost:8081)
- Kullanıcı: `admin`
- Şifre: `Admin123!!`

Durdur:

```bash
docker compose down
```

Log izle:

```bash
docker compose logs -f web
docker compose logs -f db
```

## Repo içindeki önemli dosyalar

- [docker-compose.yml](/Users/barisdelikaya/PhpstormProjects/sugarcrm/docker-compose.yml): uygulama ve DB servisleri
- [Dockerfile](/Users/barisdelikaya/PhpstormProjects/sugarcrm/Dockerfile): PHP/Apache image tanımı
- [docker/bootstrap.sh](/Users/barisdelikaya/PhpstormProjects/sugarcrm/docker/bootstrap.sh): container ilk açılış bootstrap işlemleri
- [config_si.php.dist](/Users/barisdelikaya/PhpstormProjects/sugarcrm/config_si.php.dist): silent install örnek konfigürasyonu

## Öğrenmek için ilk bakılacak klasörler

- [modules](/Users/barisdelikaya/PhpstormProjects/sugarcrm/modules): çekirdek modüller
- [custom](/Users/barisdelikaya/PhpstormProjects/sugarcrm/custom): custom geliştirmeler için ana katman
- [metadata](/Users/barisdelikaya/PhpstormProjects/sugarcrm/metadata): ilişkiler ve ekran metadata yapısı
- [include](/Users/barisdelikaya/PhpstormProjects/sugarcrm/include): framework benzeri ortak altyapı
- [data](/Users/barisdelikaya/PhpstormProjects/sugarcrm/data): bean ve veri katmanı
- [install](/Users/barisdelikaya/PhpstormProjects/sugarcrm/install): installer akışı

## Eski SugarCRM zihniyetiyle en kritik kavramlar

- `Module`: CRM iş alanı
- `Bean`: kayıt nesnesi
- `Vardef`: alan ve şema tanımı
- `Viewdefs / Layoutdefs`: ekran tanımı
- `Logic Hooks`: olay bazlı iş kuralları
- `Relationships`: modüller arası bağlar
- `custom/`: upgrade-safe custom alan

## Bu repoda ne commitlenmedi

Bilinçli olarak aşağıdakiler repo merkezine alınmadı:

- `vendor/`
- local `config.php`
- local `config_si.php`
- runtime log/cache çıktıları

Yani repo, taşınabilir kurulum katmanını içerir; makineye özel çalışma çıktısını değil.

## Not

Bu repo production hazır bir CRM dağıtımı değil. Daha çok:

- eski Sugar/Suite mimarisini öğrenmek
- custom geliştirme öncesi sandbox oluşturmak
- devralınacak legacy CRM sistemlerine hazırlanmak

için tutuluyor.
