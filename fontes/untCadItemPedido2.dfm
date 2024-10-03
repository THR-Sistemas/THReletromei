inherited frmCadItemPedido2: TfrmCadItemPedido2
  Caption = 'frmCadItemPedido2'
  ClientHeight = 644
  ExplicitHeight = 673
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 625
    ExplicitTop = 625
  end
  inherited pnlBotoes: TPanel
    Height = 625
    ExplicitHeight = 625
    inherited PageControl1: TPageControl
      Height = 596
      ExplicitHeight = 596
      inherited tbs1: TTabSheet
        ExplicitHeight = 568
        inherited Panel1: TPanel
          Height = 568
          ExplicitHeight = 568
          inherited btnAdicionar: TJvXPButton
            Enabled = False
          end
          inherited btnEditar: TJvXPButton
            Enabled = False
          end
          inherited btnExcluir: TJvXPButton
            Enabled = False
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitHeight = 568
        inherited Panel2: TPanel
          Height = 568
          ExplicitHeight = 568
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 596
      ExplicitTop = 596
    end
  end
  inherited pnlTrabalho: TPanel
    Height = 625
    ExplicitHeight = 625
    inherited PageControl2: TPageControl
      Height = 625
      ExplicitHeight = 625
      inherited tsIdentificacao: TTabSheet
        ExplicitHeight = 597
        inherited gbCampos: TGroupBox
          Height = 597
          ExplicitHeight = 597
          inherited Label10: TLabel
            Visible = False
          end
          inherited Label8: TLabel
            Visible = False
          end
          inherited Label9: TLabel
            Visible = False
          end
          inherited Label6: TLabel
            Visible = False
          end
          inherited dbDataEntrega: TJvDBDateEdit
            ReadOnly = True
            Color = clBtnFace
          end
          inherited dbQuantidade: TDBEdit
            Color = clBtnFace
            ReadOnly = True
          end
          inherited chkValorManual: TDBCheckBox
            Visible = False
          end
          inherited dbSelecao: TDBComboBox
            Visible = False
          end
          inherited dbPrecoUnitario: TDBEdit
            Visible = False
          end
          inherited dbVlTotal: TDBEdit
            Visible = False
          end
          inherited dbDesenho: TDBEdit
            Color = clBtnFace
          end
          inherited dbMedida: TDBEdit
            Color = clBtnFace
          end
          inherited dbDesconto: TDBEdit
            Visible = False
          end
          inherited DBEdit1: TDBEdit
            Color = clBtnFace
          end
          inherited dbe_CODIGOAUXILIAR: TDBEdit
            Color = clBtnFace
            ReadOnly = True
          end
          inherited dbe_NOMEFANTASIA: TDBEdit
            Color = clBtnFace
            ReadOnly = True
          end
          inherited dbe_CODUNDCONTROLE: TDBEdit
            Color = clBtnFace
            ReadOnly = True
          end
        end
      end
      inherited tbsAcess: TTabSheet
        ExplicitHeight = 597
        inherited JvNetscapeSplitter1: TJvNetscapeSplitter
          Height = 536
          ExplicitHeight = 551
        end
        inherited Panel3: TPanel
          Height = 536
          ExplicitHeight = 0
          inherited cxGrid1: TcxGrid
            Height = 523
            ExplicitHeight = 527
          end
        end
        inherited Panel5: TPanel
          Top = 536
          Height = 61
          Visible = False
          ExplicitTop = 536
          ExplicitHeight = 61
          inherited Panel14: TPanel
            Height = 61
            ExplicitHeight = 597
          end
        end
        inherited Panel6: TPanel
          Height = 536
          ExplicitHeight = 0
          inherited cxGrid2: TcxGrid
            Height = 523
            ExplicitHeight = 493
          end
        end
      end
      inherited tsBarramento: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1100
        ExplicitHeight = 597
        inherited Label27: TLabel
          Width = 1100
        end
        inherited cxGrid3: TcxGrid
          Height = 524
          ExplicitHeight = 524
        end
        inherited Panel4: TPanel
          Top = 537
          Visible = False
          ExplicitTop = 537
          inherited Panel7: TPanel
            Visible = False
            inherited Label31: TLabel
              Width = 1098
            end
          end
        end
      end
      inherited TabSheet3: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1100
        ExplicitHeight = 597
        inherited Panel11: TPanel
          Height = 556
          ExplicitHeight = 556
          inherited JvNetscapeSplitter3: TJvNetscapeSplitter
            Height = 556
            ExplicitHeight = 556
            RestorePos = 350
          end
          inherited JvNetscapeSplitter4: TJvNetscapeSplitter
            Height = 556
            ExplicitHeight = 556
            RestorePos = 352
          end
          inherited pnlObsDigitada: TPanel
            Height = 556
            ExplicitHeight = 556
            inherited JvLabel3: TJvLabel
              Height = 556
            end
            inherited memObsDigitada: TDBMemo
              Height = 556
              ExplicitHeight = 556
            end
          end
          inherited pnlHistorico: TPanel
            Height = 556
            ExplicitHeight = 556
            inherited JvLabel4: TJvLabel
              Height = 556
            end
            inherited memHist: TDBMemo
              Height = 556
              ExplicitHeight = 556
            end
          end
          inherited Panel12: TPanel
            Height = 556
            ExplicitHeight = 556
            inherited JvLabel6: TJvLabel
              Height = 556
            end
            inherited memObsOPCs: TDBMemo
              Height = 556
              ExplicitHeight = 556
            end
          end
        end
        inherited pnlTopHistorico: TPanel
          inherited btnMensagem: TJvXPButton
            Enabled = False
          end
        end
      end
      inherited tsTributos: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1100
        ExplicitHeight = 597
      end
      inherited TabSheet4: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1100
        ExplicitHeight = 597
      end
    end
  end
end
