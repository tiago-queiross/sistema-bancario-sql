CREATE DATABASE  IF NOT EXISTS `estagio_banco` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `estagio_banco`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: estagio_banco
-- ------------------------------------------------------
-- Server version	5.5.5-10.11.16-MariaDB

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
-- Table structure for table `acordos_cobranca`
--

DROP TABLE IF EXISTS `acordos_cobranca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acordos_cobranca` (
  `agencia` varchar(4) DEFAULT '0001',
  `id_acordo` int(11) NOT NULL AUTO_INCREMENT,
  `devedor` varchar(100) DEFAULT NULL,
  `tipo_divida` varchar(30) DEFAULT NULL,
  `valor_acordo` decimal(10,2) DEFAULT NULL,
  `data_acordo` date DEFAULT NULL,
  PRIMARY KEY (`id_acordo`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acordos_cobranca`
--

LOCK TABLES `acordos_cobranca` WRITE;
/*!40000 ALTER TABLE `acordos_cobranca` DISABLE KEYS */;
INSERT INTO `acordos_cobranca` VALUES ('0001',1,'Marcelo Lima','Cattao',2400.00,NULL),('0001',2,'Vanessa Ribeiro','Emprestimo',8500.00,NULL),('0001',4,'Tatiane Gomes','Emprestimo',5000.00,NULL);
/*!40000 ALTER TABLE `acordos_cobranca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aplicacoes`
--

DROP TABLE IF EXISTS `aplicacoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aplicacoes` (
  `id_aplicacoes` int(11) NOT NULL AUTO_INCREMENT,
  `investidor` varchar(100) NOT NULL,
  `tipo_fundo` varchar(30) DEFAULT NULL,
  `valor_investido` decimal(10,2) DEFAULT NULL,
  `resgatado` varchar(3) DEFAULT NULL,
  PRIMARY KEY (`id_aplicacoes`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aplicacoes`
--

LOCK TABLES `aplicacoes` WRITE;
/*!40000 ALTER TABLE `aplicacoes` DISABLE KEYS */;
INSERT INTO `aplicacoes` VALUES (1,'Marcos Oliveira','CDB',10000.00,'Não'),(2,'Ana Clara','Tesouro',2500.00,'Sim'),(4,'Camila Dias','CDB',22000.00,'Não');
/*!40000 ALTER TABLE `aplicacoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carteira_investimentos`
--

DROP TABLE IF EXISTS `carteira_investimentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carteira_investimentos` (
  `id_aplicacao` int(11) NOT NULL AUTO_INCREMENT,
  `cpf_investidor` varchar(11) NOT NULL,
  `produto` varchar(60) DEFAULT NULL,
  `valor_aplicado` decimal(10,2) DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  PRIMARY KEY (`id_aplicacao`),
  UNIQUE KEY `cpf_investidor` (`cpf_investidor`),
  UNIQUE KEY `cpf_investidor_2` (`cpf_investidor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carteira_investimentos`
--

LOCK TABLES `carteira_investimentos` WRITE;
/*!40000 ALTER TABLE `carteira_investimentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `carteira_investimentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cartoes_credito`
--

DROP TABLE IF EXISTS `cartoes_credito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cartoes_credito` (
  `id_cartao` int(11) NOT NULL AUTO_INCREMENT,
  `titular` varchar(100) NOT NULL,
  `bandeira` varchar(20) DEFAULT NULL,
  `limite` decimal(10,2) DEFAULT NULL,
  `bloqueado` varchar(3) DEFAULT NULL,
  PRIMARY KEY (`id_cartao`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cartoes_credito`
--

LOCK TABLES `cartoes_credito` WRITE;
/*!40000 ALTER TABLE `cartoes_credito` DISABLE KEYS */;
INSERT INTO `cartoes_credito` VALUES (2,'Beatriz Rocha','Mastercard',1200.00,'Nao'),(3,'Rafael Costa','Elo',1800.00,'Nao'),(4,'Juliana Alves','Visa',8500.00,'Nao');
/*!40000 ALTER TABLE `cartoes_credito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_banco`
--

DROP TABLE IF EXISTS `cliente_banco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_banco` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `score_credito` int(11) NOT NULL DEFAULT 500,
  `cidade` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `cpf` (`cpf`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_banco`
--

LOCK TABLES `cliente_banco` WRITE;
/*!40000 ALTER TABLE `cliente_banco` DISABLE KEYS */;
/*!40000 ALTER TABLE `cliente_banco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `cidade` varchar(50) DEFAULT NULL,
  `renda_mensal` decimal(10,2) DEFAULT NULL,
  `score_credito` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Carlos Silva','São Paulo',4500.00,720),(2,' Mariana Souza','Campinas',8200.00,850),(3,' João Pereira','São Paulo',2100.00,410),(4,'Fernanda Lima','Santos',6300.00,790);
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consorcios`
--

DROP TABLE IF EXISTS `consorcios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consorcios` (
  `id_consorcio` int(11) NOT NULL AUTO_INCREMENT,
  `participante` varchar(100) DEFAULT NULL,
  `bem_desejado` varchar(30) DEFAULT NULL,
  `valor_carta` decimal(10,2) DEFAULT NULL,
  `contemplado` varchar(3) DEFAULT NULL,
  PRIMARY KEY (`id_consorcio`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consorcios`
--

LOCK TABLES `consorcios` WRITE;
/*!40000 ALTER TABLE `consorcios` DISABLE KEYS */;
INSERT INTO `consorcios` VALUES (1,'Bruno Martins','Carro',45000.00,'Sim'),(2,'Fernanda Costa','Imovel',250000.00,'Sim'),(4,'Larissa Nogueira','Carro',60000.00,'Não');
/*!40000 ALTER TABLE `consorcios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contas_correntes`
--

DROP TABLE IF EXISTS `contas_correntes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contas_correntes` (
  `num_conta` int(11) NOT NULL AUTO_INCREMENT,
  `id_cliente` int(11) NOT NULL,
  `tipo_conta` varchar(15) DEFAULT 'Corrente',
  `saldo` decimal(10,2) DEFAULT 0.00,
  `agencia` varchar(4) DEFAULT '0001',
  PRIMARY KEY (`num_conta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contas_correntes`
--

LOCK TABLES `contas_correntes` WRITE;
/*!40000 ALTER TABLE `contas_correntes` DISABLE KEYS */;
/*!40000 ALTER TABLE `contas_correntes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contratos_emprestimo`
--

DROP TABLE IF EXISTS `contratos_emprestimo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contratos_emprestimo` (
  `id_contrato` int(11) NOT NULL AUTO_INCREMENT,
  `valor_emprestimo` decimal(10,2) NOT NULL,
  `status_contrato` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_contrato`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contratos_emprestimo`
--

LOCK TABLES `contratos_emprestimo` WRITE;
/*!40000 ALTER TABLE `contratos_emprestimo` DISABLE KEYS */;
INSERT INTO `contratos_emprestimo` VALUES (1,15000.00,'aprovado'),(2,4500.50,'aprovado');
/*!40000 ALTER TABLE `contratos_emprestimo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `remessa_cambio`
--

DROP TABLE IF EXISTS `remessa_cambio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remessa_cambio` (
  `id_remessa` int(11) NOT NULL AUTO_INCREMENT,
  `remetente` varchar(100) DEFAULT NULL,
  `moeda` varchar(10) DEFAULT NULL,
  `valor_reais` decimal(10,2) DEFAULT NULL,
  `concluido` varchar(3) DEFAULT NULL,
  PRIMARY KEY (`id_remessa`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `remessa_cambio`
--

LOCK TABLES `remessa_cambio` WRITE;
/*!40000 ALTER TABLE `remessa_cambio` DISABLE KEYS */;
INSERT INTO `remessa_cambio` VALUES (1,'Gustavo Teixeira','Dolar',12500.00,'Sim'),(2,'Patricia Melo','Euro',4200.00,'Sim'),(4,'Renata Carvalho','Dolar',3100.00,'Não');
/*!40000 ALTER TABLE `remessa_cambio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seguros`
--

DROP TABLE IF EXISTS `seguros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguros` (
  `id_seguro` int(11) NOT NULL AUTO_INCREMENT,
  `segurado` varchar(100) DEFAULT NULL,
  `tipo_seguro` varchar(30) DEFAULT NULL,
  `valor_mensal` decimal(10,2) DEFAULT NULL,
  `ativo` varchar(3) DEFAULT NULL,
  PRIMARY KEY (`id_seguro`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguros`
--

LOCK TABLES `seguros` WRITE;
/*!40000 ALTER TABLE `seguros` DISABLE KEYS */;
INSERT INTO `seguros` VALUES (1,'Roberto Alves','Auto',240.00,'Sim'),(3,'Thiago Souza','Residencial',110.00,'Sim'),(4,'Beatriz Lima','Auto',310.00,'Sim');
/*!40000 ALTER TABLE `seguros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seguros_vida`
--

DROP TABLE IF EXISTS `seguros_vida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguros_vida` (
  `cod_sucursal` varchar(3) DEFAULT '001',
  `id_apolice` int(11) NOT NULL AUTO_INCREMENT,
  `segurado` varchar(100) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `valor_cobertura` decimal(10,2) DEFAULT NULL,
  `data_contratacao` date DEFAULT NULL,
  `tipo_plano` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_apolice`),
  UNIQUE KEY `cpf` (`cpf`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguros_vida`
--

LOCK TABLES `seguros_vida` WRITE;
/*!40000 ALTER TABLE `seguros_vida` DISABLE KEYS */;
INSERT INTO `seguros_vida` VALUES ('001',1,'Mariana Costa Silva','12345678901',80000.00,'2026-11-10','Basico'),('001',2,'Carlos Eduardo Mendes','23456789012',250000.00,'2026-11-15','Black'),('001',3,'Fernanda Oliveira Souza','34567890123',120000.00,'2026-11-22','Familia');
/*!40000 ALTER TABLE `seguros_vida` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `simulacoes_imoveis`
--

DROP TABLE IF EXISTS `simulacoes_imoveis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `simulacoes_imoveis` (
  `cod_filial` varchar(4) DEFAULT '0100',
  `id_simulacao` int(11) NOT NULL AUTO_INCREMENT,
  `nome_cliente` varchar(120) NOT NULL,
  `valor_imovel` decimal(10,2) DEFAULT NULL,
  `valor_entrada` decimal(10,2) DEFAULT NULL,
  `qtd_parcelas` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_simulacao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `simulacoes_imoveis`
--

LOCK TABLES `simulacoes_imoveis` WRITE;
/*!40000 ALTER TABLE `simulacoes_imoveis` DISABLE KEYS */;
/*!40000 ALTER TABLE `simulacoes_imoveis` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 16:44:20
