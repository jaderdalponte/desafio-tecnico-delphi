IF OBJECT_ID('dbo.Tasks', 'U') IS NOT NULL
    DROP TABLE dbo.Tasks;
GO

CREATE TABLE dbo.Tasks
(
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Titulo NVARCHAR(150) NOT NULL,
    Descricao NVARCHAR(500) NULL,
    Prioridade INT NOT NULL,
    Status NVARCHAR(20) NOT NULL,
    DataCriacao DATETIME NOT NULL CONSTRAINT DF_Tasks_DataCriacao DEFAULT(GETDATE()),
    DataConclusao DATETIME NULL
);
GO

INSERT INTO dbo.Tasks (Titulo, Descricao, Prioridade, Status, DataCriacao, DataConclusao)
VALUES
('Levantar requisitos', 'Conferir os pontos do teste tecnico', 3, 'Pendente', GETDATE(), NULL),
('Montar servico REST', 'Criar endpoints de tarefas com Horse', 5, 'Concluida', DATEADD(DAY, -2, GETDATE()), DATEADD(DAY, -1, GETDATE())),
('Ajustar tela VCL', 'Exibir tarefas e estatisticas', 2, 'Pendente', GETDATE(), NULL);
GO