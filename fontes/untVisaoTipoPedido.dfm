inherited frmVisaoTipoPedido: TfrmVisaoTipoPedido
  Caption = 'Vis'#227'o de Tipo de Pedido'
  ClientHeight = 404
  ClientWidth = 744
  ExplicitWidth = 760
  ExplicitHeight = 442
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 381
    Width = 744
    ExplicitTop = -23
    ExplicitWidth = 710
  end
  inherited pnlBotoes: TPanel
    Height = 381
    inherited pnlMovimento: TPanel
      Top = 352
    end
    inherited Panel1: TPanel
      Top = 323
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 323
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 288
        inherited Panel2: TPanel
          Height = 295
          inherited btnFiltrar: TJvXPButton
            Top = 188
            ExplicitTop = 188
          end
          inherited JvXPButton1: TJvXPButton
            Top = 229
            ExplicitTop = 229
          end
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 628
    Height = 381
    ExplicitWidth = 594
    inherited cxGrid1: TcxGrid
      Width = 628
      Height = 350
      ExplicitWidth = 594
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmTipoPedido.dtsTipoPedido
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
        end
        object cxGrid1DBTableView1IDTIPOPEDIDO: TcxGridDBColumn
          DataBinding.FieldName = 'IDTIPOPEDIDO'
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 628
      ExplicitWidth = 594
    end
  end
end
