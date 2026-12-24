# Yayın rehberi

Uygulama kimliği `com.naviscope.naviscope`. Yalnızca Android sürümü yayınlanır. Bu kimlik ilk yüklemeden sonra değiştirilemez.

## Her sürümden önce

1. `pubspec.yaml` içindeki `version` değerini artırın (`1.0.1+2` gibi; `+` sonrası sayı her yüklemede büyümeli).
2. `flutter test` ve `flutter analyze` çalıştırın.

## Android

İmza bilgileri depoya girmez. `android/key.properties` dosyası şu biçimdedir:

```
storePassword=...
keyPassword=...
keyAlias=upload
storeFile=upload-keystore.jks
```

```bash
flutter build appbundle --release
```

Çıktı: `build/app/outputs/bundle/release/app-release.aab`. `storeFile` yolu `android` klasörüne göredir. `key.properties` yoksa çıktı imzasız olur ve Play Console kabul etmez.

`upload-keystore.jks` ve `key.properties` dosyalarını güvenli bir yerde yedekleyin. İlk yüklemede Play App Signing açık kalsın; böylece yükleme anahtarı kaybolursa Google'dan sıfırlama istenebilir.

## Mağaza formları

- `store/listing.json`: mağaza metinleri (Türkçe ve İngilizce)
- `store/forms.md`: gizlilik, yaş ve içerik formlarının yanıtları
- `store/graphics/`: 512 piksel ikon ve öne çıkan görseller
- `store/screenshots/android-phone-tr` ve `android-phone-en`: ekran görüntüleri. Örnek veriyle alındı: `flutter build apk --debug --dart-define=NAVISCOPE_MOCK=true`
