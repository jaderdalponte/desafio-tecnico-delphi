unit Task.Repository;

interface

uses
  System.SysUtils, System.Variants, System.Generics.Collections,
  Winapi.ActiveX, Data.DB, Data.Win.ADODB,
  Task.Model, Task.Stats, Task.Repository.Intf;

type
  TTaskRepository = class(TInterfacedObject, ITaskRepository)
  private
    function CreateConnection: TADOConnection;
  public
    function Listar: TObjectList<TTask>;
    function Inserir(ATask: TTask): Integer;
    procedure AtualizarStatus(AId: Integer; const AStatus: string);
    procedure Excluir(AId: Integer);
    function BuscarEstatisticas: TTaskStats;
  end;

implementation

uses
  Connection.Factory;

function TTaskRepository.CreateConnection: TADOConnection;
begin
  try
    Result := TConnectionFactory.GetConnection;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel criar a conexao com o banco de dados. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TTaskRepository.Listar: TObjectList<TTask>;
var
  Conn: TADOConnection;
  Q: TADOQuery;
  LTask: TTask;
begin
  CoInitialize(nil);
  try
    Result := TObjectList<TTask>.Create(True);
    try
      Conn := CreateConnection;
      Q := TADOQuery.Create(nil);
      try
        Q.Connection := Conn;
        Q.SQL.Text :=
          'SELECT Id, Titulo, Descricao, Prioridade, Status, DataCriacao, DataConclusao ' +
          'FROM dbo.Tasks ' +
          'ORDER BY Id';
        Q.Open;

        while not Q.Eof do
        begin
          LTask := TTask.Create;
          LTask.Id := Q.FieldByName('Id').AsInteger;
          LTask.Titulo := Q.FieldByName('Titulo').AsString;
          LTask.Descricao := Q.FieldByName('Descricao').AsString;
          LTask.Prioridade := Q.FieldByName('Prioridade').AsInteger;
          LTask.Status := Q.FieldByName('Status').AsString;
          LTask.DataCriacao := Q.FieldByName('DataCriacao').AsDateTime;

          if not Q.FieldByName('DataConclusao').IsNull then
            LTask.DataConclusao := Q.FieldByName('DataConclusao').AsDateTime
          else
            LTask.DataConclusao := 0;

          Result.Add(LTask);
          Q.Next;
        end;
      finally
        Q.Free;
        Conn.Free;
      end;
    except
      on E: Exception do
      begin
        Result.Free;
        raise Exception.Create('Nao foi possivel listar as tarefas. Detalhes: ' + chr(13) + E.Message);
      end;
    end;
  finally
    CoUninitialize;
  end;
end;

function TTaskRepository.Inserir(ATask: TTask): Integer;
var
  Conn: TADOConnection;
  Q: TADOQuery;
begin
  CoInitialize(nil);
  try
    try
      Conn := CreateConnection;
      Q := TADOQuery.Create(nil);
      try
        Q.Connection := Conn;
        Q.SQL.Text :=
          'INSERT INTO dbo.Tasks (Titulo, Descricao, Prioridade, Status, DataCriacao, DataConclusao) ' +
          'VALUES (:Titulo, :Descricao, :Prioridade, :Status, GETDATE(), :DataConclusao); ' +
          'SELECT CAST(SCOPE_IDENTITY() AS INT) AS Id;';
        Q.Parameters.ParamByName('Titulo').Value := ATask.Titulo;
        Q.Parameters.ParamByName('Descricao').Value := ATask.Descricao;
        Q.Parameters.ParamByName('Prioridade').Value := ATask.Prioridade;
        Q.Parameters.ParamByName('Status').Value := ATask.Status;

        if SameText(ATask.Status, 'Concluida') then
          Q.Parameters.ParamByName('DataConclusao').Value := Now
        else
          Q.Parameters.ParamByName('DataConclusao').Value := Null;

        Q.Open;
        Result := Q.FieldByName('Id').AsInteger;
      finally
        Q.Free;
        Conn.Free;
      end;
    except
      on E: Exception do
        raise Exception.Create('Nao foi possivel inserir a tarefa. Detalhes: ' + chr(13) + E.Message);
    end;
  finally
    CoUninitialize;
  end;
