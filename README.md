# Türkiye'yi Geziyorum

Türkiye'nin 81 ili için kişisel gezi günlüğü. Hangi illerin gezildiği ya da sıradaki durak olarak planlandığı listede ve haritada görünür. Her ile tarih, not, fotoğraf ve video linki eklenebilir; paylaşmak için hikaye kartı (PNG) üretilir.

## Özellikler

- 81 il listesi, bölge filtresi ve arama
- Türkiye haritası (D3) ve ziyaret tarihine göre rota çizgisi
- İl başına not, tarih, fotoğraf ve video linki
- Anlık hava durumu (Open-Meteo)
- Instagram hikayesi boyutunda paylaşım kartı (html2canvas)
- Telefona uygulama olarak eklenebilir (PWA)

## Teknoloji

React 18 (Create React App), Supabase (veri), D3, Tailwind (CDN), lucide-react.

## Çalıştırma

```bash
npm install
npm start        # geliştirme sunucusu: http://localhost:3000
npm run build    # canlı sürüm için build/ klasörü
```

## Veri

Veriler Supabase'deki `provinces` tablosunda tutulur (`code`, `data` sütunları). `code` il plaka kodudur; `cover` satırı kapak fotoğrafını tutar.
