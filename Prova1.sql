-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: mysql:3306
-- Tempo de geração: 29/09/2025 às 20:23
-- Versão do servidor: 9.4.0
-- Versão do PHP: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `Prova1`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `Empresa`
--

CREATE TABLE `Empresa` (
  `cnpj` varchar(16) NOT NULL,
  `nomeEmpresa` varchar(144) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Empresa`
--

INSERT INTO `Empresa` (`cnpj`, `nomeEmpresa`) VALUES
('111111111', 'Saytama'),
('222222222', 'naruto'),
('333333333', 'Festas e Mais'),
('444444444', 'Socorro'),
('555555555', 'Esforco'),
('666666666', 'Astroghafic'),
('777777777', 'Software'),
('888888888', 'Engenharias'),
('999999999', 'Pretadora de Servico');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Organizadora`
--

CREATE TABLE `Organizadora` (
  `cnpj` varchar(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Organizadora`
--

INSERT INTO `Organizadora` (`cnpj`) VALUES
('111111111'),
('444444444');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Patrocinadora`
--

CREATE TABLE `Patrocinadora` (
  `cnpj` varchar(16) NOT NULL,
  `estado` varchar(44) NOT NULL,
  `dtPrevista` date NOT NULL,
  `valorPatrocinio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Patrocinadora`
--

INSERT INTO `Patrocinadora` (`cnpj`, `estado`, `dtPrevista`, `valorPatrocinio`) VALUES
('444444444', 'previsto', '2025-10-26', 1000.00),
('555555555', 'previsto', '2025-12-15', 15000.00),
('666666666', 'liberado', '2025-02-26', 14684.60),
('777777777', 'liberado', '2025-03-10', 5000.50),
('888888888', 'liberado', '2025-08-16', 2.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `Pessoa`
--

CREATE TABLE `Pessoa` (
  `cpf` varchar(13) NOT NULL,
  `numeroInscricao` varchar(11) NOT NULL,
  `nomePessoa` varchar(144) NOT NULL,
  `tipo` varchar(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Pessoa`
--

INSERT INTO `Pessoa` (`cpf`, `numeroInscricao`, `nomePessoa`, `tipo`) VALUES
('1', '11', 'Jose', 'estudante'),
('2', '22', 'Lorenzo', 'profissional'),
('3', '33', 'Leticia', 'estudante'),
('4', '44', 'Debora', 'profissional'),
('5', '55', 'Ben Tenisson', 'estudante');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Pessoa_associada_empresa`
--

CREATE TABLE `Pessoa_associada_empresa` (
  `cnpj` varchar(16) NOT NULL,
  `cpf` varchar(13) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Pessoa_associada_empresa`
--

INSERT INTO `Pessoa_associada_empresa` (`cnpj`, `cpf`) VALUES
('222222222', '1'),
('222222222', '2'),
('333333333', '3'),
('666666666', '3'),
('777777777', '4');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Pessoa_inscreve_tarefa`
--

CREATE TABLE `Pessoa_inscreve_tarefa` (
  `cpf` varchar(13) NOT NULL,
  `idTarefa` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Pessoa_inscreve_tarefa`
--

INSERT INTO `Pessoa_inscreve_tarefa` (`cpf`, `idTarefa`) VALUES
('5', 1),
('5', 2),
('4', 3),
('1', 4),
('3', 4);

-- --------------------------------------------------------

--
-- Estrutura para tabela `PrestadoraServico`
--

CREATE TABLE `PrestadoraServico` (
  `cnpj` varchar(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `PrestadoraServico`
--

INSERT INTO `PrestadoraServico` (`cnpj`) VALUES
('333333333'),
('444444444'),
('999999999');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Promotora`
--

CREATE TABLE `Promotora` (
  `cnpj` varchar(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Promotora`
--

INSERT INTO `Promotora` (`cnpj`) VALUES
('222222222'),
('444444444');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Responsavel_servico`
--

CREATE TABLE `Responsavel_servico` (
  `idServico` int NOT NULL,
  `tipoResponsavel` varchar(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Responsavel_servico`
--

INSERT INTO `Responsavel_servico` (`idServico`, `tipoResponsavel`) VALUES
(1, 'pessoa'),
(2, 'pessoa'),
(3, 'pessoa'),
(4, 'empresa'),
(5, 'empresa'),
(6, 'empresa');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Responsavel_servico_empresa`
--

CREATE TABLE `Responsavel_servico_empresa` (
  `idServico` int NOT NULL,
  `cnpj` varchar(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Responsavel_servico_empresa`
--

INSERT INTO `Responsavel_servico_empresa` (`idServico`, `cnpj`) VALUES
(4, '333333333'),
(5, '444444444'),
(6, '999999999');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Responsavel_servico_pessoa`
--

CREATE TABLE `Responsavel_servico_pessoa` (
  `idServico` int NOT NULL,
  `cpf` varchar(13) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Responsavel_servico_pessoa`
--

INSERT INTO `Responsavel_servico_pessoa` (`idServico`, `cpf`) VALUES
(1, '1'),
(2, '4'),
(3, '5');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Servico`
--

CREATE TABLE `Servico` (
  `idServico` int NOT NULL,
  `descricao` varchar(244) DEFAULT NULL,
  `dtTermino` date NOT NULL,
  `custo` decimal(10,2) NOT NULL,
  `estado` varchar(44) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Servico`
--

INSERT INTO `Servico` (`idServico`, `descricao`, `dtTermino`, `custo`, `estado`) VALUES
(1, 'Servico militar obrigatorio', '2025-08-21', 300.00, 'previsto'),
(2, 'Servico de apoio', '2025-08-20', 200.00, 'contratado'),
(3, 'Servico Bracal', '2025-08-19', 400.00, 'executado'),
(4, 'Servico de morfagem', '2025-08-18', 1000.00, 'pago'),
(5, 'Servico independente', '2025-08-17', 568.00, 'previsto'),
(6, 'servico terminado', '2025-07-17', 508.00, 'executado');

-- --------------------------------------------------------

--
-- Estrutura para tabela `Subtarefa`
--

CREATE TABLE `Subtarefa` (
  `idTarefa` int NOT NULL,
  `tarefaSuperior` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Subtarefa`
--

INSERT INTO `Subtarefa` (`idTarefa`, `tarefaSuperior`) VALUES
(2, 1),
(2, 3),
(3, 1),
(4, 2),
(5, 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `Tarefa`
--

CREATE TABLE `Tarefa` (
  `idTarefa` int NOT NULL,
  `descricao` varchar(244) DEFAULT NULL,
  `pessoaResponsavel` varchar(13) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `Tarefa`
--

INSERT INTO `Tarefa` (`idTarefa`, `descricao`, `pessoaResponsavel`) VALUES
(1, 'Carregar utensilios', '1'),
(2, 'Morfar', '2'),
(3, 'Proteger a galaxia', '3'),
(4, 'Into to the vrains', '3'),
(5, 'Dormir', '4');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `Empresa`
--
ALTER TABLE `Empresa`
  ADD PRIMARY KEY (`cnpj`);

--
-- Índices de tabela `Organizadora`
--
ALTER TABLE `Organizadora`
  ADD PRIMARY KEY (`cnpj`);

--
-- Índices de tabela `Patrocinadora`
--
ALTER TABLE `Patrocinadora`
  ADD PRIMARY KEY (`cnpj`);

--
-- Índices de tabela `Pessoa`
--
ALTER TABLE `Pessoa`
  ADD PRIMARY KEY (`cpf`);

--
-- Índices de tabela `Pessoa_associada_empresa`
--
ALTER TABLE `Pessoa_associada_empresa`
  ADD PRIMARY KEY (`cnpj`,`cpf`),
  ADD KEY `fk_pessoa_associadaEmpresa` (`cpf`);

--
-- Índices de tabela `Pessoa_inscreve_tarefa`
--
ALTER TABLE `Pessoa_inscreve_tarefa`
  ADD PRIMARY KEY (`cpf`,`idTarefa`),
  ADD KEY `fk_inscrita_tarefa` (`idTarefa`);

--
-- Índices de tabela `PrestadoraServico`
--
ALTER TABLE `PrestadoraServico`
  ADD PRIMARY KEY (`cnpj`);

--
-- Índices de tabela `Promotora`
--
ALTER TABLE `Promotora`
  ADD PRIMARY KEY (`cnpj`);

--
-- Índices de tabela `Responsavel_servico`
--
ALTER TABLE `Responsavel_servico`
  ADD PRIMARY KEY (`idServico`,`tipoResponsavel`);

--
-- Índices de tabela `Responsavel_servico_empresa`
--
ALTER TABLE `Responsavel_servico_empresa`
  ADD PRIMARY KEY (`idServico`,`cnpj`),
  ADD KEY `fk_responsavel_servico_empresa` (`cnpj`);

--
-- Índices de tabela `Responsavel_servico_pessoa`
--
ALTER TABLE `Responsavel_servico_pessoa`
  ADD PRIMARY KEY (`idServico`,`cpf`),
  ADD KEY `fk_responsavel_servico_pessoa` (`cpf`);

--
-- Índices de tabela `Servico`
--
ALTER TABLE `Servico`
  ADD PRIMARY KEY (`idServico`);

--
-- Índices de tabela `Subtarefa`
--
ALTER TABLE `Subtarefa`
  ADD PRIMARY KEY (`idTarefa`,`tarefaSuperior`);

--
-- Índices de tabela `Tarefa`
--
ALTER TABLE `Tarefa`
  ADD PRIMARY KEY (`idTarefa`),
  ADD KEY `fk_tarefa_PessoaResponsavel` (`pessoaResponsavel`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `Servico`
--
ALTER TABLE `Servico`
  MODIFY `idServico` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `Tarefa`
--
ALTER TABLE `Tarefa`
  MODIFY `idTarefa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `Organizadora`
--
ALTER TABLE `Organizadora`
  ADD CONSTRAINT `fk_empresa_organizadora` FOREIGN KEY (`cnpj`) REFERENCES `Empresa` (`cnpj`);

--
-- Restrições para tabelas `Patrocinadora`
--
ALTER TABLE `Patrocinadora`
  ADD CONSTRAINT `fk_empresa_patrocinadora` FOREIGN KEY (`cnpj`) REFERENCES `Empresa` (`cnpj`);

--
-- Restrições para tabelas `Pessoa_associada_empresa`
--
ALTER TABLE `Pessoa_associada_empresa`
  ADD CONSTRAINT `fk_cnpj_associadaPessoa` FOREIGN KEY (`cnpj`) REFERENCES `Empresa` (`cnpj`),
  ADD CONSTRAINT `fk_pessoa_associadaEmpresa` FOREIGN KEY (`cpf`) REFERENCES `Pessoa` (`cpf`);

--
-- Restrições para tabelas `Pessoa_inscreve_tarefa`
--
ALTER TABLE `Pessoa_inscreve_tarefa`
  ADD CONSTRAINT `fk_inscrita_tarefa` FOREIGN KEY (`idTarefa`) REFERENCES `Tarefa` (`idTarefa`),
  ADD CONSTRAINT `fk_pessoa_inscreve` FOREIGN KEY (`cpf`) REFERENCES `Pessoa` (`cpf`);

--
-- Restrições para tabelas `PrestadoraServico`
--
ALTER TABLE `PrestadoraServico`
  ADD CONSTRAINT `fk_empresa_prestadoraServico` FOREIGN KEY (`cnpj`) REFERENCES `Empresa` (`cnpj`);

--
-- Restrições para tabelas `Promotora`
--
ALTER TABLE `Promotora`
  ADD CONSTRAINT `fk_empresa_promotora` FOREIGN KEY (`cnpj`) REFERENCES `Empresa` (`cnpj`);

--
-- Restrições para tabelas `Responsavel_servico`
--
ALTER TABLE `Responsavel_servico`
  ADD CONSTRAINT `fk_responsavel_servico` FOREIGN KEY (`idServico`) REFERENCES `Servico` (`idServico`);

--
-- Restrições para tabelas `Responsavel_servico_empresa`
--
ALTER TABLE `Responsavel_servico_empresa`
  ADD CONSTRAINT `fk_responsavel_servico_empresa` FOREIGN KEY (`cnpj`) REFERENCES `Empresa` (`cnpj`),
  ADD CONSTRAINT `fk_servico_ responsavel_emp` FOREIGN KEY (`idServico`) REFERENCES `Servico` (`idServico`);

--
-- Restrições para tabelas `Responsavel_servico_pessoa`
--
ALTER TABLE `Responsavel_servico_pessoa`
  ADD CONSTRAINT `fk_responsavel_servico_pessoa` FOREIGN KEY (`cpf`) REFERENCES `Pessoa` (`cpf`),
  ADD CONSTRAINT `fk_servico_ responsavel_pes` FOREIGN KEY (`idServico`) REFERENCES `Servico` (`idServico`);

--
-- Restrições para tabelas `Subtarefa`
--
ALTER TABLE `Subtarefa`
  ADD CONSTRAINT `fk_tarefaMae` FOREIGN KEY (`idTarefa`) REFERENCES `Tarefa` (`idTarefa`);

--
-- Restrições para tabelas `Tarefa`
--
ALTER TABLE `Tarefa`
  ADD CONSTRAINT `fk_tarefa_PessoaResponsavel` FOREIGN KEY (`pessoaResponsavel`) REFERENCES `Pessoa` (`cpf`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
