unit Connection.Factory;

interface

uses
  Data.Win.ADODB, System.SysUtils;

type
  TConnectionFactory = class
  public
    class function GetConnection: TADOConnection;
  end;

implementation

class function TConnectionFactory.GetConnection: TADOConnection;
begin
  Result := TADOConnection.Create(nil);
  try
    Result.LoginPrompt := False;
    Result.ConnectionString :=
      'Provider=MSOLEDBSQL;' +
      'Data Source=(localdb)\MSSQLLocalDB;' +
      'Initial Catalog=ProjetoTarefas;' +
      'Integrated Security=SSPI;';
    Result.Connected := True;
  except
    on E: Exception do
    begin
      Result.Free;
      raise Exception.Create('Nao foi possivel conectar ao banco de dados. Detalhes: ' + chr(13) + E.Message);
    end;
  end;
end;

end.