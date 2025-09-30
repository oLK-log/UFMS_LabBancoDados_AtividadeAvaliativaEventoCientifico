CREATE SCHEMA IF NOT EXISTS `Prova1`;
-- criando Empresa e herancas
CREATE TABLE IF NOT EXISTS `Empresa`(
    `cnpj` varchar(16) NOT NULL,
    `nomeEmpresa` varchar(144) NOT NULL,
    PRIMARY KEY(`cnpj`)
)ENGINE = INNODB;
CREATE TABLE IF NOT EXISTS `Organizadora`(
    `cnpj` varchar(16) NOT NULL,
    PRIMARY KEY (`cnpj`),
    CONSTRAINT `fk_empresa_organizadora`
    	FOREIGN KEY(`cnpj`)
    	REFERENCES `Prova1`.`Empresa`(`cnpj`)
    )ENGINE = INNODB;
CREATE TABLE IF NOT EXISTS `Promotora`(
    `cnpj`varchar(16) NOT NULL,
    PRIMARY KEY(`cnpj`),
    CONSTRAINT `fk_empresa_promotora`
    	FOREIGN KEY(`cnpj`)
    	REFERENCES `Prova1`.`Empresa`(`cnpj`)
    )ENGINE = INNODB;
CREATE TABLE IF NOT EXISTS `Patrocinadora`(
    `cnpj` varchar(16) NOT NULL,
    `estado` varchar(44) NOT NULL,
    `dtPrevista` date NOT NULL,
    `valorPatrocinio` decimal(10,2) NOT NULL,
    PRIMARY KEY(`cnpj`),
    CONSTRAINT `fk_empresa_patrocinadora`
    	FOREIGN KEY(`cnpj`)
    	REFERENCES `Prova1`.`Empresa`(`cnpj`)
    )ENGINE = INNODB;
CREATE TABLE IF NOT EXISTS `PrestadoraServico`(
    `cnpj` varchar(16) NOT NULL,
    PRIMARY KEY(`cnpj`),
    CONSTRAINT `fk_empresa_prestadoraServico`
    	FOREIGN KEY(`cnpj`)
    	REFERENCES `Prova1`.`Empresa`(`cnpj`)
    ) ENGINE = INNODB;

-- Criando tabela Pessoa
CREATE TABLE IF NOT EXISTS `Pessoa`(
    `cpf`varchar(13) NOT NULL,
    `numeroInscricao` varchar(11) NOT NULL,
    `nomePessoa` varchar(144) NOT NULL,
    `tipo` varchar(16) NOT NULL,
    PRIMARY KEY(`cpf`)
    ) ENGINE = INNODB;
-- criando tabela Tarefa
CREATE TABLE IF NOT EXISTS `Tarefa`(
    `idTarefa` int NOT NULL AUTO_INCREMENT,
    `descricao` varchar(244),
    `pessoaResponsavel` varchar(13) NOT NULL,
    PRIMARY KEY(`idTarefa`),
    CONSTRAINT `fk_tarefa_PessoaResponsavel`
    	FOREIGN KEY (`pessoaResponsavel`)
    	REFERENCES `Prova1`.`Pessoa`(`cpf`)
) ENGINE = INNODB;
-- Criando a tabela Servico
CREATE TABLE IF NOT EXISTS `Servico`(
    `idServico` int NOT NULL AUTO_INCREMENT,
    `descricao` varchar(244),
    `dtTermino` date NOT NULL,
    `custo` decimal(10,2) NOT NULL,
    `estado` varchar(44) NOT NULL,
    PRIMARY KEY(`idServico`)
    ) ENGINE = INNODB;
-- criando tabelas derivadas de relacionamentos
-- criando tabela Pessoa_associada_empresa
CREATE TABLE IF NOT EXISTS `Pessoa_associada_empresa`(
    `cnpj` varchar(16) NOT NULL,
    `cpf` varchar(13) NOT NULL,
    PRIMARY KEY(`cnpj`,`cpf`),
    CONSTRAINT `fk_cnpj_associadaPessoa`
    	FOREIGN KEY(`cnpj`)
    	REFERENCES `Prova1`.`Empresa`(`cnpj`),
    CONSTRAINT `fk_pessoa_associadaEmpresa`
    	FOREIGN KEY(`cpf`)
    	REFERENCES `Prova1`.`Pessoa`(`cpf`)
    )ENGINE = INNODB;
-- criando tabela Pessoa_inscreve_tarefa
CREATE TABLE IF NOT EXISTS `Pessoa_inscreve_tarefa`(
    `cpf`varchar(13) NOT NULL,
    `idTarefa` int NOT NULL,
    PRIMARY KEY(`cpf`,`idTarefa`),
	CONSTRAINT `fk_pessoa_inscreve`
    	FOREIGN KEY (`cpf`)
    	REFERENCES `Prova1`.`Pessoa`(`cpf`),
    CONSTRAINT `fk_inscrita_tarefa`
    	FOREIGN KEY (`idTarefa`)
    	REFERENCES `Prova1`.`Tarefa`(`idTarefa`)
) ENGINE = INNODB;
-- Criando tabela Subtarefa
CREATE TABLE IF NOT EXISTS `Subtarefa`(
    `idTarefa` int NOT NULL,
    `tarefaSuperior` int NOT NULL,
    PRIMARY KEY(`idTarefa`,`tarefaSuperior`),
    CONSTRAINT `fk_tarefaMae`
    	FOREIGN KEY (`idTarefa`)
    	REFERENCES `Prova1`.`Tarefa`(`idTarefa`)
    )ENGINE = INNODB;
-- Criando tabelas relacao servico_responsavel_empresa_pessoa
CREATE TABLE IF NOT EXISTS `Responsavel_servico`(
    `idServico` int NOT NULL,
    `tipoResponsavel`varchar(12),
    PRIMARY KEY(`idServico`,`tipoResponsavel`),
    CONSTRAINT `fk_responsavel_servico`
    	FOREIGN KEY(`idServico`)
    	REFERENCES `Prova1`.`Servico`(`idServico`)
    )ENGINE = INNODB;

CREATE TABLE IF NOT EXISTS `Responsavel_servico_empresa`(
    `idServico` int NOT NULL,
    `cnpj` varchar(16) NOT NULL,
    PRIMARY KEY(`idServico`,`cnpj`),
    CONSTRAINT `fk_responsavel_servico_empresa`
    	FOREIGN KEY (`cnpj`)
    	REFERENCES `Prova1`.`Empresa`(`cnpj`),
    CONSTRAINT `fk_servico_ responsavel_emp`
    	FOREIGN KEY(`idServico`)
    	REFERENCES `Prova1`.`Servico`(`idServico`)
    ) ENGINE = INNODB;

CREATE TABLE IF NOT EXISTS `Responsavel_servico_pessoa`(
    `idServico` int NOT NULL,
    `cpf` varchar(13) NOT NULL,
    PRIMARY KEY(`idServico`,`cpf`),
    CONSTRAINT `fk_responsavel_servico_pessoa`
    	FOREIGN KEY (`cpf`)
    	REFERENCES `Prova1`.`Pessoa`(`cpf`),
    CONSTRAINT `fk_servico_ responsavel_pes`
    	FOREIGN KEY(`idServico`)
    	REFERENCES `Prova1`.`Servico`(`idServico`)
    )ENGINE = INNODB;