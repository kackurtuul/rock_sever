// Rock Sever - Firestore'a toplu albüm yükleme scripti.
// Kullanim: scripts/ klasorune serviceAccountKey.json'i koy, albums.json'i doldur, sonra:
//   cd scripts && npm install && node seed_albums.js

const fs = require('fs');
const path = require('path');
const admin = require('firebase-admin');

const serviceAccountPath = path.join(__dirname, 'serviceAccountKey.json');
const albumsPath = path.join(__dirname, 'albums.json');

if (!fs.existsSync(serviceAccountPath)) {
  console.error('Hata: scripts/serviceAccountKey.json bulunamadi. Firebase Console > Project Settings > Service accounts > Generate new private key.');
  process.exit(1);
}
if (!fs.existsSync(albumsPath)) {
  console.error('Hata: scripts/albums.json bulunamadi.');
  process.exit(1);
}

const serviceAccount = require(serviceAccountPath);
admin.initializeApp({ credential: admin.credential.cert(serviceAccount) });
const db = admin.firestore();

const REQUIRED_FIELDS = ['title', 'artist', 'genre', 'coverUrl', 'description', 'spotifyUrl'];

function slugify(text) {
  return text
    .toLowerCase()
    .normalize('NFD').replace(/[̀-ͯ]/g, '') // aksanlari kaldir
    .replace(/ı/g, 'i').replace(/ğ/g, 'g').replace(/ş/g, 's')
    .replace(/ö/g, 'o').replace(/ü/g, 'u').replace(/ç/g, 'c')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/(^-|-$)/g, '');
}

async function main() {
  const albums = JSON.parse(fs.readFileSync(albumsPath, 'utf8'));
  if (!Array.isArray(albums)) {
    console.error('Hata: albums.json bir dizi (array) olmali.');
    process.exit(1);
  }

  let ok = 0;
  let failed = 0;

  for (const album of albums) {
    const missing = REQUIRED_FIELDS.filter((f) => !album[f]);
    if (missing.length > 0) {
      console.error(`Atlandi (eksik alan: ${missing.join(', ')}):`, album.title || album);
      failed++;
      continue;
    }

    const id = album.id || slugify(`${album.artist}-${album.title}`);
    try {
      await db.collection('albums').doc(id).set({
        title: album.title,
        artist: album.artist,
        genre: album.genre,
        coverUrl: album.coverUrl,
        description: album.description,
        spotifyUrl: album.spotifyUrl,
      }, { merge: true });
      console.log(`Eklendi: ${id}`);
      ok++;
    } catch (err) {
      console.error(`Hata (${id}):`, err.message);
      failed++;
    }
  }

  console.log(`\nBitti. Basarili: ${ok}, Basarisiz: ${failed}`);
  process.exit(0);
}

main();
