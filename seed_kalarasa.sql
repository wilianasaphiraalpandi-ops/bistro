USE db_kalarasa;

-- =========================================================================
-- 1. AKUN STAF AWAL (Ganti password & PIN sebelum produksi)
-- Catatan: password_hash & pin_otorisasi di bawah adalah placeholder;
-- buat hash asli di PHP menggunakan:
-- password_hash('121211', PASSWORD_DEFAULT)
-- =========================================================================
INSERT INTO users (nama, username, password_hash, pin_otorisasi, role, is_active) VALUES
('Owner Kala Rasa', 'owner', '$2y$10$examplehashownerplaceholder1234567890123456789012', '$2y$10$examplepinplaceholder12345678901234567890123456', 'owner', 1),
('Kasir Utama', 'kasir1', '$2y$10$examplehashkasirplaceholder1234567890123456789012', NULL, 'kasir', 1),
('Barista & Kitchen', 'dapur1', '$2y$10$examplehashdapurplaceholder1234567890123456789012', NULL, 'dapur', 1);

-- =========================================================================
-- 2. KATEGORI MENU (Pemisahan Station Barista vs Kitchen)
-- =========================================================================
INSERT INTO menu_categories (id, nama_kategori, station) VALUES
(1, 'Kopi & Espresso', 'bar'),
(2, 'Non-Kopi & Teh', 'bar'),
(3, 'Main Course Bistro', 'kitchen'),
(4, 'Snack & Pendamping', 'kitchen');

-- =========================================================================
-- 3. MENU UTAMA
-- =========================================================================
INSERT INTO menus (id, category_id, nama_menu, deskripsi, harga_dasar, estimasi_menit, gambar_url, is_available) VALUES
(1, 1, 'Kopi Susu Kala Rasa', 'Espresso house blend dengan susu segar dan gula aren pilihan.', 22000.00, 4, NULL, 1),
(2, 1, 'Caramel Latte', 'Espresso lembut dengan steamed milk dan saus karamel.', 26000.00, 5, NULL, 1),
(3, 2, 'Matcha Cream Latte', 'Bubuk matcha ceremonial dengan lapisan krim lembut.', 25000.00, 5, NULL, 1),
(4, 3, 'Nasi Goreng Kecombrang Ayam', 'Nasi goreng aromatik kecombrang dengan suwiran ayam dan telur.', 38000.00, 12, NULL, 1),
(5, 3, 'Chicken Katsu Curry Rice', 'Katsu ayam renyah dengan saus kari bistro hangat.', 42000.00, 14, NULL, 1),
(6, 4, 'Truffle French Fries', 'Kentang goreng renyah dengan taburan keju dan aroma truffle.', 24000.00, 7, NULL, 1);

-- =========================================================================
-- 4. GRUP MODIFIER & OPSI KUSTOMISASI
-- =========================================================================
INSERT INTO modifier_groups (id, nama_grup, is_required, max_select) VALUES
(1, 'Penyajian', 1, 1),
(2, 'Tingkat Kemanisan', 0, 1),
(3, 'Level Pedas', 0, 1),
(4, 'Extra Topping', 0, 3);

INSERT INTO modifier_options (id, group_id, nama_opsi, harga_tambahan) VALUES
(1, 1, 'Hot', 0.00),
(2, 1, 'Cold', 2000.00),
(3, 2, 'Normal Sugar', 0.00),
(4, 2, 'Less Sugar', 0.00),
(5, 3, 'Level 1 (Santai)', 0.00),
(6, 3, 'Level 2 (Pedas)', 0.00),
(7, 3, 'Level 3 (Extra Pedas)', 2000.00),
(8, 4, 'Extra Espresso Shot', 6000.00),
(9, 4, 'Oat Milk Upgrade', 8000.00),
(10, 4, 'Telur Mata Sapi', 5000.00);

-- Hubungkan menu ke grup modifier yang relevan
INSERT INTO menu_modifier_groups (menu_id, modifier_group_id) VALUES
(1, 1), (1, 2), (1, 4),
(2, 1), (2, 2), (2, 4),
(3, 1), (3, 2), (3, 4),
(4, 3), (4, 4),
(5, 3), (5, 4),
(6, 3), (6, 4);

-- =========================================================================
-- 5. STOK BAHAN BAKU & RESEP MENU (BOM)
-- =========================================================================
INSERT INTO ingredients (id, nama_bahan, satuan, stok_saat_ini, batas_minimum) VALUES
(1, 'Biji Kopi House Blend', 'gram', 2500.00, 500.00),
(2, 'Susu UHT Full Cream', 'ml', 10000.00, 2000.00),
(3, 'Bubuk Matcha', 'gram', 800.00, 150.00),
(4, 'Beras & Bumbu Bistro', 'gram', 6000.00, 1000.00),
(5, 'Dada Ayam Fillet', 'gram', 4000.00, 800.00),
(6, 'Kentang Beku', 'gram', 5000.00, 1000.00);

INSERT INTO menu_recipes (menu_id, ingredient_id, takaran_pakai) VALUES
(1, 1, 18.00), (1, 2, 150.00),
(2, 1, 18.00), (2, 2, 180.00),
(3, 2, 180.00), (3, 3, 10.00),
(4, 4, 250.00), (4, 5, 120.00),
(5, 4, 220.00), (5, 5, 160.00),
(6, 6, 200.00);

-- =========================================================================
-- 6. PROMO AWAL
-- =========================================================================
INSERT INTO promos (kode_promo, tipe_diskon, nilai_diskon, min_transaksi, sumber, kuota_pakai, jumlah_terpakai, expired_at, is_active) VALUES
('KALARASA10', 'persen', 10.00, 50000.00, 'marketing', 100, 0, NULL, 1),
('HEMAT10K', 'nominal', 10000.00, 40000.00, 'marketing', 50, 0, NULL, 1);