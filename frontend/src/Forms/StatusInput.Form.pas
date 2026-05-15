unit StatusInput.Form;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Forms, Vcl.Controls, Vcl.StdCtrls, Vcl.Dialogs;

type
  TFrmStatusInput = class(TForm)
    LblTaskTitulo: TLabel;
    LblTaskValor: TLabel;
    LblStatus: TLabel;
    CbxStatus: TComboBox;
    BtnOk: TButton;
    BtnCancelar: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
  private
    FStatusAtual: string;
    FTaskRef: string;
    procedure AplicarStatusAtual;
    procedure AplicarTaskRef;
  public
    property StatusAtual: string read FStatusAtual write FStatusAtual;
    property TaskRef: string read FTaskRef write FTaskRef;
    function StatusSelecionado: string;
  end;

implementation

{$R *.dfm}

procedure TFrmStatusInput.FormCreate(Sender: TObject);
begin
  try
    CbxStatus.Items.Clear;
    CbxStatus.Items.Add('Pendente');
    CbxStatus.Items.Add('Concluida');
    CbxStatus.ItemIndex := 0;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel preparar a tela de status. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TFrmStatusInput.FormShow(Sender: TObject);
begin
  try
    AplicarStatusAtual;
    AplicarTaskRef;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel carregar os dados da tarefa para atualizacao de status. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TFrmStatusInput.AplicarStatusAtual;
var
  Idx: Integer;
begin
  Idx := CbxStatus.Items.IndexOf(FStatusAtual);
  if Idx >= 0 then
    CbxStatus.ItemIndex := Idx;
end;

procedure TFrmStatusInput.AplicarTaskRef;
begin
  LblTaskValor.Caption := FTaskRef;
end;

procedure TFrmStatusInput.BtnOkClick(Sender: TObject);
begin
  try
    if Trim(CbxStatus.Text) = '' then
      raise Exception.Create('Selecione um status.');

    ModalResult := mrOk;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel confirmar o status selecionado. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TFrmStatusInput.StatusSelecionado: string;
begin
  try
    Result := CbxStatus.Text;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel obter o status selecionado. Detalhes: ' + chr(13) + E.Message);
  end;
end;

end.