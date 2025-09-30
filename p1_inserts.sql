-- Inicializando a insercao de dados
-- inserindo valores em empresa
INSERT INTO `Empresa`(`cnpj`,`nomeEmpresa`) VALUES
	('111111111','Saytama'),
    ('222222222','naruto'),
    ('333333333','Festas e Mais'),
    ('444444444','Socorro'),
    ('555555555','Esforco'),
    ('666666666','Astroghafic'),
    ('777777777','Software'),
    ('888888888','Engenharias'),
    ('999999999','Pretadora de Servico');

INSERT INTO `Organizadora`(`cnpj`) VALUES
	('111111111'),
    ('444444444');
INSERT INTO `Promotora`(`cnpj`) VALUES
	('222222222'),
    ('444444444');
INSERT INTO `PrestadoraServico`(`cnpj`) VALUES
	('333333333'),
    ('444444444'),
    ('999999999');
INSERT INTO `Patrocinadora`(`cnpj`,`estado`,`dtPrevista`,`valorPatrocinio`) VALUES
	('444444444','previsto','2025-10-26',1000.0),
    ('555555555','previsto','2025-12-15',15000.0),
    ('666666666','liberado','2025-02-26',14684.6),
    ('777777777','liberado','2025-03-10',5000.50),
    ('888888888','liberado','2025-08-16',2.0);

-- Inserindo em Pessoa
-- obs: tanto em pessoa, quanto em empresa inserir um valor de tamnaho menor que o real para as chaves, visto o tempo de prova
INSERT INTO `Pessoa`(`cpf`,`numeroInscricao`,`nomePessoa`,`tipo`) VALUES
	('1','11','Jose','estudante'),
    ('2','22','Lorenzo','profissional'),
    ('3','33','Leticia','estudante'),
    ('4','44','Debora','profissional'),
    ('5','55','Ben Tenisson','estudante');

-- inserindo dados em tarefa
INSERT INTO `Tarefa`(`idTarefa`,`descricao`,`pessoaResponsavel`) VALUES
	('1','Carregar utensilios','1'),
    ('2','Morfar','2'),
    ('3','Proteger a galaxia','3'),
    ('4','Into to the vrains','3'),
    ('5','Dormir','4');

-- inserindo dados em Servico
INSERT INTO `Servico`(`idServico`,`descricao`,`dtTermino`, `custo`,`estado`) VALUES
	('1','Servico militar obrigatorio','2025-8-21', 300.0, 'previsto'),
    ('2','Servico de apoio','2025-8-20', 200.0,'contratado'),
    ('3','Servico Bracal','2025-8-19', 400.00,'executado'),
    ('4','Servico de morfagem','2025-8-18',1000.0,'pago'),
    ('5','Servico independente','2025-8-17',568.00,'previsto'),
    ('6','servico terminado','2025-7-17',508.00,'executado');

-- Inserindo em Pessoa_associada_empresa
INSERT INTO `Pessoa_associada_empresa`(`cnpj`,`cpf`) VALUES
	('222222222','1'),
    ('222222222','2'),
    ('333333333','3'),
    ('666666666','3'),
    ('777777777','4');
-- Inserindo dados de Pessoa_inscreve_tarefa
INSERT INTO `Pessoa_inscreve_tarefa`(`cpf`,`idTarefa`) VALUES
	('5','1'),
    ('5','2'),
    ('4','3'),
    ('3','4'),
    ('1','4');
-- inserindo Subtarefas
INSERT INTO `Subtarefa`(`idTarefa`,`tarefaSuperior`) VALUES
	('5','2'),
    ('4','2'),
    ('3','1'),
    ('2','1'),
    ('2','3');
-- criando inserts dos responsaveis servico
INSERT INTO `Responsavel_servico`(`idServico`,`tipoResponsavel`) VALUES
	('1','pessoa'),
    ('2','pessoa'),
    ('3','pessoa'),
    ('4','empresa'),
    ('5','empresa'),
    ('6','empresa');

INSERT INTO `Responsavel_servico_empresa`(`idServico`,`cnpj`) VALUES
	('4','333333333'),
    ('5','444444444'),
    ('6','999999999');

INSERT INTO `Responsavel_servico_pessoa`(`idServico`,`cpf`) VALUES
	('1','1'),
    ('2','4'),
    ('3','5');