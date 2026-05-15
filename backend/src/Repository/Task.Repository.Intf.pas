unit Task.Repository.Intf;

interface

uses
  System.Generics.Collections, Task.Model, Task.Stats;

type
  ITaskRepository = interface
    ['{6E623995-55C4-4980-8798-1F4EB7B560A2}']
    function Listar: TObjectList<TTask>;
    function Inserir(ATask: TTask): Integer;
    procedure AtualizarStatus(AId: Integer; const AStatus: string);
    procedure Excluir(AId: Integer);
    function BuscarEstatisticas: TTaskStats;
  end;

implementation

end.