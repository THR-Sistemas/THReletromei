inherited frmCadItemSubPedido: TfrmCadItemSubPedido
  Caption = 'frmCadItemSubPedido'
  ClientHeight = 260
  ClientWidth = 646
  ExplicitWidth = 652
  ExplicitHeight = 289
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 241
    Width = 646
    ExplicitTop = 241
    ExplicitWidth = 646
  end
  inherited pnlBotoes: TPanel
    Height = 241
    ExplicitHeight = 241
    inherited PageControl1: TPageControl
      Height = 212
      ExplicitHeight = 212
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 184
        inherited Panel1: TPanel
          Height = 184
          ExplicitHeight = 184
          inherited btnAtualizar: TJvXPButton
            Enabled = False
            Visible = False
          end
          inherited btSair: TJvXPButton
            Top = 144
            ExplicitTop = 144
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 184
        inherited Panel2: TPanel
          Height = 184
          ExplicitHeight = 184
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 212
      ExplicitTop = 212
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 530
    Height = 241
    ExplicitWidth = 530
    ExplicitHeight = 241
    object cxPageControl1: TcxPageControl
      Left = 0
      Top = 0
      Width = 530
      Height = 241
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsPadroes
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 234
      ClientRectLeft = 3
      ClientRectRight = 523
      ClientRectTop = 27
      object tsPadroes: TcxTabSheet
        Caption = 'Acess'#243'rios - Padr'#245'es'
        ImageIndex = 0
        ExplicitLeft = 0
        ExplicitTop = 31
        object Label3: TLabel
          Left = 10
          Top = 7
          Width = 37
          Height = 13
          Caption = 'Produto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label4: TLabel
          Left = 10
          Top = 47
          Width = 62
          Height = 13
          Caption = 'Valor Original'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label5: TLabel
          Left = 178
          Top = 47
          Width = 26
          Height = 13
          Caption = 'Qtde.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label6: TLabel
          Left = 346
          Top = 47
          Width = 24
          Height = 13
          Caption = 'Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object dbe_CODIGOAUXILIAR: TDBEdit
          Left = 10
          Top = 20
          Width = 127
          Height = 21
          Hint = 'C'#243'digo Auxiliar'
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'CODIGOAUXILIAR'
          DataSource = dmPedido.dtsCRMESTRUVENDAPRODUTOS
          TabOrder = 0
          OnExit = dbe_CODIGOAUXILIARExit
        end
        object dbe_NOMEFANTASIA: TDBEdit
          Left = 143
          Top = 20
          Width = 365
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOMEFANTASIA'
          DataSource = dmPedido.dtsCRMESTRUVENDAPRODUTOS
          TabOrder = 1
          OnExit = dbe_CODIGOAUXILIARExit
        end
        object txtVALOR: TDBEdit
          Left = 10
          Top = 60
          Width = 162
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'VALORORIGINAL'
          DataSource = dmPedido.dtsCRMESTRUVENDAPRODUTOS
          Enabled = False
          TabOrder = 2
        end
        object txtQTDE: TDBEdit
          Left = 178
          Top = 60
          Width = 162
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'QTDE'
          DataSource = dmPedido.dtsCRMESTRUVENDAPRODUTOS
          TabOrder = 3
        end
        object txtTOTAL: TDBEdit
          Left = 346
          Top = 60
          Width = 162
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'TOTALITEM'
          DataSource = dmPedido.dtsCRMESTRUVENDAPRODUTOS
          Enabled = False
          TabOrder = 4
        end
      end
      object tsExtras: TcxTabSheet
        Caption = 'Acess'#243'rios - Extras'
        ImageIndex = 1
        object Label26: TLabel
          Left = 10
          Top = 7
          Width = 46
          Height = 13
          Caption = 'Descri'#231#227'o'
        end
        object Label7: TLabel
          Left = 10
          Top = 47
          Width = 62
          Height = 13
          Caption = 'Valor Original'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label8: TLabel
          Left = 178
          Top = 47
          Width = 26
          Height = 13
          Caption = 'Qtde.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label9: TLabel
          Left = 346
          Top = 47
          Width = 92
          Height = 13
          Caption = 'Total (C/ desconto)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object edtDescri: TDBEdit
          Left = 10
          Top = 20
          Width = 498
          Height = 21
          DataField = 'Descricao'
          DataSource = dmPedido.dtsExtra
          TabOrder = 0
        end
        object cxDBTextEdit2: TcxDBTextEdit
          Left = 178
          Top = 60
          DataBinding.DataField = 'qtde'
          DataBinding.DataSource = dmPedido.dtsExtra
          TabOrder = 2
          Width = 162
        end
        object cxDBTextEdit3: TcxDBTextEdit
          Left = 346
          Top = 60
          DataBinding.DataField = 'TOTALITEM'
          DataBinding.DataSource = dmPedido.dtsExtra
          Enabled = False
          TabOrder = 3
          Width = 162
        end
        object cxDBTextEdit1: TcxDBTextEdit
          Left = 10
          Top = 60
          DataBinding.DataField = 'VALORORIGINAL'
          DataBinding.DataSource = dmPedido.dtsExtra
          TabOrder = 1
          Width = 162
        end
      end
      object tsBarramentos: TcxTabSheet
        Caption = 'Barramentos'
        ImageIndex = 2
        object Label10: TLabel
          Left = 10
          Top = 7
          Width = 46
          Height = 13
          Caption = 'Descri'#231#227'o'
        end
        object Label11: TLabel
          Left = 10
          Top = 47
          Width = 62
          Height = 13
          Caption = 'Valor Original'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label12: TLabel
          Left = 178
          Top = 47
          Width = 26
          Height = 13
          Caption = 'Qtde.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label13: TLabel
          Left = 346
          Top = 47
          Width = 92
          Height = 13
          Caption = 'Total (C/ desconto)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object DBEdit1: TDBEdit
          Left = 10
          Top = 20
          Width = 498
          Height = 21
          DataField = 'descricao'
          DataSource = dmPedido.dtsBarramentos
          TabOrder = 0
        end
        object cxDBTextEdit4: TcxDBTextEdit
          Left = 10
          Top = 60
          DataBinding.DataField = 'VALORORIGINAL'
          DataBinding.DataSource = dmPedido.dtsBarramentos
          TabOrder = 1
          Width = 162
        end
        object cxDBTextEdit5: TcxDBTextEdit
          Left = 178
          Top = 60
          DataBinding.DataField = 'qtde'
          DataBinding.DataSource = dmPedido.dtsBarramentos
          TabOrder = 2
          Width = 162
        end
        object cxDBTextEdit6: TcxDBTextEdit
          Left = 346
          Top = 60
          DataBinding.DataField = 'TOTALITEM'
          DataBinding.DataSource = dmPedido.dtsBarramentos
          Enabled = False
          TabOrder = 3
          Width = 162
        end
      end
    end
  end
end
