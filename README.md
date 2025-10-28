# 🚗 UTS Pemrograman Mobile (+Prak) - Sistem Transportasi (Dart)

### 👩‍💻 Identitas Mahasiswa
- **Nama Lengkap:** Manda Rajak  
- **NPM:** 07352311154  
- **Kelas:** 5IF1  
- **Mata Kuliah:** Pemrograman Mobile(+Prak)  
- **Dosen Pengampu:** — *(YASIR MUIN S.T., M.Kom.)*  


### Deskripsi Program
Program ini dibuat untuk memenuhi tugas **UTS Pemrograman Mobile**.  
Aplikasi ini dikembangkan menggunakan bahasa **Dart** dan menerapkan konsep **Pemrograman Berorientasi Objek (OOP)**, seperti **abstraksi**, **enkapsulasi**, **pewarisan**, dan **polimorfisme**.

Program ini mensimulasikan sistem transportasi yang terdiri dari beberapa jenis kendaraan, yaitu **Taksi**, **Bus**, dan **Pesawat**.  
Masing-masing kelas memiliki perilaku dan perhitungan tarif yang berbeda sesuai karakteristiknya:

- **Taksi** menghitung tarif berdasarkan jarak tempuh.  
- **Bus** menghitung tarif berdasarkan jumlah penumpang dan ketersediaan Wi-Fi.  
- **Pesawat** menghitung tarif berdasarkan kelas penerbangan (Ekonomi atau Bisnis).

Selain itu, program juga menyediakan fitur **pemesanan transportasi** yang menghitung total biaya dan menampilkan **struk pemesanan serta riwayat pelanggan**.  

Dengan menerapkan konsep OOP, program ini diharapkan dapat menunjukkan pemahaman terhadap bagaimana kelas dan objek saling berinteraksi dalam membentuk sistem yang terstruktur.

---

### Konsep OOP yang Diterapkan
1. **Abstraksi (Abstraction)**  
   Digunakan melalui kelas `Transportasi` yang menjadi kelas dasar bagi semua jenis kendaraan.  
   Kelas ini mendefinisikan struktur umum seperti ID, nama, kapasitas, dan tarif dasar.

2. **Enkapsulasi (Encapsulation)**  
   Atribut tertentu seperti `_tarifDasar` dibuat bersifat privat agar tidak bisa diakses langsung dari luar kelas.  
   Untuk mengaksesnya digunakan getter `tarifDasar`.

3. **Pewarisan (Inheritance)**  
   Kelas `Taksi`, `Bus`, dan `Pesawat` merupakan turunan dari kelas `Transportasi`.  
   Setiap kelas memiliki perilaku tambahan sesuai kebutuhan.

4. **Polimorfisme (Polymorphism)**  
   Method `hitungTarif()` di-override di setiap kelas turunan untuk menyesuaikan rumus perhitungan tarif masing-masing transportasi.

---
Link YT : https://youtube.com/live/Aug8d5p1at0
