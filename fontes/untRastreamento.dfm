object frmRastreamento: TfrmRastreamento
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Rastreamento de Movimento'
  ClientHeight = 328
  ClientWidth = 682
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object TV: TTreeView
    Left = 0
    Top = 0
    Width = 682
    Height = 328
    Hint = 
      'Seq'#252#234'ncia dos Campos na TreeView:'#13#10#13#10'1 - C'#243'digo do Produto;'#13#10'2 -' +
      ' Nome Fantasia;'#13#10'3 - Quantidade Utilizada;'#13#10'4 - C'#243'd. da Unidade ' +
      'de Controle;'#13#10'5 - Largura;'#13#10'6 - Comprimento;'#13#10'7 - Espessura;'#13#10'8 ' +
      '- Posi'#231#227'o;'#13#10'9 - N'#250'mero do Desenho;'#13#10'10 - Pre'#231'o Cotado;'#13#10'11 - Cus' +
      'to Unit'#225'rio;'#13#10'12 - Custo M'#233'dio;'
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    HotTrack = True
    Indent = 35
    ParentFont = False
    ParentShowHint = False
    ReadOnly = True
    RightClickSelect = True
    RowSelect = True
    ShowHint = True
    TabOrder = 0
    TabStop = False
    ToolTips = False
  end
end
