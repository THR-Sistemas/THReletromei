inherited frmCadEstruturaVenda: TfrmCadEstruturaVenda
  Caption = 'Cadastro de Estrutura de Venda'
  ClientHeight = 366
  ClientWidth = 700
  OnActivate = FormActivate
  ExplicitWidth = 706
  ExplicitHeight = 394
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 347
    Width = 700
    ExplicitTop = 347
    ExplicitWidth = 700
  end
  inherited pnlBotoes: TPanel
    Height = 347
    ExplicitHeight = 347
    inherited PageControl1: TPageControl
      Height = 318
      ExplicitHeight = 318
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 290
        inherited Panel1: TPanel
          Height = 290
          ExplicitHeight = 290
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 290
        inherited Panel2: TPanel
          Height = 290
          ExplicitHeight = 290
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 318
      ExplicitTop = 318
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 584
    Height = 347
    ExplicitWidth = 584
    ExplicitHeight = 347
    object Label3: TLabel
      Left = 16
      Top = 24
      Width = 41
      Height = 13
      Caption = 'Coligada'
      FocusControl = edtColigada
    end
    object Label4: TLabel
      Left = 72
      Top = 24
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
      FocusControl = edtCodigo
    end
    object Label5: TLabel
      Left = 288
      Top = 24
      Width = 71
      Height = 13
      Caption = 'Nome Fantasia'
      FocusControl = edtFantasia
    end
    object Label6: TLabel
      Left = 16
      Top = 64
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
      FocusControl = edtDescricaoPrd
    end
    object Label7: TLabel
      Left = 16
      Top = 112
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
      FocusControl = edtDescricao
    end
    object Label8: TLabel
      Left = 16
      Top = 152
      Width = 24
      Height = 13
      Caption = 'Valor'
      FocusControl = edtValor
    end
    object Label9: TLabel
      Left = 128
      Top = 152
      Width = 56
      Height = 13
      Caption = 'Quantidade'
      FocusControl = edtQtde
    end
    object Label10: TLabel
      Left = 240
      Top = 152
      Width = 24
      Height = 13
      Caption = 'Total'
      FocusControl = edtTotal
    end
    object labVinculado: TLabel
      Left = 16
      Top = 200
      Width = 86
      Height = 13
      Caption = 'Produto Vinculado'
      FocusControl = dbeVinculado
      Visible = False
    end
    object edtColigada: TDBEdit
      Left = 16
      Top = 40
      Width = 41
      Height = 21
      CharCase = ecUpperCase
      Color = clSilver
      DataField = 'codcoligada'
      DataSource = dmEstruturaVenda.dtsProduto
      ReadOnly = True
      TabOrder = 0
    end
    object edtCodigo: TDBEdit
      Left = 72
      Top = 40
      Width = 201
      Height = 21
      CharCase = ecUpperCase
      Color = clSilver
      DataField = 'CODIGOPRD'
      DataSource = dmEstruturaVenda.dtsProduto
      ReadOnly = True
      TabOrder = 1
    end
    object edtFantasia: TDBEdit
      Left = 288
      Top = 40
      Width = 264
      Height = 21
      Color = clSilver
      DataField = 'NOMEFANTASIA'
      DataSource = dmEstruturaVenda.dtsProduto
      ReadOnly = True
      TabOrder = 2
    end
    object edtDescricaoPrd: TDBEdit
      Left = 16
      Top = 80
      Width = 537
      Height = 21
      Color = clSilver
      DataField = 'DESCRICAO'
      DataSource = dmEstruturaVenda.dtsProduto
      ReadOnly = True
      TabOrder = 3
    end
    object edtDescricao: TDBEdit
      Left = 16
      Top = 128
      Width = 537
      Height = 21
      CharCase = ecUpperCase
      DataField = 'descricao'
      DataSource = dmEstruturaVenda.dtsEstruturaVenda
      TabOrder = 4
    end
    object edtValor: TDBEdit
      Left = 16
      Top = 168
      Width = 97
      Height = 21
      DataField = 'valor'
      DataSource = dmEstruturaVenda.dtsEstruturaVenda
      TabOrder = 5
    end
    object edtQtde: TDBEdit
      Left = 128
      Top = 168
      Width = 97
      Height = 21
      DataField = 'qtde'
      DataSource = dmEstruturaVenda.dtsEstruturaVenda
      TabOrder = 6
    end
    object edtTotal: TDBEdit
      Left = 240
      Top = 168
      Width = 97
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Total'
      DataSource = dmEstruturaVenda.dtsEstruturaVenda
      ReadOnly = True
      TabOrder = 7
    end
    object dbeVinculado: TDBEdit
      Left = 16
      Top = 216
      Width = 537
      Height = 21
      DataField = 'DESCRICAOVINCULADO'
      DataSource = dmEstruturaVenda.dtsEstruturaVenda
      ReadOnly = True
      TabOrder = 8
      Visible = False
    end
  end
end
