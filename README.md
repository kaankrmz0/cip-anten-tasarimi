# Çip Anten Tasarımı – 2.4 GHz Inverted-F Coplanar Antenna (IFCA)

**EEM 403 Bitirme Projesi** – İzmir Bakırçay Üniversitesi, Elektrik-Elektronik Mühendisliği Bölümü
**Hazırlayan:** Kaan Kırmızı
**Danışman:** Dr. Öğr. Üyesi Cihat Şeker
**Dönem:** 2024-2025 Güz (Ocak 2025)

> *English summary:* Design and optimization of a compact 2.4 GHz Inverted-F Coplanar chip antenna (copper on FR4) for Wi-Fi, Bluetooth, Zigbee and IoT applications, using MATLAB Antenna Toolbox and the SADEA optimization algorithm. Result: S11 = −26.88 dB, gain ≈ 4 dBi, input impedance ≈ 51 + j13 Ω, bandwidth ≈ 270 MHz.

![Poster](images/poster.png)

## Amaç

Yeni nesil kablosuz haberleşme sistemleri için küçük boyutlu, geniş bantlı, yüksek kazançlı ve düşük maliyetli bir çip anten tasarlamak. Tasarlanan anten 2.4 GHz ISM bandında çalışır ve Wi-Fi, Bluetooth, Zigbee gibi kablosuz modüllerde, IoT ve endüstriyel uygulamalarda kullanılabilir.

## Yöntem

1. **Literatür taraması:** Çip antenlerin özellikleri, kullanım alanları ve tasarım süreçleri incelendi.
2. **Araç seçimi:** Tasarım ve optimizasyon MATLAB Antenna Toolbox ile yapıldı.
3. **Anten türü:** Kompakt yapısı, iyi empedans uyumu ve PCB'ye kolay entegre edilebilmesi nedeniyle **Inverted-F Coplanar Antenna (IFCA)** seçildi.
4. **Malzeme:** İletken olarak **bakır**, altına örnek alt tabaka olarak **FR4** PCB (εr = 4.5, 1 mm) eklendi.
5. **Optimizasyon:** Fiziksel parametreler (kol genişlikleri, açık/kısa uç uzunlukları, yükseklik, toprak düzlemi boyutları) için alt-üst sınırlar belirlendi ve **SADEA** (Self-adaptive Differential Evolution Algorithm) ile optimize edildi.
   - Hedefler: S11 < −20 dB, kazanç > 3 dBi, boyut minimum.
   - Merkez frekans ISM bandının ortası olan 2.45 GHz olarak da değerlendirildi.

| IFCA parametreleri | FR4 üzerinde anten modeli |
|---|---|
| ![IFCA](images/ifca_parametreleri.png) | ![PCB](images/pcb_fr4_model.png) |

### Optimizasyon sonrası boyutlar

| Parametre | Değer (m) |
|---|---|
| RadiatorArmWidth | 0.0024854 |
| FeederArmWidth | 0.002412 |
| ShortingArmWidth | 0.0011335 |
| LengthToOpenEnd | 0.021705 |
| LengthToShortEnd | 0.0057386 |
| Height | 0.006651 |
| GroundPlaneLength | 0.063094 |
| GroundPlaneWidth | 0.089452 |

## Sonuçlar

| Metrik | Sonuç | Hedef |
|---|---|---|
| S11 | **−26.88 dB** | < −20 dB |
| Kazanç | **≈ 4 dBi** | 3 – 6 dBi |
| Giriş empedansı | **≈ 51 + j13 Ω** | 50 Ω |
| Bant genişliği (S11 < −10 dB) | **≈ 270 MHz** (2.27 – 2.54 GHz) | ISM bandını kapsamalı |

- S11 değerinin −20 dB'nin altında olması, giriş gücünün büyük kısmının antene aktarıldığını, yani iyi bir empedans uyumu olduğunu gösterir.
- Azimut ve elevation düzlemlerinde maksimum kazanç yaklaşık 3–4 dBi'dir. Anten yönlü bir ışıma karakterine sahiptir; bu da IoT, Wi-Fi ve Bluetooth gibi yönlendirilmiş iletişim uygulamalarına uygundur.

| S11 grafiği | Empedans grafiği |
|---|---|
| ![S11](images/s11_grafigi.png) | ![Empedans](images/empedans_grafigi.png) |

| 3D ışıma deseni | Azimut ve elevation desenleri |
|---|---|
| ![3D](images/3d_isima_deseni.png) | ![AzEl](images/azimut_elevation.png) |

## Değerlendirme

Hedeflenen performans değerlerine büyük ölçüde ulaşıldı. Tasarım; farklı optimizasyon algoritmaları ve alt tabaka malzemeleriyle daha kompakt ve daha verimli hale getirilebilir. Projenin devamı olarak üretim süreci, prototip ölçümleri ve farklı kullanım alanlarındaki performans incelenebilir.

## Dosyalar

```
├── matlab/cip_anten_tasarimi.m   Optimize edilmiş anten modeli ve analiz kodu (MATLAB Antenna Toolbox)
├── docs/Cip_Anten_Sunum.pdf      Proje sunumu
├── docs/Cip_Anten_Poster.pdf     Proje posteri
└── images/                       Sonuç grafikleri ve poster
```

## Çalıştırma

MATLAB'da Antenna Toolbox yüklüyken `matlab/cip_anten_tasarimi.m` dosyasını çalıştırın. Script anten modelini oluşturur, FR4 PCB üzerinde gösterir ve empedans, S-parametre, 3D/azimut/elevation ışıma desenleri ile akım dağılımı grafiklerini üretir.