end;

procedure TTaskRepository.AtualizarStatus(AId: Integer; const AStatus: string);
var
  Conn: TADOConnection;
  Q: TADOQuery;
begin
  CoInitialize(nil);
  try
    try
      Conn := CreateConnection;
      Q := TADOQuery.Create(nil);
      try
        Q.Connection := Conn;
        Q.SQL.Add('UPDATE dbo.Tasks SET Status = :Status ');
        if SameText(AStatus, 'Concluida') then
          Q.SQL.Add(' ,DataConclusao = GETDATE()')
        else if SameText(AStatus, 'Pendente') then
          Q.SQL.Add(' ,DataConclusao = NULL');

        Q.SQL.Add('WHERE Id = :Id');

        Q.Parameters.ParamByName('Id').Value := AId;
        Q.Parameters.ParamByName('Status').Value := AStatus;
        Q.ExecSQL;

        if Q.RowsAffected = 0 then
          raise Exception.Create('Nenhuma tarefa foi encontrada para o Id informado.');
      finally
        Q.Free;
        Conn.Free;
      end;
    except
      on E: Exception do
        raise Exception.Create('Nao foi possivel atualizar o status da tarefa. Detalhes: ' + chr(13) + E.Message);
    end;
  finally
    CoUninitialize;
  end;
end;

procedure TTaskRepository.Excluir(AId: Integer);
var
  Conn: TADOConnection;
  Q: TADOQuery;
begin
  CoInitialize(nil);
  try
    try
      Conn := CreateConnection;
      Q := TADOQuery.Create(nil);
      try
        Q.Connection := Conn;
        Q.SQL.Text := 'DELETE FROM dbo.Tasks WHERE Id = :Id';
        Q.Parameters.ParamByName('Id').Value := AId;
        Q.ExecSQL;

        if Q.RowsAffected = 0 then
          raise Exception.Create('Nenhuma tarefa foi encontrada para o Id informado.');
      finally
        Q.Free;
        Conn.Free;
      end;
    except
      on E: Exception do
        raise Exception.Create('Nao foi possivel remover a tarefa. Detalhes: ' + chr(13) + E.Message);
    end;
  finally
    CoUninitialize;
  end;
end;

function TTaskRepository.BuscarEstatisticas: TTaskStats;
var
  Conn: TADOConnection;
  Q: TADOQuery;
begin
  CoInitialize(nil);
  try
    try
      Conn := CreateConnection;
      Q := TADOQuery.Create(nil);
      try
        Q.Connection := Conn;
        Q.SQL.Text :=
          'SELECT ' +
          ' (SELECT COUNT(*) FROM dbo.Tasks) AS TotalTarefas, ' +
          ' (SELECT AVG(CAST(Prioridade AS FLOAT)) FROM dbo.Tasks WHERE Status = ''Pendente'') AS MediaPrioridadePendentes, ' +
          ' (SELECT COUNT(*) FROM dbo.Tasks WHERE Status = ''Concluida'' AND DataConclusao >= DATEADD(DAY, -7, GETDATE())) AS ConcluidasUltimos7Dias';
        Q.Open;

        Result.TotalTarefas := Q.FieldByName('TotalTarefas').AsInteger;

        if Q.FieldByName('MediaPrioridadePendentes').IsNull then
          Result.MediaPrioridadePendentes := 0
        else
          Result.MediaPrioridadePendentes := Q.FieldByName('MediaPrioridadePendentes').AsFloat;

        Result.ConcluidasUltimos7Dias := Q.FieldByName('ConcluidasUltimos7Dias').AsInteger;
      finally
        Q.Free;
        Conn.Free;
      end;
    except
      on E: Exception do
        raise Exception.Create('Nao foi possivel buscar as estatisticas. Detalhes: ' + chr(13) + E.Message);
    end;
  finally
    CoUninitialize;
  end;
end;

end.