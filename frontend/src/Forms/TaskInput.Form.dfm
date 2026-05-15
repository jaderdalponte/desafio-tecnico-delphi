object FrmTaskInput: TFrmTaskInput
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Nova Tarefa'
  ClientHeight = 260
  ClientWidth = 420
  OnCreate = FormCreate
  Position = poScreenCenter
  object LblTitulo: TLabel
    Left = 16
    Top = 16
    Width = 33
    Height = 15
    Caption = 'Titulo'
  end
  object LblDescricao: TLabel
    Left = 16
    Top = 64
    Width = 55
    Height = 15
    Caption = 'Descricao'
  end
  object LblPrioridade: TLabel
    Left = 16
    Top = 160
    Width = 56
    Height = 15
    Caption = 'Prioridade'
  end
  object LblStatus: TLabel
    Left = 144
    Top = 160
    Width = 33
    Height = 15
    Caption = 'Status'
  end
  object EdtTitulo: TEdit
    Left = 16
    Top = 32
    Width = 385
    Height = 23
    TabOrder = 0
  end
  object MemoDescricao: TMemo
    Left = 16
    Top = 80
    Width = 385
    Height = 65
    TabOrder = 1
  end
  object SpnPrioridade: TSpinEdit
    Left = 16
    Top = 176
    Width = 105
    Height = 24
    TabOrder = 2
  end
  object CbxStatus: TComboBox
    Left = 144
    Top = 176
    Width = 145
    Height = 23
    Style = csDropDownList
    TabOrder = 3
  end
  object BtnOk: TButton
    Left = 224
    Top = 216
    Width = 85
    Height = 30
    Caption = 'OK'
    TabOrder = 4
    OnClick = BtnOkClick
  end
  object BtnCancelar: TButton
    Left = 316
    Top = 216
    Width = 85
    Height = 30
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 5
  end
end