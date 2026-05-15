unit Task.Service.Intf;

interface

uses
  System.JSON;

type
  ITaskService = interface
    ['{E56EE4CC-57AA-4242-88CD-19B4A2D6E8A8}']
    function Listar: TJSONArray;
    function Inserir(const ABody: string): Integer;
    procedure AtualizarStatus(AId: Integer; const ABody: string);
    procedure Excluir(AId: Integer);
    function Estatisticas: TJSONObject;
  end;

implementation

end.