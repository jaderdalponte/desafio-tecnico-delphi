object FrmStatusInput: TFrmStatusInput
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Atualizar Status'
  ClientHeight = 180
  ClientWidth = 420
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object LblTaskTitulo: TLabel
    Left = 16
    Top = 16
    Width = 91
    Height = 15
    Caption = 'Task selecionada:'
  end
  object LblTaskValor: TLabel
    Left = 16
    Top = 36
    Width = 385
    Height = 33
    AutoSize = False
    WordWrap = True
  end
  object LblStatus: TLabel
    Left = 16
    Top = 88
    Width = 32
    Height = 15
    Caption = 'Status'
  end
  object CbxStatus: TComboBox
    Left = 16
    Top = 108
    Width = 385
    Height = 23
    Style = csDropDownList
    TabOrder = 0
  end
  object BtnOk: TButton
    Left = 246
    Top = 144
    Width = 75
    Height = 28
    Caption = 'OK'
    TabOrder = 1
    OnClick = BtnOkClick
  end
  object BtnCancelar: TButton
    Left = 330
    Top = 144
    Width = 75
    Height = 28
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
end
