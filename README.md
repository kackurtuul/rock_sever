# Rock Sever 🤘

Türkiye'nin az bilinen rock, metal ve punk sahnesine odaklanan bir mobil müzik keşif uygulaması. Kullanıcılar tür bazlı filtreleme ile rastgele albüm keşfeder, Spotify'a yönlenir, anonim olarak puan/yorum bırakabilir ve favori listesi oluşturabilir.

## Teknoloji

- **Flutter** + **Riverpod** — feature-first klasör yapısı, repository pattern
- **Firebase Firestore** — gerçek zamanlı albüm ve yorum verisi
- **Firebase Anonymous Authentication** — sahiplik bazlı güvenlik (kullanıcılar yalnızca kendi yorumlarını silebilir)
- **Firestore Security Rules** — şema doğrulama, yetkisiz erişime karşı sunucu taraflı koruma
- **Hive** — cihaz içi favori listesi
- **Google AdMob** — banner ve interstitial reklamlar

## Mimari

```
lib/
├── core/            # sabitler, servisler (auth, hive, ads)
├── data/            # modeller ve repository'ler (Firestore/Hive erişimi)
├── features/        # home, detail, favorites — her biri kendi provider/screen/widget'larıyla
└── shared/          # ortak widget'lar
```

## Geliştirme

```
flutter pub get
flutter run
```

Albüm verisini toplu eklemek için `scripts/seed_albums.js` (Firebase Admin SDK ile, `scripts/serviceAccountKey.json` gerektirir — repoya dahil değildir).
