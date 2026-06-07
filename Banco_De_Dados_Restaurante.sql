CREATE DATABASE  IF NOT EXISTS `restaurante` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `restaurante`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: restaurante
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `backup_pedidos`
--

DROP TABLE IF EXISTS `backup_pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `backup_pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int DEFAULT NULL,
  `id_funcionario` int DEFAULT NULL,
  `id_produto` int DEFAULT NULL,
  `quantidade` int DEFAULT NULL,
  `preco` decimal(10,2) DEFAULT NULL,
  `data_pedido` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_funcionario` (`id_funcionario`),
  KEY `id_produto` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `backup_pedidos`
--

LOCK TABLES `backup_pedidos` WRITE;
/*!40000 ALTER TABLE `backup_pedidos` DISABLE KEYS */;
INSERT INTO `backup_pedidos` VALUES (1,1,4,1,2,NULL,'2024-07-01','Concluído'),(2,3,4,2,1,NULL,'2024-07-01','Concluído'),(3,6,7,3,1,NULL,'2024-07-01','Concluído'),(4,8,7,4,3,NULL,'2024-07-01','Concluído'),(5,10,8,5,2,NULL,'2024-07-02','Concluído'),(6,15,8,6,4,NULL,'2024-07-02','Concluído'),(7,22,4,7,3,NULL,'2024-07-02','Concluído'),(8,18,4,8,2,NULL,'2024-07-02','Concluído'),(9,4,7,9,5,NULL,'2024-07-02','Concluído'),(10,6,7,10,1,NULL,'2024-07-03','Concluído'),(11,9,8,11,3,NULL,'2024-07-03','Concluído'),(12,11,8,12,1,NULL,'2024-07-03','Concluído'),(13,24,4,13,2,NULL,'2024-07-03','Concluído'),(14,27,4,14,1,NULL,'2024-07-03','Concluído'),(15,17,7,15,2,NULL,'2024-07-03','Concluído'),(16,7,7,16,3,NULL,'2024-07-04','Concluído'),(17,13,8,17,2,NULL,'2024-07-04','Concluído'),(18,25,8,18,4,NULL,'2024-07-04','Concluído'),(19,22,4,19,1,NULL,'2024-07-04','Concluído'),(20,2,4,20,2,NULL,'2024-07-04','Concluído'),(21,8,7,2,1,NULL,'2024-07-04','Concluído'),(22,11,7,3,2,NULL,'2024-07-05','Concluído'),(23,18,8,4,3,NULL,'2024-07-05','Concluído'),(24,22,8,5,1,NULL,'2024-07-05','Concluído'),(25,19,4,6,4,NULL,'2024-07-05','Concluído'),(26,28,4,7,3,NULL,'2024-07-05','Concluído'),(27,1,7,8,2,NULL,'2024-07-05','Concluído'),(28,7,7,9,5,NULL,'2024-07-05','Concluído'),(29,19,8,10,1,NULL,'2024-07-05','Concluído'),(30,15,8,11,3,NULL,'2024-07-05','Concluído'),(31,24,4,12,1,NULL,'2024-07-05','Concluído'),(32,12,4,13,2,NULL,'2024-07-05','Concluído'),(33,4,7,14,1,NULL,'2024-07-05','Concluído'),(34,9,7,15,2,NULL,'2024-07-06','Concluído'),(35,18,8,16,3,NULL,'2024-07-06','Concluído'),(36,5,8,17,2,NULL,'2024-07-06','Pendente'),(37,22,4,18,4,NULL,'2024-07-06','Concluído'),(38,14,4,19,1,NULL,'2024-07-06','Pendente'),(39,19,7,20,2,NULL,'2024-07-06','Concluído'),(40,8,7,1,2,NULL,'2024-07-06','Pendente'),(41,7,8,2,1,NULL,'2024-07-06','Concluído'),(42,4,8,3,2,NULL,'2024-07-06','Pendente'),(43,21,4,4,3,NULL,'2024-07-06','Concluído'),(44,4,4,5,1,NULL,'2024-07-06','Pendente'),(45,13,7,6,4,NULL,'2024-07-06','Concluído'),(46,25,7,7,3,NULL,'2024-07-06','Pendente'),(47,7,8,8,2,NULL,'2024-07-06','Concluído'),(48,7,8,8,2,NULL,'2024-07-06','Concluído'),(49,12,4,10,1,NULL,'2024-07-06','Concluído'),(50,10,4,11,3,NULL,'2024-07-06','Pendente');
/*!40000 ALTER TABLE `backup_pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `data_cadastro` date DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Lucas Silva','123.456.789-01','1990-01-15','Av. Brigadeiro Faria Lima, 1571, São Paulo','11987651234','lucas.silva@email.com','2023-01-12'),(2,'Ana Paula','234.567.890-12','1985-03-22','Rua Oscar Freire, 1290, São Paulo','11987652345','ana.paula@email.com','2023-01-12'),(3,'Rafael Costa','345.678.901-23','1992-07-18','Av. Paulista, 1844, São Paulo','11987653456','rafael.costa@email.com','2023-01-12'),(4,'Camila Rodrigues','456.789.012-34','1988-05-24','Rua Augusta, 2530, São Paulo','11987654567','camila.rodrigues@email.com','2023-01-12'),(5,'Eduardo Santos','567.890.123-45','1975-11-30','Alameda Santos, 980, São Paulo','11987655678','eduardo.santos@email.com','2023-01-12'),(6,'Fernanda Lima','678.901.234-56','1994-04-15','Rua da Consolação, 2000, São Paulo','11987656789','fernanda.lima@email.com','2023-01-12'),(7,'Gustavo Pereira','789.012.345-67','1982-02-28','Av. Rebouças, 3001, São Paulo','11987657890','gustavo.pereira@email.com','2023-01-12'),(8,'Juliana Machado','890.123.456-78','1996-09-14','Av. Brasil, 1620, São Paulo','11987658901','juliana.machado@email.com','2023-01-12'),(9,'Marcos Ribeiro','901.234.567-89','1991-12-12','Rua Bela Cintra, 1225, São Paulo','11987659012','marcos.ribeiro@email.com','2023-01-12'),(10,'Patricia Almeida','912.345.678-90','1987-06-19','Rua Haddock Lobo, 1327, São Paulo','11987660123','patricia.almeida@email.com','2023-01-12'),(11,'Roberto Nunes','923.456.789-01','1979-03-21','Av. Nove de Julho, 2045, São Paulo','11987661234','roberto.nunes@email.com','2023-01-12'),(12,'Sandra Gomes','934.567.890-12','1984-08-10','Rua Pamplona, 1453, São Paulo','11987662345','sandra.gomes@email.com','2023-01-12'),(13,'Tiago Souza','945.678.901-23','1989-01-15','Av. Europa, 784, São Paulo','11987663456','tiago.souza@email.com','2023-01-12'),(14,'Vanessa Moraes','956.789.012-34','1974-10-23','Rua Amauri, 350, São Paulo','11987664567','vanessa.moraes@email.com','2023-01-12'),(15,'Daniel Oliveira','967.890.123-45','1993-12-11','Rua dos Pinheiros, 900, São Paulo','11987665678','daniel.oliveira@email.com','2023-01-12'),(16,'Maria Clara','978.901.234-56','1998-03-05','Av. Ibirapuera, 3103, São Paulo','11987666789','maria.clara@email.com','2023-01-12'),(17,'João Pedro','989.012.345-67','1981-05-27','Rua Tabapuã, 1123, São Paulo','11987667890','joao.pedro@email.com','2023-01-12'),(18,'Larissa Fonseca','991.123.456-78','1986-11-09','Av. Cidade Jardim, 400, São Paulo','11987668901','larissa.fonseca@email.com','2023-01-12'),(19,'Henrique Silva','992.234.567-89','1990-02-14','Av. São Gabriel, 477, São Paulo','11987669012','henrique.silva@email.com','2023-01-12'),(20,'Isabela Freitas','993.345.678-90','1994-07-20','Rua Veneza, 1000, São Paulo','11987670123','isabela.freitas@email.com','2023-01-12'),(21,'Giovanna Rocha','994.456.789-01','1987-12-01','Rua Artur Azevedo, 1767, São Paulo','11987671234','giovanna.rocha@email.com','2023-01-12'),(22,'Leonardo Alves','995.567.890-12','1988-01-22','Rua Joaquim Antunes, 760, São Paulo','11987672345','leonardo.alves@email.com','2023-01-12'),(23,'Beatriz Santos','996.678.901-23','1976-06-16','Av. Santo Amaro, 1230, São Paulo','11987673456','beatriz.santos@email.com','2023-01-12'),(24,'Carlos Eduardo','997.789.012-34','1972-04-04','Rua Estados Unidos, 1457, São Paulo','11987674567','carlos.eduardo@email.com','2023-01-12'),(25,'Fábio Lopes','998.890.123-45','1989-08-12','Av. das Nações Unidas, 1889, São Paulo','11987675678','fabio.lopes@email.com','2023-01-12'),(26,'Tatiane Costa','999.901.234-56','1995-10-30','Rua Guarará, 532, São Paulo','11987676789','tatiane.costa@email.com','2023-01-12'),(27,'Ricardo Mendonça','991.012.345-67','1980-03-17','Rua Pedroso Alvarenga, 1100, São Paulo','11987677890','ricardo.mendonca@email.com','2023-01-12'),(28,'Elisa Carvalho','992.123.456-78','1997-05-25','Av. Roque Petroni Júnior, 1089, São Paulo','11987678901','elisa.carvalho@email.com','2023-01-12'),(29,'Flávio Barros','993.234.567-89','1985-09-19','Rua Gomes de Carvalho, 1356, São Paulo','11987679012','flavio.barros@email.com','2023-01-12'),(30,'Priscila Ribeiro','994.345.678-90','1983-07-28','Rua Bandeira Paulista, 982, São Paulo','11987680123','priscila.ribeiro@email.com','2023-01-12');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionarios`
--

