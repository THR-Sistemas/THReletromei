inherited frmTelaGeralModalBloqueioPedido: TfrmTelaGeralModalBloqueioPedido
  Caption = 'Motivo do Bloqueio do Pedido'
  ClientHeight = 202
  ClientWidth = 779
  OnShow = FormShow
  ExplicitWidth = 785
  ExplicitHeight = 230
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 183
    Width = 779
    ExplicitTop = 183
    ExplicitWidth = 779
  end
  inherited pnlBotoes: TPanel
    Top = 142
    Width = 779
    ExplicitTop = 142
    ExplicitWidth = 779
    inherited btOK: TJvXPButton
      OnClick = btOKClick
    end
  end
  inherited pnlPrincipal: TPanel
    Width = 779
    Height = 142
    ExplicitWidth = 779
    ExplicitHeight = 142
    object Panel1: TPanel
      Left = 627
      Top = 1
      Width = 151
      Height = 140
      Align = alRight
      BevelInner = bvLowered
      TabOrder = 1
      object GroupBox1: TGroupBox
        Left = 2
        Top = 2
        Width = 147
        Height = 136
        Align = alClient
        TabOrder = 0
        object lbl1: TLabel
          Left = 8
          Top = 16
          Width = 118
          Height = 13
          Caption = 'Usu'#225'rio Desbloqueio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl2: TLabel
          Left = 8
          Top = 56
          Width = 102
          Height = 13
          Caption = 'Data Desbloqueio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dbUsuario: TDBText
          Left = 8
          Top = 32
          Width = 73
          Height = 16
          AutoSize = True
          DataSource = dmTelaGeralModalBloqueioPedido.dtsMotivoBloqueio
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dbData: TDBText
          Left = 8
          Top = 72
          Width = 52
          Height = 16
          AutoSize = True
          DataSource = dmTelaGeralModalBloqueioPedido.dtsMotivoBloqueio
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
    object dbMotivoBloqueio: TDBMemo
      Left = 1
      Top = 1
      Width = 626
      Height = 140
      Align = alClient
      DataSource = dmTelaGeralModalBloqueioPedido.dtsMotivoBloqueio
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 0
    end
  end
end
