inherited frmVisaoRevisaoOrcamento: TfrmVisaoRevisaoOrcamento
  Caption = 'Vis'#227'o de Revis'#227'o de Or'#231'amento'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlBotoes: TPanel
    inherited PageControl1: TPageControl
      inherited tbs1: TTabSheet
        inherited Panel2: TPanel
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
    inherited cxGrid1: TcxGrid
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmRevisaoOrcamento.dtsRevisaoOrcamento
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
          Width = 50
        end
        object cxGrid1DBTableView1IDREVISAOORCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'IDREVISAOORCAMENTO'
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
      end
    end
  end
end