DROP TABLE IF EXISTS `funcionarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionarios` (
  `id_funcionario` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `cargo` varchar(100) DEFAULT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `data_admissao` date DEFAULT NULL,
  PRIMARY KEY (`id_funcionario`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionarios`
--

LOCK TABLES `funcionarios` WRITE;
/*!40000 ALTER TABLE `funcionarios` DISABLE KEYS */;
INSERT INTO `funcionarios` VALUES (1,'Ricardo Sousa','111.222.333-44','1992-05-12','Rua Harmonia 157, São Paulo','11987651234','ricardo.sousa@email.com','Chefe de Cozinha',6000.00,'2019-03-15'),(3,'Marcos Lima','333.444.555-66','1985-04-17','Rua Augusta 2020, São Paulo','11987655678','marcos.lima@email.com','Barman',2800.00,'2020-01-10'),(4,'Carla Mendes','444.555.666-77','1993-07-03','Av. Paulista 1853, São Paulo','11987659876','carla.mendes@email.com','Garçonete',2700.00,'2020-07-15'),(5,'Tiago Nunes','555.666.777-88','1978-08-12','Rua Funchal 500, São Paulo','11987656789','tiago.nunes@email.com','Sommelier',3400.00,'2021-04-22'),(6,'Cláudia Vieira','666.777.888-99','1981-01-19','Alameda Lorena 1300, São Paulo','11987657890','claudia.vieira@email.com','Cozinheira',3200.00,'2021-08-30'),(7,'Pedro Martins','777.888.999-00','1983-12-05','Rua dos Pinheiros 800, São Paulo','11987658901','pedro.martins@email.com','Garçom',2700.00,'2022-03-15'),(8,'Fernanda Rocha','888.999.000-11','1990-09-27','Av. Faria Lima 1500, São Paulo','11987659012','fernanda.rocha@email.com','Garçonete',2700.00,'2022-05-20'),(9,'André Costa','999.000.111-22','1986-03-14','Rua Bela Cintra 985, São Paulo','11987660123','andre.costa@email.com','Gerente',4700.00,'2022-10-10'),(10,'Sofia Alves','000.111.222-33','1995-06-01','Rua Consolação 1235, São Paulo','11987661234','sofia.alves@email.com','Recepcionista',2400.00,'2023-01-01');
/*!40000 ALTER TABLE `funcionarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `info_produtos`
--

DROP TABLE IF EXISTS `info_produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `info_produtos` (
  `id_info` int NOT NULL AUTO_INCREMENT,
  `id_produto` int DEFAULT NULL,
  `ingredientes` text,
  `fornecedor` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_info`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `info_produtos_ibfk_1` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `info_produtos`
--

LOCK TABLES `info_produtos` WRITE;
/*!40000 ALTER TABLE `info_produtos` DISABLE KEYS */;
INSERT INTO `info_produtos` VALUES (1,1,'Feijão preto, carne seca, costelinha, linguiça, arroz, farinha, couve, laranja','Distribuidora Central'),(2,2,'Picanha, alho, arroz, farofa, vinagrete','Carnes Boi Nobre'),(3,3,'Peixe, camarão, leite de coco, azeite de dendê, arroz, farinha','Mar & Terra Distribuidora'),(4,4,'Camarão, mandioca, leite de coco, azeite de dendê, arroz','Mar & Terra Distribuidora'),(5,5,'Bacalhau, batata, ovo, cebola, azeite','Importadora Lisboa'),(6,6,'Frango, batata, massa de trigo','Avícola São José'),(7,7,'Carne moída, massa de trigo','Carnes Boi Nobre'),(8,8,'Queijo, massa de trigo','Laticínios Vale do Sereno'),(9,9,'Palmito, massa de trigo, creme de leite','Conservas Sabor da Terra'),(10,10,'Camarão, arroz arbóreo, limão siciliano, alho-poró','Mar & Terra Distribuidora'),(11,11,'Carne seca, mandioca, queijo coalho','Carnes Boi Nobre e Laticínios Vale do Sereno'),(12,12,'Tomate, muçarela de búfala, manjericão','Queijaria Bela Vista e Horta Santa Luzia'),(13,13,'Linguiça, polenta, molho de tomate','Carnes Boi Nobre e Moinho Dourado'),(14,14,'Frango, queijo, molho de tomate, arroz, batata','Avícola São José e Laticínios Vale do Sereno'),(15,15,'Salmão, legumes, alcaparras','Pescados do Norte e Hortifruti Natural da Terra'),(16,16,'Cachaça, limão, açúcar','Destilaria Nacional'),(17,17,'Maracujá','Hortifruti Natural da Terra'),(18,18,'Malte, lúpulo','Cervejaria do Vale'),(19,19,'Maracujá, creme de leite, açúcar','Hortifruti Natural da Terra e Laticínios Vale do Sereno'),(20,20,'Leite condensado, ovos, açúcar','Laticínios Vale do Sereno');
/*!40000 ALTER TABLE `info_produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int DEFAULT NULL,
  `id_funcionario` int DEFAULT NULL,
  `id_produto` int DEFAULT NULL,
  `quantidade` int DEFAULT NULL,
  `preco` decimal(10,2) DEFAULT NULL,
  `data_pedido` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_funcionario` (`id_funcionario`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`id_funcionario`) REFERENCES `funcionarios` (`id_funcionario`),
  CONSTRAINT `pedidos_ibfk_3` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,1,4,1,2,NULL,'2024-07-01','Concluído'),(2,3,4,2,1,NULL,'2024-07-01','Concluído'),(3,6,7,3,1,NULL,'2024-07-01','Concluído'),(4,8,7,4,3,NULL,'2024-07-01','Concluído'),(5,10,8,5,2,NULL,'2024-07-02','Concluído'),(6,15,8,6,4,NULL,'2024-07-02',NULL),(7,22,4,7,3,NULL,'2024-07-02','Concluído'),(8,18,4,8,2,NULL,'2024-07-02','Concluído'),(9,4,7,9,5,NULL,'2024-07-02','Concluído'),(10,6,7,10,1,NULL,'2024-07-03','Concluído'),(11,9,8,11,3,NULL,'2024-07-03','Concluído'),(12,11,8,12,1,NULL,'2024-07-03','Concluído'),(13,24,4,13,2,NULL,'2024-07-03','Concluído'),(14,27,4,14,1,NULL,'2024-07-03','Concluído'),(15,17,7,15,2,NULL,'2024-07-03','Concluído'),(16,7,7,16,3,NULL,'2024-07-04','Concluído'),(17,13,8,17,2,NULL,'2024-07-04','Concluído'),(18,25,8,18,4,NULL,'2024-07-04','Concluído'),(19,22,4,19,1,NULL,'2024-07-04','Concluído'),(20,2,4,20,2,NULL,'2024-07-04','Concluído'),(21,8,7,2,1,NULL,'2024-07-04','Concluído'),(22,11,7,3,2,NULL,'2024-07-05','Concluído'),(23,18,8,4,3,NULL,'2024-07-05','Concluído'),(24,22,8,5,1,NULL,'2024-07-05','Concluído'),(25,19,4,6,4,NULL,'2024-07-05','Concluído'),(26,28,4,7,3,NULL,'2024-07-05','Concluído'),(27,1,7,8,2,NULL,'2024-07-05','Concluído'),(28,7,7,9,5,NULL,'2024-07-05','Concluído'),(29,19,8,10,1,NULL,'2024-07-05','Concluído'),(30,15,8,11,3,NULL,'2024-07-05','Concluído'),(31,24,4,12,1,NULL,'2024-07-05','Concluído'),(32,12,4,13,2,NULL,'2024-07-05','Concluído'),(33,4,7,14,1,NULL,'2024-07-05','Concluído'),(34,9,7,15,2,NULL,'2024-07-06','Concluído'),(35,18,8,16,3,NULL,'2024-07-06','Concluído'),(36,5,8,17,2,NULL,'2024-07-06','Pendente'),(37,22,4,18,4,NULL,'2024-07-06','Concluído'),(38,14,4,19,1,NULL,'2024-07-06','Pendente'),(39,19,7,20,2,NULL,'2024-07-06','Concluído'),(40,8,7,1,2,NULL,'2024-07-06','Pendente'),(41,7,8,2,1,NULL,'2024-07-06','Concluído'),(42,4,8,3,2,NULL,'2024-07-06','Pendente'),(43,21,4,4,3,NULL,'2024-07-06','Concluído'),(44,4,4,5,1,NULL,'2024-07-06','Pendente'),(45,13,7,6,4,NULL,'2024-07-06','Concluído'),(46,25,7,7,3,NULL,'2024-07-06','Pendente'),(47,7,8,8,2,NULL,'2024-07-06','Concluído'),(48,7,8,8,2,NULL,'2024-07-06','Concluído'),(49,12,4,10,1,NULL,'2024-07-06','Concluído'),(50,10,4,11,3,NULL,'2024-07-06','Pendente');
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos` (
  `id_produto` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `descricao` text,
  `preco` decimal(10,2) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos`
--

LOCK TABLES `produtos` WRITE;
/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
INSERT INTO `produtos` VALUES (1,'Feijoada','Feijoada completa com arroz, farofa, couve e laranja.',29.90,'Prato Principal'),(2,'Picanha na Chapa','Picanha fatiada servida com alho, arroz, farofa e vinagrete.',42.00,'Prato Principal'),(3,'Moqueca Baiana','Moqueca de peixe e camarão, acompanhada de arroz branco e pirão.',37.50,'Prato Principal'),(4,'Bobó de Camarão','Camarão cozido em creme de mandioca e azeite de dendê, servido com arroz.',45.00,'Prato Principal'),(5,'Bacalhau à Brás','Bacalhau desfiado, preparado com batata palha, ovos e cebola.',38.00,'Prato Principal'),(6,'Coxinha de Frango','Massa de batata com recheio cremoso de frango, servida frita.',6.50,'Aperitivo'),(7,'Pastel de Carne','Pastel frito com recheio de carne moída temperada.',5.00,'Aperitivo'),(8,'Pastel de Queijo','Pastel frito com recheio de queijo derretido.',5.00,'Aperitivo'),(9,'Empada de Palmito','Empada de massa podre recheada com creme de palmito.',6.00,'Aperitivo'),(10,'Risoto de Camarão','Risoto de camarão com toque de limão siciliano e alho-poró.',36.00,'Prato Principal'),(11,'Escondidinho de Carne Seca','Purê de mandioca com recheio de carne seca e queijo coalho.',32.00,'Prato Principal'),(12,'Salada Caprese','Tomate, muçarela de búfala e manjericão, com azeite e vinagre balsâmico.',22.00,'Entrada'),(13,'Polenta Mole com Ragú de Linguiça','Polenta cremosa servida com ragú de linguiça e molho de tomate.',28.00,'Prato Principal'),(14,'Frango à Parmegiana','Peito de frango empanado coberto com queijo e molho de tomate, servido com arroz e fritas.',35.00,'Prato Principal'),(15,'Salmão Grelhado','Salmão grelhado servido com legumes no vapor e molho de alcaparras.',42.00,'Prato Principal'),(16,'Caipirinha de Limão','Tradicional caipirinha brasileira feita com cachaça, limão e açúcar.',15.00,'Bebida'),(17,'Suco de Maracujá','Suco natural de maracujá.',8.00,'Bebida'),(18,'Chopp Gelado','Chopp claro, servido bem gelado.',7.50,'Bebida'),(19,'Mousse de Maracujá','Sobremesa leve e refrescante à base de maracujá.',12.00,'Sobremesa'),(20,'Pudim de Leite','Pudim de leite condensado com calda de caramelo.',10.00,'Sobremesa');
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `resumo_pedido`
--

DROP TABLE IF EXISTS `resumo_pedido`;
/*!50001 DROP VIEW IF EXISTS `resumo_pedido`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `resumo_pedido` AS SELECT 
 1 AS `id_pedido`,
 1 AS `quantidade`,
 1 AS `data_pedido`,
 1 AS `Nome_cliente`,
 1 AS `Email_cliente`,
 1 AS `Nome_funcionario`,
 1 AS `Nome_produto`,
 1 AS `preco`,
 1 AS `total`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'restaurante'
--

--
-- Dumping routines for database 'restaurante'
--
/*!50003 DROP FUNCTION IF EXISTS `BuscaIngredientesProduto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `BuscaIngredientesProduto`(produtoID INT) RETURNS text CHARSET utf8mb4
    READS SQL DATA
BEGIN
DECLARE variavel TEXT;
	SELECT ingredientes INTO variavel FROM info_produtos WHERE id_produto = produtoID;
RETURN variavel;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `mediaPedido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `mediaPedido`(PedidoID INT) RETURNS text CHARSET utf8mb4
    READS SQL DATA
BEGIN
DECLARE v_media DECIMAL(10,2);
DECLARE total_pedidos TEXT;
SELECT AVG(total) INTO v_media FROM resumo_pedido;
SELECT total INTO total_pedidos FROM resumo_pedido WHERE id_pedido = PedidoID;
SET total_pedidos = CASE 
        WHEN v_media < total_pedidos THEN 'Total do pedido é acima da média de todos os pedidos'
        WHEN v_media = total_pedidos THEN 'Total do pedido é igual a média de todos os pedidos'
        WHEN v_media >  total_pedidos THEN 'Total do pedido é abaixo da média de todos os pedidos'
        ELSE 'Erro no cálculo' 
    END;

    -- 4. Retorno do texto final
    RETURN total_pedidos;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `resumo_pedido`
--

/*!50001 DROP VIEW IF EXISTS `resumo_pedido`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `resumo_pedido` AS select `p`.`id_pedido` AS `id_pedido`,`p`.`quantidade` AS `quantidade`,`p`.`data_pedido` AS `data_pedido`,`c`.`nome` AS `Nome_cliente`,`c`.`email` AS `Email_cliente`,`f`.`nome` AS `Nome_funcionario`,`pr`.`nome` AS `Nome_produto`,`pr`.`preco` AS `preco`,(`p`.`quantidade` * `pr`.`preco`) AS `total` from (((`pedidos` `p` left join `clientes` `c` on((`c`.`id_cliente` = `p`.`id_cliente`))) left join `funcionarios` `f` on((`f`.`id_funcionario` = `p`.`id_funcionario`))) left join `produtos` `pr` on((`pr`.`id_produto` = `p`.`id_produto`))) group by `p`.`id_pedido`,`p`.`quantidade`,`p`.`data_pedido`,`Nome_cliente`,`Email_cliente`,`Nome_funcionario`,`Nome_produto`,`pr`.`preco` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-07 17:45:54
