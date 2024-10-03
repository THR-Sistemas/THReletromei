inherited frmVisaoTipoAcao: TfrmVisaoTipoAcao
  Caption = 'CRM - Vis'#227'o de Tipo de A'#231#227'o'
  ClientHeight = 398
  ClientWidth = 709
  ExplicitWidth = 725
  ExplicitHeight = 437
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 375
    Width = 709
    ExplicitTop = 375
    ExplicitWidth = 709
  end
  inherited pnlBotoes: TPanel
    Height = 375
    ExplicitHeight = 375
    inherited pnlMovimento: TPanel
      Top = 346
      ExplicitTop = 346
    end
    inherited Panel1: TPanel
      Top = 317
      ExplicitTop = 317
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 317
      ExplicitHeight = 317
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 289
        inherited Panel2: TPanel
          Height = 289
          ExplicitHeight = 289
          inherited btnFiltrar: TJvXPButton
            Top = 230
            ExplicitTop = 230
          end
          inherited JvXPButton1: TJvXPButton
            Top = 188
            ExplicitTop = 188
          end
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 593
    Height = 375
    ExplicitWidth = 593
    ExplicitHeight = 375
    inherited cxGrid1: TcxGrid
      Width = 593
      Height = 344
      ExplicitWidth = 593
      ExplicitHeight = 344
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = DmTipoAcao.DsTipoAcao
        object cxGrid1DBTableView1IDTIPOACAO: TcxGridDBColumn
          DataBinding.FieldName = 'IDTIPOACAO'
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
        object cxGrid1DBTableView1IDSCRIPTTM: TcxGridDBColumn
          DataBinding.FieldName = 'IDSCRIPTTM'
        end
        object cxGrid1DBTableView1SCRIPTTM: TcxGridDBColumn
          DataBinding.FieldName = 'SCRIPTTM'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 593
      ExplicitWidth = 593
    end
  end
end
