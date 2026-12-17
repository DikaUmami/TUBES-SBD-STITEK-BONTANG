-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: db_toko_dikadian
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `barang`
--

DROP TABLE IF EXISTS `barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `barang` (
  `kode_brg` varchar(15) NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `satuan` varchar(10) NOT NULL,
  `harga_sat` decimal(12,2) NOT NULL,
  PRIMARY KEY (`kode_brg`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barang`
--

LOCK TABLES `barang` WRITE;
/*!40000 ALTER TABLE `barang` DISABLE KEYS */;
INSERT INTO `barang` VALUES ('100766','RAKTO-Mi Instan Sar Grg Ayam Kecap','CAR',90000.00),('103486','RGSI-MI INSTAN SAR GORENG RS AY','CAR',89150.00),('106364','IMF370-Susu Kental Manis Indomilk Pln','CAR',550000.00),('107039','STP1L-MINYAK GORENG BIMOLI 1 L','CAR',276400.00),('20030','NOODLE SEDAAPMIE GORENG 91GR','BOX',118701.00),('20032','NOODLE SEDAAPMIE SOTO 76GR','PCS',2882.00),('20289','FOODRTD GOLDA CAPPUCCINO 200 ML','BOX',38730.00),('20665','GOLDA BTL 200ML AREN LATE','BOX',38730.00),('20665-P','GOLDA BTL 200ML AREN LATE (ECER)','PCS',3228.00),('410737','DRINK BENG BENG RCG PROMO','RCG',258000.00),('410768','TORABIKA CREAMY LATTE 12RCGX10SCX18G','RCG',194400.00),('411126','TORABIKA CAPPUCCINO RCG B2G1','BOX',256800.00),('50102','FOOD MINYAK GORENG SEDAAP POUCH 1L','BOX',299314.00),('850070','NEW PRISTINE 400 ML 1X24 24 PC','KRT',64685.00),('850071','NEW PRISTINE 600 ML 1X24 24 PCS','KRT',82252.00);
/*!40000 ALTER TABLE `barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_faktur`
--

DROP TABLE IF EXISTS `detail_faktur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_faktur` (
  `id_detail` int NOT NULL AUTO_INCREMENT,
  `no_faktur` varchar(25) NOT NULL,
  `kode_brg` varchar(15) NOT NULL,
  `qty` int NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_detail`),
  KEY `no_faktur` (`no_faktur`),
  KEY `kode_brg` (`kode_brg`),
  CONSTRAINT `detail_faktur_ibfk_1` FOREIGN KEY (`no_faktur`) REFERENCES `faktur_pembelian` (`no_faktur`),
  CONSTRAINT `detail_faktur_ibfk_2` FOREIGN KEY (`kode_brg`) REFERENCES `barang` (`kode_brg`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_faktur`
--

LOCK TABLES `detail_faktur` WRITE;
/*!40000 ALTER TABLE `detail_faktur` DISABLE KEYS */;
INSERT INTO `detail_faktur` VALUES (1,'268299-RPS','100766',12,44575.00),(2,'268299-RPS','103486',12,44575.00),(3,'268299-RPS','106364',3,34375.00),(4,'268299-RPS','107039',3,69100.00),(5,'BS261238170','850070',1,64685.00),(6,'BS261238170','850071',1,82252.00),(7,'10106306','20289',2,77460.00),(8,'10106306','20665',2,71005.00),(9,'10106306','20665-P',2,6455.00),(10,'10106306','50102',1,261289.00),(11,'10106306','20030',1,115950.00),(12,'10106306','20032',20,57641.00),(13,'12208325','410768',3,48600.00),(14,'12208325','411126',1,21400.00),(15,'12208325','410737',2,43000.00);
/*!40000 ALTER TABLE `detail_faktur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faktur_pembelian`
--

DROP TABLE IF EXISTS `faktur_pembelian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faktur_pembelian` (
  `no_faktur` varchar(25) NOT NULL,
  `tanggal` date NOT NULL,
  `jatuh_tempo` date NOT NULL,
  `kode_sup` varchar(10) NOT NULL,
  `kode_sales` varchar(15) NOT NULL,
  `total_faktur` decimal(12,2) NOT NULL,
  PRIMARY KEY (`no_faktur`),
  KEY `kode_sup` (`kode_sup`),
  KEY `kode_sales` (`kode_sales`),
  CONSTRAINT `faktur_pembelian_ibfk_1` FOREIGN KEY (`kode_sup`) REFERENCES `supplier` (`kode_sup`),
  CONSTRAINT `faktur_pembelian_ibfk_2` FOREIGN KEY (`kode_sales`) REFERENCES `salesman` (`kode_sales`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faktur_pembelian`
--

LOCK TABLES `faktur_pembelian` WRITE;
/*!40000 ALTER TABLE `faktur_pembelian` DISABLE KEYS */;
INSERT INTO `faktur_pembelian` VALUES ('10106306','2026-12-02','2026-12-09','SUP03','AB10977885',589800.00),('105-26-0108615','2026-12-03','2026-12-03','SUP07','KB9001',283254.00),('12089615','2026-12-08','2026-12-22','SUP06','01-FERY',64797.00),('12208325','2026-12-04','2026-12-05','SUP04','JM13',113000.00),('268299-RPS','2026-12-10','2026-12-24','SUP01','S019',192625.00),('BS261238170','2026-12-11','2026-12-11','SUP02','ST0007',163100.00),('BT23.26.019138','2026-11-21','2026-11-28','SUP05','51053',109467.00),('BT23.26.020193','2026-12-08','2026-12-15','SUP05','51053',189600.00),('NS3261230990','2026-12-03','2026-12-10','SUP08','SMC001',184761.00),('WG-2026-0991','2026-12-12','2026-12-19','SUP09','WG01',310000.00);
/*!40000 ALTER TABLE `faktur_pembelian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salesman`
--

DROP TABLE IF EXISTS `salesman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salesman` (
  `kode_sales` varchar(15) NOT NULL,
  `nama_sales` varchar(50) NOT NULL,
  `kode_sup` varchar(10) NOT NULL,
  PRIMARY KEY (`kode_sales`),
  KEY `kode_sup` (`kode_sup`),
  CONSTRAINT `salesman_ibfk_1` FOREIGN KEY (`kode_sup`) REFERENCES `supplier` (`kode_sup`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salesman`
--

LOCK TABLES `salesman` WRITE;
/*!40000 ALTER TABLE `salesman` DISABLE KEYS */;
INSERT INTO `salesman` VALUES ('01-FERY','FERY HP','SUP06'),('51053','YASKI','SUP05'),('AB10977885','BUDI SANTOSO','SUP03'),('JM13','HENDRA WIJAYA','SUP04'),('KB9001','MILLY','SUP07'),('KD02','RINA MARLINA','SUP10'),('S019','MATIUS IYAIN','SUP01'),('SMC001','NUR IMAN SUSANTO','SUP08'),('ST0007','AJENG','SUP02'),('WG01','ANDI PRATAMA','SUP09');
/*!40000 ALTER TABLE `salesman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `kode_sup` varchar(10) NOT NULL,
  `nama_supplier` varchar(100) NOT NULL,
  `alamat_supplier` varchar(150) NOT NULL,
  PRIMARY KEY (`kode_sup`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier`
--

LOCK TABLES `supplier` WRITE;
/*!40000 ALTER TABLE `supplier` DISABLE KEYS */;
INSERT INTO `supplier` VALUES ('SUP01','PT. Indomarco Adi Prima','Jl. Jend Sudirman Kav 76-78 Jakarta'),('SUP02','CV. Semeru Jaya Abadi','Jl. P. Suryanata No. 18 Samarinda'),('SUP03','PT. Segar Harum Kalimantan','Jl. Slamet Riyadi Lok Tuan Bontang'),('SUP04','PT. Sumber Anugrah Mandiri Prima','Jl. Sutan Syahrir No. 8 Tanjung Laut Bontang'),('SUP05','PT. Surainda Panjijaya','Jl. Patimura No. 10 Bontang'),('SUP06','PT. Purana Parasindo','Komp. Pergudangan Sei Kunjang Samarinda'),('SUP07','PT. Intiboga Mandiri','Depo Bontang'),('SUP08','PT. Sinar Terang Mulia Bersama','Jl. Selat Bone No. 38 Bontang'),('SUP09','PT. Wings Surya Bontang','Jl. Bhayangkara Bontang'),('SUP10','CV. Kaltim Distribusi Utama','Jl. Poros Bontang - Samarinda');
/*!40000 ALTER TABLE `supplier` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 22:39:14
