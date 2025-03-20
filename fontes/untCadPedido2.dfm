inherited frmCadPedido2: TfrmCadPedido2
  ClientHeight = 715
  ClientWidth = 1361
  ExplicitLeft = -149
  ExplicitWidth = 1367
  ExplicitHeight = 744
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 696
    Width = 1361
    ExplicitTop = 696
    ExplicitWidth = 1361
  end
  inherited pnlBotoes: TPanel
    Height = 696
    ExplicitHeight = 696
    inherited PageControl1: TPageControl
      Height = 667
      ActivePage = tbs2
      ExplicitHeight = 667
      inherited tbs1: TTabSheet
        ExplicitHeight = 639
        inherited Panel1: TPanel
          Height = 639
          ExplicitHeight = 639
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
        ExplicitHeight = 639
        inherited Panel2: TPanel
          Height = 639
          ExplicitHeight = 639
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 667
      ExplicitTop = 667
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1245
    Height = 696
    ExplicitWidth = 1245
    ExplicitHeight = 696
    inherited JvNetscapeSplitter1: TJvNetscapeSplitter
      Top = 396
      Width = 1245
      ExplicitLeft = 21
      ExplicitTop = 245
      ExplicitWidth = 1232
    end
    inherited PageControl2: TPageControl
      Width = 1245
      Height = 396
      ExplicitWidth = 1245
      ExplicitHeight = 396
      inherited tsIdentificacao: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited pMovimento: TPanel
          Width = 1237
          Height = 368
          ExplicitWidth = 1237
          ExplicitHeight = 368
          inherited Label24: TLabel
            Visible = False
          end
          inherited Label4: TLabel
            Left = 311
            Top = 8
            ExplicitLeft = 311
            ExplicitTop = 8
          end
          inherited Label5: TLabel
            Left = 531
            ExplicitLeft = 531
          end
          inherited Label6: TLabel
            Left = 120
            ExplicitLeft = 120
          end
          inherited Label7: TLabel
            Left = 412
            ExplicitLeft = 412
          end
          inherited Label8: TLabel
            Left = 431
            Top = 8
            ExplicitLeft = 431
            ExplicitTop = 8
          end
          inherited Label12: TLabel
            Left = 214
            Top = 231
            ExplicitLeft = 214
            ExplicitTop = 231
          end
          inherited Label13: TLabel
            Left = 620
            Top = 231
            Visible = False
            ExplicitLeft = 620
            ExplicitTop = 231
          end
          inherited Label14: TLabel
            Left = 762
            ExplicitLeft = 762
          end
          inherited Label15: TLabel
            Left = 240
            Top = 245
            ExplicitLeft = 240
            ExplicitTop = 245
          end
          inherited Label16: TLabel
            Visible = False
          end
          inherited Label17: TLabel
            Visible = False
          end
          inherited Label18: TLabel
            Left = 675
            Top = 235
            ExplicitLeft = 675
            ExplicitTop = 235
          end
          inherited lblMotivo: TLabel
            Left = 655
            Top = 239
            ExplicitLeft = 655
            ExplicitTop = 239
          end
          inherited Label25: TLabel
            Left = 647
            Top = 245
            Visible = False
            ExplicitLeft = 647
            ExplicitTop = 245
          end
          inherited Label20: TLabel
            Left = 724
            Top = 151
            Visible = False
            ExplicitLeft = 724
            ExplicitTop = 151
          end
          object lblNumMov: TLabel [23]
            Left = 607
            Top = 51
            Width = 67
            Height = 13
            Caption = 'N'#176' Movimento'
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
          inherited Label45: TLabel
            Left = 748
            Top = 245
            Visible = False
            ExplicitLeft = 748
            ExplicitTop = 245
          end
          object lblstatuseng: TLabel [25]
            Left = 734
            Top = 51
            Width = 77
            Height = 13
            Caption = 'Status Processo'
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
          object Label56: TLabel [26]
            Left = 17
            Top = 177
            Width = 124
            Height = 13
            Caption = '&11. Previs'#227'o de Libera'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
            Visible = False
          end
          object lblProjetista: TLabel [27]
            Left = 156
            Top = 176
            Width = 61
            Height = 13
            Caption = '&12. Projetista'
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
          object lbltempoprojeto: TLabel [28]
            Left = 339
            Top = 176
            Width = 82
            Height = 13
            Caption = '&13. Horas Projeto'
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
          inherited Label_46: TLabel
            Visible = False
          end
          inherited lbClienteFinal: TLabel
            Visible = False
          end
          object lbDataFinalizacao: TLabel [31]
            Left = 443
            Top = 176
            Width = 98
            Height = 13
            Caption = '&14. Meta Finaliza'#231#227'o'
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
          inherited Label_47: TLabel
            Visible = False
          end
          inherited lbReprogramacao: TLabel
            Left = 641
            ExplicitLeft = 641
          end
          inherited dbIdentificador: TDBEdit
            Width = 98
            ExplicitWidth = 98
          end
          inherited dbDataEmissao: TJvDBDateEdit
            Left = 311
            Top = 24
            ReadOnly = True
            Color = clBtnFace
            ExplicitLeft = 311
            ExplicitTop = 24
          end
          inherited dbDataEntrega: TJvDBDateEdit
            Left = 531
            Top = 24
            Width = 104
            ReadOnly = True
            Color = clBtnFace
            ExplicitLeft = 531
            ExplicitTop = 24
            ExplicitWidth = 104
          end
          inherited dbStatus: TJvDBComboBox
            Left = 516
            Top = 184
            Enabled = False
            EnableValues = False
            Items.Strings = (
              'Engenharia'
              'Planejamento'
              'Expedi'#231#227'o')
            Values.Strings = (
              'Engenharia'
              'Planejamento'
              'Expedi'#231#227'o')
            Visible = False
            ExplicitLeft = 516
            ExplicitTop = 184
          end
          inherited dbPrazoEntrega: TDBEdit
            Left = 431
            Top = 24
            Color = clBtnFace
            ReadOnly = True
            ExplicitLeft = 431
            ExplicitTop = 24
          end
          inherited dbPedidoCliente: TDBEdit
            Left = 761
            Width = 96
            Color = clBtnFace
            ReadOnly = True
            ExplicitLeft = 761
            ExplicitWidth = 96
          end
          inherited dbContato: TDBEdit
            TabOrder = 29
            Visible = False
          end
          inherited dbComissao: TDBEdit
            TabOrder = 26
          end
          inherited GroupBox1: TGroupBox
            Left = 971
            Top = 7
            Width = 229
            Height = 197
            TabOrder = 35
            ExplicitLeft = 971
            ExplicitTop = 7
            ExplicitWidth = 229
            ExplicitHeight = 197
            inherited Label23: TLabel
              Top = 26
              ExplicitTop = 26
            end
            inherited DBText1: TDBText
              Top = 44
              Width = 113
              ExplicitTop = 44
              ExplicitWidth = 113
            end
            inherited Label26: TLabel
              Left = 8
              Top = 60
              ExplicitLeft = 8
              ExplicitTop = 60
            end
            inherited DBText2: TDBText
              Left = 9
              Top = 78
              Width = 184
              ExplicitLeft = 9
              ExplicitTop = 78
              ExplicitWidth = 184
            end
            inherited Label27: TLabel
              Top = 98
              ExplicitTop = 98
            end
            inherited DBText3: TDBText
              Top = 116
              Width = 124
              ExplicitTop = 116
              ExplicitWidth = 124
            end
            inherited Label28: TLabel
              Left = 8
              Top = 132
              ExplicitLeft = 8
              ExplicitTop = 132
            end
            inherited DBText4: TDBText
              Left = 9
              Top = 150
              Width = 176
              ExplicitLeft = 9
              ExplicitTop = 150
              ExplicitWidth = 176
            end
            inherited Label_40: TLabel
              Top = 173
              ExplicitTop = 173
            end
            inherited DB_Text7: TDBText
              Left = 86
              Top = 173
              ExplicitLeft = 86
              ExplicitTop = 173
            end
            object DBText8: TDBText
              Left = 116
              Top = 44
              Width = 42
              Height = 13
              AutoSize = True
              DataField = 'NORDEMGERADO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label46: TLabel
              Left = 116
              Top = 26
              Width = 92
              Height = 13
              Caption = 'N'#176' Mov. Gerado'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          inherited GroupBox2: TGroupBox
            Left = 971
            Top = 210
            TabOrder = 55
            Visible = False
            ExplicitLeft = 971
            ExplicitTop = 210
            inherited DBText6: TDBText
              Left = 16
              Top = 59
              ExplicitLeft = 16
              ExplicitTop = 59
            end
            inherited DBText5: TDBText
              Left = 11
              Top = 22
              ExplicitLeft = 11
              ExplicitTop = 22
            end
          end
          inherited dbDesconto: TDBEdit
            TabOrder = 33
            Visible = False
          end
          inherited dtFollwup: TJvDBDateEdit
            TabOrder = 47
            Visible = False
          end
          inherited dbe_IDTIPOPEDIDO: TDBEdit
            Left = 412
            Color = clBtnFace
            ReadOnly = True
            ExplicitLeft = 412
          end
          inherited dbeTipoPedido_DESCRICAO: TDBEdit
            Left = 532
            Color = clBtnFace
            ReadOnly = True
            ExplicitLeft = 532
          end
          inherited dbe_IDMOTIVO: TDBEdit
            Color = clBtnFace
            ReadOnly = True
          end
          inherited dbeMotivo_DESCRICAO: TDBEdit
            Left = 487
            Top = 237
            Color = clBtnFace
            ReadOnly = True
            ExplicitLeft = 487
            ExplicitTop = 237
          end
          inherited dbe_CODLOC: TDBEdit
            TabOrder = 14
          end
          inherited dbeLocal_NOME: TDBEdit
            Width = 285
            TabOrder = 15
            ExplicitWidth = 285
          end
          inherited dbe_CODCFO: TDBEdit
            Color = clBtnFace
            ReadOnly = True
            TabOrder = 16
          end
          inherited dbeCliente_NOME: TDBEdit
            Color = clBtnFace
            ReadOnly = True
            TabOrder = 17
          end
          inherited dbe_CGCCFO: TDBEdit
            Width = 314
            Color = clBtnFace
            ReadOnly = True
            TabOrder = 18
            ExplicitWidth = 314
          end
          inherited dbe_CODNAT: TDBEdit
            Left = 168
            Top = 237
            TabOrder = 20
            ExplicitLeft = 168
            ExplicitTop = 237
          end
          inherited dbeNatureza_NOME: TDBEdit
            Left = 288
            Top = 237
            TabOrder = 21
            ExplicitLeft = 288
            ExplicitTop = 237
          end
          inherited dbe_CODCPG: TDBEdit
            Left = 600
            Top = 237
            TabOrder = 22
            Visible = False
            ExplicitLeft = 600
            ExplicitTop = 237
          end
          inherited dbeCPG_NOME: TDBEdit
            Left = 657
            Top = 261
            TabOrder = 23
            Visible = False
            ExplicitLeft = 657
            ExplicitTop = 261
          end
          inherited dbe_CODRPR: TDBEdit
            TabOrder = 24
          end
          inherited dbeRPR_NOME: TDBEdit
            Top = 242
            TabOrder = 25
            ExplicitTop = 242
          end
          inherited dbe_IDREVISAOORCAMENTO: TDBEdit
            TabOrder = 27
            Visible = False
          end
          inherited dbeRevisao_DESCRICAO: TDBEdit
            TabOrder = 28
            Visible = False
          end
          inherited dbe_CODTMV: TDBEdit
            TabOrder = 30
          end
          inherited dbeMov_NOME: TDBEdit
            TabOrder = 31
          end
          inherited btnIntegracao: TJvXPButton
            Left = 893
            Top = 128
            TabOrder = 19
            Visible = False
            ExplicitLeft = 893
            ExplicitTop = 128
          end
          inherited btnComentario: TJvXPButton
            Top = 37
            ExplicitTop = 37
          end
          inherited btnFollowUp: TJvXPButton
            Left = 870
            Top = 0
            Visible = False
            ExplicitLeft = 870
            ExplicitTop = 0
          end
          inherited dbe_SERIE: TDBEdit
            TabOrder = 32
          end
          inherited DBEdit1: TDBEdit
            Left = 724
            Top = 167
            TabOrder = 48
            Visible = False
            ExplicitLeft = 724
            ExplicitTop = 167
          end
          inherited DBEdit2: TDBEdit
            TabOrder = 54
            Visible = False
          end
          inherited GroupBox3: TGroupBox
            Left = 998
            Top = 128
            TabOrder = 44
            Visible = False
            ExplicitLeft = 998
            ExplicitTop = 128
            inherited DBText777: TDBText
              Width = 54
              Height = 13
              Font.Charset = ANSI_CHARSET
              Font.Height = -11
              Font.Style = []
              ExplicitWidth = 54
              ExplicitHeight = 13
            end
            inherited DBText888: TDBText
              Width = 54
              Height = 13
              Font.Charset = ANSI_CHARSET
              Font.Height = -11
              Font.Style = []
              ExplicitWidth = 54
              ExplicitHeight = 13
            end
          end
          inherited dbAtividade: TJvDBComboBox
            TabOrder = 34
            Visible = False
          end
          inherited DBCheckBox1: TDBCheckBox
            Left = 863
            Width = 62
            TabOrder = 49
            ExplicitLeft = 863
            ExplicitWidth = 62
          end
          inherited gbValidador: TGroupBox
            Left = 971
            Top = 291
            Width = 266
            TabOrder = 52
            ExplicitLeft = 971
            ExplicitTop = 291
            ExplicitWidth = 266
            inherited dbtUsuarioValidador: TDBText
              Font.Style = []
            end
            inherited dbtDataValidador: TDBText
              Font.Style = []
            end
            inherited dbtUsuarioValidadorAlt: TDBText
              Font.Style = []
            end
            inherited dbtDataValidadorAlt: TDBText
              Font.Style = []
            end
          end
          inherited dbClienteFinal: TDBEdit
            TabOrder = 53
            Visible = False
          end
          inherited dbPrazo: TDBEdit
            TabOrder = 38
            Visible = False
          end
          inherited dbDateReprogramacao: TJvDBDateEdit
            Left = 641
            Top = 24
            ReadOnly = True
            DisabledColor = clBtnFace
            ExplicitLeft = 641
            ExplicitTop = 24
          end
          inherited dbrFinalidade: TDBRadioGroup
            Width = 703
            Visible = False
            ExplicitWidth = 703
          end
          object dbedtnummov: TDBEdit [81]
            Left = 607
            Top = 67
            Width = 121
            Height = 21
            Color = clBtnFace
            DataField = 'NUMEROMOV'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 36
          end
          object dbstatuseng: TDBEdit [82]
            Left = 734
            Top = 67
            Width = 187
            Height = 21
            Color = clBtnFace
            DataField = 'STATUSENG'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 37
          end
          object cbstatuseng: TJvDBComboBox [83]
            Left = 734
            Top = 67
            Width = 187
            Height = 21
            Color = clInfoBk
            DataField = 'STATUSENG'
            DataSource = dmPedido.dtsPedido
            Items.Strings = (
              'Aguardando'
              'Programa'#231#227'o'
              'Desenho | Dxf')
            TabOrder = 39
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'Aguardando'
              'Corte'
              'Programa'#231#227'o')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
            ListSettings.OutfilteredValueFont.Style = []
            OnEnter = cbstatusengEnter
          end
          object dbPrevLiberacao: TJvDBDateEdit [84]
            Left = 16
            Top = 193
            Width = 121
            Height = 21
            TabStop = False
            DataField = 'DTPREVLIBERACAO'
            DataSource = dmPedido.dtsPedido
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 40
            Visible = False
            OnExit = dbDataEntregaExit
            DisabledColor = clInfoBk
          end
          object dbProjetista: TcxDBLookupComboBox [85]
            Left = 156
            Top = 193
            DataBinding.DataField = 'CODUSUPROJETISTA'
            DataBinding.DataSource = dmPedido.dtsPedido
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'CODUSUARIO'
            Properties.ListColumns = <
              item
                Caption = 'Usu'#225'rio'
                FieldName = 'CODUSUARIO'
              end>
            Properties.ListSource = dmPedido.dsUsuProjetista
            Style.Color = clInfoBk
            TabOrder = 41
            Width = 167
          end
          object dbtempoprojeto: TcxDBTimeEdit [86]
            Left = 339
            Top = 193
            DataBinding.DataField = 'TEMPOPROJETO'
            DataBinding.DataSource = dmPedido.dtsPedido
            Properties.TimeFormat = tfHourMin
            Style.Color = clInfoBk
            TabOrder = 42
            Visible = False
            Width = 89
          end
          object dbeditstatus: TDBEdit [87]
            Left = 120
            Top = 24
            Width = 188
            Height = 21
            Hint = 'Status'
            TabStop = False
            Color = clBtnFace
            DataField = 'STATUS'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 43
          end
          object dtMetaFinalizacao: TJvDBDateEdit [88]
            Left = 443
            Top = 193
            Width = 121
            Height = 21
            DataField = 'DATAMETAFINALIZACAO'
            DataSource = dmPedido.dtsPedido
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 50
          end
          object dbHorasProjeto: TDBEdit [89]
            Left = 339
            Top = 193
            Width = 89
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'HORASPROJETO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 51
            Visible = False
          end
          inherited pNatureza: TJvPanel
            TabOrder = 56
            Visible = False
          end
        end
      end
      inherited tsFrete: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited rgFrete: TDBRadioGroup
          ReadOnly = True
        end
        inherited dbe_CODTRA: TDBEdit
          Color = clBtnFace
          ReadOnly = True
        end
        inherited dbeTransp_NOME: TDBEdit
          Color = clBtnFace
          ReadOnly = True
        end
        inherited dbembalagem: TDBEdit
          Color = clBtnFace
          ReadOnly = True
        end
        inherited dbpesoliquido: TDBEdit
          Color = clBtnFace
          ReadOnly = True
        end
        inherited dbvolume: TDBEdit
          Color = clBtnFace
          ReadOnly = True
        end
        inherited dbpesobruto: TDBEdit
          Color = clBtnFace
          ReadOnly = True
        end
        inherited cxDBCOperacaoTriangular: TcxDBCheckBox
          ExplicitWidth = 168
          ExplicitHeight = 19
        end
      end
      inherited tsObs: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited pObs: TPanel
          Width = 1237
          Height = 368
          ExplicitWidth = 1237
          ExplicitHeight = 368
          inherited Panel3: TPanel
            Width = 1235
            ExplicitWidth = 1235
          end
          inherited Panel4: TPanel
            Width = 1235
            Height = 321
            ExplicitWidth = 1235
            ExplicitHeight = 321
            inherited dbOBS: TDBMemo
              Width = 1231
              Height = 63
              ExplicitWidth = 1231
              ExplicitHeight = 63
            end
            inherited dbObservacoes: TDBMemo
              Top = 110
              Width = 1231
              Height = 209
              Color = clBtnFace
              ReadOnly = True
              ExplicitTop = 110
              ExplicitWidth = 1231
              ExplicitHeight = 209
            end
            inherited Panel7: TPanel
              Top = 65
              Width = 1231
              ExplicitTop = 65
              ExplicitWidth = 1231
              inherited btnMensagem3: TJvXPButton
                Enabled = False
              end
            end
          end
        end
      end
      object TabSolCompra: TTabSheet [3]
        Caption = 'Solicita'#231'ao de Compra'
        ImageIndex = 3
        TabVisible = False
        object PcSolCompra: TPageControl
          Left = 0
          Top = 27
          Width = 1237
          Height = 341
          ActivePage = TabDados
          Align = alClient
          MultiLine = True
          TabOrder = 0
          object TabVisao: TTabSheet
            Caption = 'Itens da Solicita'#231#227'o'
            OnShow = TabVisaoShow
            object Label54: TLabel
              Left = 16
              Top = 64
              Width = 37
              Height = 13
              Caption = 'Label54'
            end
            object Panel10: TPanel
              Left = 0
              Top = 0
              Width = 1229
              Height = 27
              Align = alTop
              TabOrder = 0
              object btNovoItem: TJvXPButton
                Left = 4
                Top = 1
                Width = 60
                Height = 20
                Hint = 'CRMi|Novo Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Novo'
                TabOrder = 0
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                  0970485973000001BA000001BA01E8AB01060000001974455874536F66747761
                  7265007777772E696E6B73636170652E6F72679BEE3C1A000001D44944415438
                  4F85933D4B235114860FCA22A65A2C8514C12A96EB26A08DFF43DB45FD038258
                  88928DD8592C538928082282B8A82C16828221DB0453D9B96C580B9DC9C7E4FB
                  7BE6F59CEBCC3889AE1E78192E779EE7DC738721AECF9CA90FB3481BE183F0C3
                  ECF56C6BFC70FC1FEDD00200DEE24DC330F0A8EB30B259E4F279E40B05144C13
                  66B18862A984CDF426A297512CDD2E31032CF3337215B1689BE695E0517F5F10
                  DA0F21F82B88E9B3B012CC5C84317111046DD19D12647339480476C11283E572
                  19954A05C3DAB002FB8B7E505D09A463DE81A5A302AB55D46A35D4EB7584CE42
                  18DC257CE5487DFB49F8724CA003E704027A3077AC322C60A3D140B3D984F647
                  C3C0D10046F79E0551160C1E91452734A704027AB0D355C056AB8576BBADA2FD
                  D530961843E038003AA57B3AA73976094F53726489DB596017EC743A2ADD6ED7
                  8B30027B029957E287FB41CBB2BCBC124867B93099D9DFD90FDAB6EDE5B5C099
                  DB9DD90FBB90AC65CF348B3633911E41CDB9F1FFC1994C06C9641237E934BEAF
                  6FFC66E6538FA07F76BF40D6894442AD57E3F15B7E3FE0C22F02E77BBF2590FB
                  49A5525889C5041EF1C3AE609205B6CC2FB05F20A5EB86BDB2B626C7EEE9EC46
                  6A48249CB77F63BE308E37736F404F182DDD4CE12F8C260000000049454E44AE
                  426082}
                ParentShowHint = False
                ShowHint = True
                OnClick = btNovoItemClick
              end
              object btExcluiItem: TJvXPButton
                Left = 70
                Top = 2
                Width = 62
                Height = 20
                Hint = 'CRMi|Excluir Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Excluir'
                TabOrder = 1
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  000000110806000000D4AF2CC40000000467414D410000B18E7CFB5193000000
                  206348524D0000870F00008C0F0000FD520000814000007D790000E98B00003C
                  E5000019CC733C857700000A396943435050686F746F73686F70204943432070
                  726F66696C65000048C79D96775454D71687CFBD777AA1CD30025286DEBBC000
                  D27B935E456198196028030E3334B121A2021145449A224850C480D150245644
                  B1101454B007240828311845542C6F46D68BAEACBCF7F2F2FBE3AC6FEDB3F7B9
                  FBECBDCF5A170092A72F9797064B0190CA13F0833C9CE911915174EC0080011E
                  608029004C5646BA5FB07B0810C9CBCD859E2172025F0401F07A58BC0270D3D0
                  33804E07FF9FA459E97C81E89800119BB339192C11178838254B902EB6CF8A98
                  1A972C66182566BE284111CB893961910D3EFB2CB2A398D9A93CB688C539A7B3
                  53D962EE15F1B64C2147C488AF880B33B99C2C11DF12B1468A30952BE237E2D8
                  540E33030014496C1770588922361131891F12E422E2E500E048095F71DC572C
                  E0640BC49772494BCFE173131205741D962EDDD4DA9A41F7E464A5700402C300
                  262B99C967D35DD252D399BC1C0016EFFC5932E2DAD24545B634B5B6B4343433
                  32FDAA50FF75F36F4ADCDB457A19F8B96710ADFF8BEDAFFCD21A0060CC896AB3
                  F38B2DAE0A80CE2D00C8DDFB62D3380080A4A86F1DD7BFBA0F4D3C2F890241BA
                  8DB1715656961197C3321217F40FFD4F87BFA1AFBE67243EEE8FF2D05D39F14C
                  618A802EAE1B2B2D254DC8A767A433591CBAE19F87F81F07FE751E06419C780E
                  9FC313458489A68CCB4B10B59BC7E60AB8693C3A97F79F9AF80FC3FEA4C5B916
                  89D2F81150638C80D4752A407EED07280A1120D1FBC55DFFA36FBEF830207E79
                  E12A938B73FFEF37FD67C1A5E225839BF039CE252884CE12F23317F7C4CF12A0
                  010148022A9007CA401DE800436006AC802D70046EC01BF88310100956031648
                  04A9800FB2401ED8040A4131D809F6806A50071A41336805C741273805CE834B
                  E01AB8016E83FB60144C80676016BC060B10046121324481E421154813D287CC
                  2006640FB941BE50101409C54209100F124279D066A8182A83AAA17AA819FA1E
                  3A099D87AE4083D05D680C9A867E87DEC1084C82A9B012AC051BC30CD809F681
                  43E0557002BC06CE850BE01D7025DC001F853BE0F3F035F8363C0A3F83E71080
                  10111AA28A18220CC405F147A29078848FAC478A900AA4016945BA913EE42632
                  8ACC206F51181405454719A26C519EA850140BB506B51E5582AA461D4675A07A
                  51375163A859D4473419AD88D647DBA0BDD011E8047416BA105D816E42B7A32F
                  A26FA327D0AF31180C0DA38DB1C2786222314998B59812CC3E4C1BE61C661033
                  8E99C362B1F2587DAC1DD61FCBC40AB085D82AEC51EC59EC107602FB0647C4A9
                  E0CC70EEB8281C0F978FABC01DC19DC10DE126710B7829BC26DE06EF8F67E373
                  F0A5F8467C37FE3A7E02BF4090266813EC08218424C2264225A1957091F080F0
                  924824AA11AD8981442E7123B192788C789938467C4B9221E9915C48D1242169
                  07E910E91CE92EE925994CD6223B92A3C802F20E7233F902F911F98D0445C248
                  C24B822DB141A246A2436248E2B9245E5253D24972B564AE6485E409C9EB9233
                  5278292D291729A6D47AA91AA99352235273D2146953697FE954E912E923D257
                  A4A764B0325A326E326C99029983321764C62908459DE242615136531A291729
                  13540C559BEA454DA21653BFA30E506765656497C986C966CBD6C89E961DA521
                  342D9A172D85564A3B4E1BA6BD5BA2B4C4690967C9F625AD4B8696CCCB2D9573
                  94E3C815C9B5C9DD967B274F9777934F96DF25DF29FF5001A5A0A710A890A5B0
                  5FE1A2C2CC52EA52DBA5ACA5454B8F2FBDA7082BEA290629AE553CA8D8AF38A7
                  A4ACE4A194AE54A57441694699A6ECA89CA45CAE7C46795A85A262AFC2552957
                  39ABF2942E4B77A2A7D02BE9BDF4595545554F55A16ABDEA80EA829AB65AA85A
                  BE5A9BDA4375823A433D5EBD5CBD477D564345C34F234FA345E39E265E93A199
                  A8B957B34F735E4B5B2B5C6BAB56A7D694B69CB69776AE768BF6031DB28E83CE
                  1A9D069D5BBA185D866EB2EE3EDD1B7AB09E855EA25E8DDE757D58DF529FABBF
                  4F7FD0006D606DC0336830183124193A19661AB6188E19D18C7C8DF28D3A8D9E
                  1B6B184719EF32EE33FE6862619262D26872DF54C6D4DB34DFB4DBF477333D33
                  96598DD92D73B2B9BBF906F32EF317CBF4977196ED5F76C78262E167B1D5A2C7
                  E283A59525DFB2D572DA4AC32AD6AAD66A84416504304A1897ADD1D6CED61BAC
                  4F59BFB5B1B411D81CB7F9CDD6D036D9F688EDD472EDE59CE58DCBC7EDD4EC98
                  76F576A3F674FB58FB03F6A30EAA0E4C870687C78EEA8E6CC726C749275DA724
                  A7A34ECF9D4D9CF9CEEDCEF32E362EEB5CCEB922AE1EAE45AE036E326EA16ED5
                  6E8FDCD5DC13DC5BDC673D2C3CD67A9CF3447BFA78EEF21CF152F26279357BCD
                  7A5B79AFF3EEF521F904FB54FB3CF6D5F3E5FB76FBC17EDE7EBBFD1EACD05CC1
                  5BD1E90FFCBDFC77FB3F0CD00E5813F06320263020B026F0499069505E505F30
                  253826F848F0EB10E790D290FBA13AA1C2D09E30C9B0E8B0E6B0F970D7F0B2F0
                  D108E3887511D7221522B9915D51D8A8B0A8A6A8B9956E2BF7AC9C88B6882E8C
                  1E5EA5BD2A7BD595D50AAB53569F8E918C61C69C8845C786C71E897DCFF46736
                  30E7E2BCE26AE366592EACBDAC676C4776397B9A63C729E34CC6DBC597C54F25
                  D825EC4E984E7448AC489CE1BA70ABB92F923C93EA92E693FD930F257F4A094F
                  694BC5A5C6A69EE4C9F09279BD69CA69D96983E9FAE985E9A36B6CD6EC5933CB
                  F7E137654019AB32BA0454D1CF54BF5047B8453896699F5993F9262B2CEB44B6
                  74362FBB3F472F677BCE64AE7BEEB76B516B596B7BF254F336E58DAD735A57BF
                  1E5A1FB7BE6783FA86820D131B3D361EDE44D894BCE9A77C93FCB2FC579BC337
                  771728156C2C18DFE2B1A5A550A2905F38B2D5766BDD36D436EEB681EDE6DBAB
                  B67F2C62175D2D3629AE287E5FC22AB9FA8DE93795DF7CDA11BF63A0D4B274FF
                  4ECC4EDECEE15D0EBB0E974997E5968DEFF6DBDD514E2F2F2A7FB52766CF958A
                  6515757B097B857B472B7D2BBBAA34AA7656BDAF4EACBE5DE35CD356AB58BBBD
                  767E1F7BDFD07EC7FDAD754A75C575EF0E700FDCA9F7A8EF68D06AA838883998
                  79F049635863DFB78C6F9B9B149A8A9B3E1CE21D1A3D1C74B8B7D9AAB9F988E2
                  91D216B845D8327D34FAE88DEF5CBFEB6A356CAD6FA3B5151F03C784C79E7E1F
                  FBFDF0719FE33D2718275A7FD0FCA1B69DD25ED40175E474CC7626768E764576
                  0D9EF43ED9D36DDBDDFEA3D18F874EA99EAA392D7BBAF40CE14CC1994F6773CF
                  CE9D4B3F37733EE1FC784F4CCFFD0B11176EF506F60E5CF4B978F992FBA50B7D
                  4E7D672FDB5D3E75C5E6CAC9AB8CAB9DD72CAF75F45BF4B7FF64F153FB80E540
                  C775ABEB5D37AC6F740F2E1F3C33E43074FEA6EBCD4BB7BC6E5DBBBDE2F6E070
                  E8F09D91E891D13BEC3B537753EEBEB897796FE1FEC607E807450FA51E563C52
                  7CD4F0B3EECF6DA396A3A7C75CC7FA1F073FBE3FCE1A7FF64BC62FEF270A9E90
                  9F544CAA4C364F994D9D9A769FBEF174E5D38967E9CF16660A7F95FEB5F6B9CE
                  F31F7E73FCAD7F366276E205FFC5A7DF4B5ECABF3CF46AD9AB9EB980B947AF53
                  5F2FCC17BD917F73F82DE36DDFBBF077930B59EFB1EF2B3FE87EE8FEE8F3F1C1
                  A7D44F9FFE050398F3FCBAC4E8D3000000097048597300000B0C00000B0C013F
                  4022C80000034349444154384F75926B48536118C74F50561F024B85AE946549
                  5149544441D20DAA0FDDA88408FA1244949561657D286A9B5BDACC72E5A69B33
                  6F339D6DD3CDD636DB229D6EBAD46DA633CDD28A6E9A9A79E942FF9EF7945141
                  077E9CF3BEEFF3FFBDB7C39D525770F6A6AE20623B914E78880102FF3044B031
                  15B18B086259169E5AE1EF44616533D24C1E088BAA90906347BCD282930A13E2
                  6E1AF8F7992C2B3F76DD58070DD5B20C651731C1A50C4B03C8F617FF0A58FBCF
                  7159B9870964FC0AACDEE750D9BC106B9D3897EBF8AFE02CAD2C916A94B64658
                  1A9FC1E86A59C99FC11595FE9BB2DC0D7D4D0BAC34405218DC4FA077B5425713
                  E0DFACCF4613195C01A8EED642AAD2B389385E7039A364409C638620CF0AD16D
                  07927555C8AEF04157DD0693AB032555AD909BEB91A47342A4B1439C6B0165BE
                  F00232731245711B75409A6BC6B53B0F71C3E8829A0425CE3694D574A0B8EA09
                  B2E89C64062752F2EFB130240AED2B96FD2990172709945A08B20C4856972159
                  A9C3658516526AA7104914A06D429A6D449AC60241A616627951E66F01151F4D
                  54DD191216D82033D522CFEE87C9DD8E070DCFD0F7AE1BED5DEF681B0114387C
                  18EAE9C17B6F039B208117D007639B5859D227D458E99EDD38AEB4F182FEF73D
                  18D46BE1DBB01C9EF86318EEEDC3C75B2AD44586C1353F648065470551920C6D
                  9F8804A9A535382237F38240FB2BD4AF98876EC945F8A39722B0650D6AE705E3
                  5376261A56460C548772EB4705A1C4B0A89009AA49709717E456F861DF1F83C6
                  E573D19F9A84F63D9B31A84C87373A0A9511A1792C3B2A607C156AEEE1AADE89
                  A3E9265E50E8788C91DE5E746E5D0DFFAA05E83F7782A72E62325A0FC63CFD2D
                  A0670C5DE56B617E39A4748DB1E9465ED01CE8444F811AAEE94178B36D2D1AA3
                  66A169D91CBCDDB10EBE25333EBBA78D2B65E1B144B04096DF2C2E28C7B55227
                  64656E5E607DF41C4D870FC0BF20049EF92130EDDD09E3BEDD70CF9EF4BD7EE6
                  847E67D81839134C2422E32EA458C48AE291349DE37B8EDD8BD2471DB0FA5EE0
                  7ED34B546E898695C269DAFB5F69A59F05B1A7DD6553B8BC5F596E3C3187D818
                  B97859DCA1F84BE6F329EAA7F4730D8D22BA59F8214122F7EF3F145F141EB130
                  966A3711E11CC78DFF01B600CD5CCD3AD0060000000049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
                OnClick = btExcluiItemClick
              end
            end
            object cxGrid5: TcxGrid
              Left = 0
              Top = 27
              Width = 1229
              Height = 286
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object cxGridDBTableView4: TcxGridDBTableView
                OnDblClick = cxGridDBTableView4DblClick
                Navigator.Buttons.CustomButtons = <>
                Navigator.Buttons.PriorPage.Enabled = False
                Navigator.Buttons.PriorPage.Visible = False
                Navigator.Buttons.Prior.Visible = True
                Navigator.Buttons.NextPage.Enabled = False
                Navigator.Buttons.NextPage.Visible = False
                Navigator.Buttons.Insert.Enabled = False
                Navigator.Buttons.Insert.Visible = False
                Navigator.Buttons.Append.Enabled = False
                Navigator.Buttons.Delete.Enabled = False
                Navigator.Buttons.Delete.Visible = False
                Navigator.Buttons.Edit.Enabled = False
                Navigator.Buttons.Edit.Visible = False
                Navigator.Buttons.Post.Enabled = False
                Navigator.Buttons.Post.Visible = False
                Navigator.Buttons.Cancel.Enabled = False
                Navigator.Buttons.Cancel.Visible = False
                Navigator.Buttons.Refresh.Enabled = False
                Navigator.Buttons.Refresh.Visible = False
                Navigator.Buttons.SaveBookmark.Enabled = False
                Navigator.Buttons.SaveBookmark.Visible = False
                Navigator.Buttons.GotoBookmark.Enabled = False
                Navigator.Buttons.GotoBookmark.Visible = False
                Navigator.Buttons.Filter.Enabled = False
                Navigator.Buttons.Filter.Visible = False
                FilterBox.CustomizeDialog = False
                DataController.DataSource = dmPedido.dsSolCompra
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                DateTimeHandling.IgnoreTimeForFiltering = True
                DateTimeHandling.DateFormat = 'DD/MM/YYYY'
                DateTimeHandling.Grouping = dtgByDate
                DateTimeHandling.HourFormat = 'HH:NN:SS'
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.InvertSelect = False
                OptionsSelection.MultiSelect = True
                OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                object cxGridDBTableView4NSEQITMMOV: TcxGridDBColumn
                  DataBinding.FieldName = 'NSEQITMMOV'
                  Width = 32
                end
                object cxGridDBTableView4CODIGOPRD: TcxGridDBColumn
                  DataBinding.FieldName = 'CODIGOPRD'
                  Width = 98
                end
                object cxGridDBTableView4NOMEFANTASIA: TcxGridDBColumn
                  DataBinding.FieldName = 'NOMEFANTASIA'
                  Width = 404
                end
                object cxGridDBTableView4CODUND: TcxGridDBColumn
                  DataBinding.FieldName = 'CODUND'
                  Width = 43
                end
                object cxGridDBTableView4QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'QUANTIDADE'
                  Width = 67
                end
                object cxGridDBTableView4PRECOUNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRECOUNITARIO'
                  Width = 91
                end
                object cxGridDBTableView4VALORTOTALITEM: TcxGridDBColumn
                  DataBinding.FieldName = 'VALORTOTALITEM'
                  Width = 96
                end
                object cxGridDBTableView4CODIGOAUXILIAR: TcxGridDBColumn
                  DataBinding.FieldName = 'CODIGOAUXILIAR'
                end
                object cxGridDBTableView4DATAENTREGA: TcxGridDBColumn
                  DataBinding.FieldName = 'DATAENTREGA'
                end
              end
              object cxGridLevel4: TcxGridLevel
                GridView = cxGridDBTableView4
              end
            end
          end
          object TabDados: TTabSheet
            Caption = 'Dados'
            ImageIndex = 1
            TabVisible = False
            object Label47: TLabel
              Left = 16
              Top = 18
              Width = 49
              Height = 13
              Caption = '&1. Produto'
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
            object Label48: TLabel
              Left = 736
              Top = 18
              Width = 52
              Height = 13
              Caption = '&2. Unidade'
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
            object Label49: TLabel
              Left = 16
              Top = 61
              Width = 90
              Height = 13
              Caption = '&3. Data de Entrega'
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
            object Label50: TLabel
              Left = 160
              Top = 61
              Width = 67
              Height = 13
              Caption = '&4. Quantidade'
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
            object Label51: TLabel
              Left = 271
              Top = 61
              Width = 79
              Height = 13
              Caption = '&5. Pre'#231'o Unit'#225'rio'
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
            object Label52: TLabel
              Left = 406
              Top = 61
              Width = 54
              Height = 13
              Caption = '&6. Vl. Total '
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
            object Label61: TLabel
              Left = 605
              Top = 18
              Width = 64
              Height = 13
              Caption = 'C'#243'd. Produto'
            end
            object Label62: TLabel
              Left = 533
              Top = 61
              Width = 31
              Height = 13
              Caption = '&7. Obs'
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
            object JvDBDateEdit2: TJvDBDateEdit
              Left = 16
              Top = 78
              Width = 121
              Height = 21
              DataField = 'DATAENTREGA'
              DataSource = dmPedido.dsSolCompra
              ShowNullDate = False
              TabOrder = 0
            end
            object dbQuantidade: TDBEdit
              Left = 160
              Top = 78
              Width = 92
              Height = 21
              Hint = 'Quantidade'
              Color = clInfoBk
              DataField = 'QUANTIDADE'
              DataSource = dmPedido.dsSolCompra
              TabOrder = 1
              OnExit = dbQuantidadeExit
            end
            object db_PRECO1: TDBEdit
              Left = 271
              Top = 78
              Width = 115
              Height = 21
              Hint = 'Pre'#231'o Unit'#225'rio'
              Color = clBtnFace
              DataField = 'PRECOUNITARIO'
              DataSource = dmPedido.dsSolCompra
              Enabled = False
              ReadOnly = True
              TabOrder = 2
            end
            object dbVlTotal: TDBEdit
              Left = 404
              Top = 78
              Width = 109
              Height = 21
              Hint = 'Valor Total'
              TabStop = False
              Color = clBtnFace
              DataField = 'VALORTOTALITEM'
              DataSource = dmPedido.dsSolCompra
              ReadOnly = True
              TabOrder = 3
            end
            object dbe_CODIGOAUXILIAR: TDBEdit
              Left = 16
              Top = 34
              Width = 97
              Height = 21
              Hint = 'C'#243'digo Auxiliar'
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'CODIGOAUXILIAR'
              DataSource = dmPedido.dsSolCompra
              TabOrder = 4
              OnExit = dbe_CODIGOAUXILIARExit
            end
            object dbe_NOMEFANTASIA: TDBEdit
              Left = 119
              Top = 34
              Width = 480
              Height = 21
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'NOMEFANTASIA'
              DataSource = dmPedido.dsSolCompra
              TabOrder = 5
              OnExit = dbe_CODIGOAUXILIARExit
            end
            object dbe_CODUNDCONTROLE: TDBEdit
              Left = 736
              Top = 34
              Width = 85
              Height = 21
              Hint = 'Pre'#231'o Unit'#225'rio'
              Color = clBtnFace
              DataField = 'CODUND'
              DataSource = dmPedido.dsSolCompra
              ReadOnly = True
              TabOrder = 6
            end
            object btSalvarItem: TJvXPButton
              Left = 16
              Top = 119
              Width = 80
              Height = 30
              Hint = 'CRMi|Salvar Item|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Salvar'
              TabOrder = 7
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C0000029649444154384F8D925B4F13411886FB97802E9E127F85D7865381
                523080889C349A78A1469068344211B41028208A6201BB80064528542C184C39
                14DA2294023D4377D9B6FBFACD54B922848B27936EE77DBE777746936D18AB20
                9A093B1124946C83A812C82E4973A1740C97AE8DE3629988F3063174B95C9C13
                F4C357006898C0B8E08E63C12D414EA89088F8510AE1C32476C30A02D104FF2D
                2929EC4512D8F0CBEAB8633F71F5816D5FD05BF299C0B9B011C79D3E3FE20A85
                6963C1A319046309EC52201A4F72718456EFFE11567D32AC8E2048026A223341
                D84182DBE61DBE89C104FE8882E041824F660D76A88D6B47C6EAB684BA4E0FBE
                2E8520E847542650ECAE4312F8F8264661A30D7E5A63720A32B50A1D24A93A9B
                2E61794B428DC98DDE491F84E2619040546D6B07B8D5E383872A32360347343D
                C9A7C7A414B602CA71D8B915C7CD57EBE89AF8036DD1472EC0F43209BAB77975
                1D4D2F6AB2A1F4C91CCA087DF32C74F49CFDF79FAAB61574583DD0160E91808E
                69CA19457DD726BD1B416B7D9717F59D0C0F6A4D1E9AB881EA8E7554B5BB50D9
                B68AAA976B68B5B8A0D5BD4F0B2697A2E930910E122461E19AD76E5EF9463B09
                2878DDB8422CE3D9E00AB20ADEA505138B610A7BFFE1399ECEC334B9BAC3C5C3
                9514AC6871A2BCE5379AFA9790953FC00456888E10EA4C5E7EDE67A1ECF92F3C
                EC5944665E3F347435313A1FE275253AB2FB5FF24E85DD8992A73F71AF731E99
                B97D242815316C0F5283B46072EDF3A9304171F30FDC6DB793C00CCD3983551D
                9A0D90C07DE606BAC65934186DC8C8E951354289757DE0FB1E06A6764F7CDF93
                68689D41ED8B692608B08FF858D07FB208FAD1A0503C42D7D3C26F98B6F003B2
                748374546F9199FF863E581F55EEA590994FCEC8E98E64E49ABFFD059BCC14ED
                F64310C30000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btSalvarItemClick
            end
            object btCancelarItem: TJvXPButton
              Left = 102
              Top = 119
              Width = 80
              Height = 30
              Hint = 'CRMi|Cancelar Item|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Cancelar'
              TabOrder = 8
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000002
                9849444154384F6D535B4B1B6110CD937774BD26D9241B34C11BA85150A3C10B
                225E10343F40744151F441577CF1C187FE937D6D359A68D55A9A74D5C4D894B6
                D2586F20D6B6D0A79685FE81D399755B48DA0303DF86393367CE4C2CD9D8B15A
                050A85221CB1D93433F8AD846D36C14CFB3F9878585FAFA7676771B5BA8A6B0E
                45C1A7C5459CCB325E3434E861BB5D31D3334164F5747818B76B6B484D4C2039
                3888E39E1E1C050248F4F6E294DEE9E96968F4BD6DB7AB26ED11DC99C917D4E9
                8C885A6727762449DD75BB95E7D5D54A84DE874D4D88D3EF89AE2E44DC6E6C8B
                E2A312220B2CFB92A43239D9DF8F84DF8FA824C946820922F85E0502FA5B6A14
                ADAB434814F52D5114B880FC617212A9F171BC6E6B33C8DC254EEF98D3995164
                CBE1F0A5A6A6906A6F47C4E5027DCBC6ECE98505636696CD9D4F5A5A70E4F120
                5A5E8E6841414691838E0EF56330883D4140C8E1502DBCA6AB95159C90746D68
                E88991949323BFCCCB43B4B0105A7131E2A5A57F8B84BD5EE5767919B1B23284
                9C4ECD2870B9B46418A78D8C18051844964D32DE5456E29DDD6E14E102F7EBEB
                4858ADD8340BA8BCE37D4ACC5E0F7766F27B51449A9CBFF678E43DBF5F7D989F
                C72979B0E9721923C8C9D151EC1715215251C1EBF1997C03DC99C9375E2FEE1B
                1B7147DBFA323080982461C3E592B98070505BAB9FF87CD8CBCFC7AEC773CE6E
                9B7C03DC99C9DF5B5BF1736C0CDF9A9BB12549FA86243D9E369FA7D6DD8D4332
                46ABA9419C92D86D322948730659F60DC9FE4146FFA24B8C919A67929479D23C
                7FA8AA0ABBB9B9382683D2B4AA0B3ADDABB9397C9E99C1435F1FBED23532F9A9
                DB9D79CA7FC0E7B969B5EAA192121C5068A42869B3E18C0C3BA299B749F63F9D
                B3C1E7491E28742461DE33AF8ADC0E93610A45D6DFD962F90D33B767CF090609
                A40000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btCancelarItemClick
            end
            object DBE_CODIGOPRD: TDBEdit
              Left = 605
              Top = 34
              Width = 123
              Height = 21
              Hint = 'C'#243'digo Fabricante'
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'CODIGOPRD'
              DataSource = dmPedido.dsSolCompra
              TabOrder = 9
              OnExit = dbe_CODIGOAUXILIARExit
            end
            object DBMemo1: TDBMemo
              Left = 533
              Top = 78
              Width = 368
              Height = 21
              DataField = 'HISTORICO'
              DataSource = dmPedido.dsSolCompra
              TabOrder = 10
            end
          end
        end
        object Panel11: TPanel
          Left = 0
          Top = 0
          Width = 1237
          Height = 27
          Align = alTop
          TabOrder = 1
          object Label53: TLabel
            Left = 3
            Top = 4
            Width = 20
            Height = 16
            Caption = 'Id: '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object DBText7: TDBText
            Left = 22
            Top = 4
            Width = 60
            Height = 15
            DataField = 'IDMOV'
            DataSource = dmPedido.dsSolCompra
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText9: TDBText
            Left = 80
            Top = 24
            Width = 113
            Height = 1
          end
          object Label55: TLabel
            Left = 147
            Top = 4
            Width = 88
            Height = 16
            Caption = 'Dt.Sol.Compra:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object DBText10: TDBText
            Left = 238
            Top = 4
            Width = 111
            Height = 15
            DataField = 'DTSOLICITACAO'
            DataSource = dmPedido.dtsPedido
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label57: TLabel
            Left = 355
            Top = 4
            Width = 95
            Height = 16
            Caption = 'Dt.Ped.Compra: '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object DBText11: TDBText
            Left = 453
            Top = 4
            Width = 111
            Height = 15
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Visible = False
          end
          object btExcluiSolicitacao: TJvXPButton
            Left = 990
            Top = 0
            Width = 114
            Height = 24
            Hint = 'CRMi|Excluir Item|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Excluir Solicita'#231#227'o'
            TabOrder = 0
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B19E614C41F7000000
              206348524D00007A25000080830000F9FF000080E8000052080001155800003A
              970000176FD75A1F90000000097048597300000B0C00000B0C013F4022C80000
              031A49444154384FA5935948546114C7CFFDB67BE78EA3938D86D614A61311D1
              43418418564F85442F454FF5543DF462D1E23468332ECDE88C332E636642845A
              4AB4122DB4498B10A5A4B6A1088ED1F2D20A15968AA773D3127AEDE1C7E57EF7
              FBFFCF39FFEFBB10CFCAF274ED297C305C13499C5EBAC45FA51B10641CCA3987
              6AC9214E448930671006801ACE524F79729A6E176C186E763A2BE0C1BEBD03DF
              6F5DC3F1736D38B267D7589B3BB329001A94FD6310247194F35557572C7FDEBD
              7DDBD8E5FCFCA1A8A13643B7AFE8DDE8D956C4135144FF6EFCB92517AFA69B2F
              031A734648584F54718DB538532EF4AFC99FBCB76EEDB7C634D7CE3A8703AA0D
              0550979101CDF3DD7B9F14ACFD30BA75358EE5B9F1CB2207DE4C96EF4382BB6A
              25CFBB611A1F9F7BB2F1CCDCCCC765002AA21434BA5C5306C7B21742343919EA
              0C1DDA1C7A7D5F8639F6668E8EC34E89D775F6F5AE60133D86C226255A424C83
              4A1A2D6AB3CD1834E56443DDEC54389EE28018054521B93B0CD1D7AB337CCA35
              7CA401C6040F970A0621292044063132389696069401407C811B2A1D7608DB74
              88D1860A25CC16CE5FF490B00700FBC9E4A4E2DD5E21A0C4820B28951242A609
              212501FCBA84620AAA5409084BE1BEC8D987A724ECD2346C16FCCA7D938FBF72
              498CE9327E5013E023031F1370888EDA7AC2611216130125E65C62DAE77E123F
              A1AA0D8A7758DFCAA5D8F46C9E3191F0D827BD4C2C2BFA2D9E01FC5306AC9DB3
              D77DD4F60BA561BBCE133E5AA771A0982AFAA5D8FA7671121DAF9138A8311A83
              FF050234F751AEB5F732C0011BC7BB76315E22C5228266A5CEC8A048A30B6593
              9589AC241A45EC3C4CED9792D802FC5C4BEF4C9B353E94AC70205560B52E825E
              12154F07E6A74D165E32B9E0D407EFA41A9FFC8C4105AD59406D8A63C7F0E68D
              F87EA5070717989371BB741F4DA28B4234D8157548AD8A29029C6777A6E83F1A
              29971A2A504BC0119BB1FE5DB90F31B01B07737326223ADD3E53C21F82645046
              E272C2EAA44189C8255DF8CEE902CE1370807E928EFCDC8723258513C733D35B
              F7D3FBA169BC84356790B238324D05514BA1D753C0168088FF01C22F545F3B9C
              30DE69370000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btExcluiSolicitacaoClick
          end
        end
      end
      object TabMovSol: TTabSheet [4]
        Caption = 'Solicita'#231#227'o de Compra'
        ImageIndex = 5
        OnShow = TabMovSolShow
        object cxGrid8: TcxGrid
          Left = 0
          Top = 41
          Width = 1237
          Height = 327
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxGridDBTableView5: TcxGridDBTableView
            OnDblClick = cxGridDBTableView5DblClick
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.PriorPage.Enabled = False
            Navigator.Buttons.PriorPage.Visible = False
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.NextPage.Enabled = False
            Navigator.Buttons.NextPage.Visible = False
            Navigator.Buttons.Insert.Enabled = False
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Enabled = False
            Navigator.Buttons.Delete.Enabled = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Enabled = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Enabled = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Enabled = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Enabled = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Enabled = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Enabled = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Enabled = False
            Navigator.Buttons.Filter.Visible = False
            FilterBox.CustomizeDialog = False
            DataController.DataSource = dmPedido.dsMovSol
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DateTimeHandling.IgnoreTimeForFiltering = True
            DateTimeHandling.DateFormat = 'DD/MM/YYYY'
            DateTimeHandling.Grouping = dtgByDate
            DateTimeHandling.HourFormat = 'HH:NN:SS'
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.InvertSelect = False
            OptionsSelection.MultiSelect = True
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxGridDBTableView5DATAEMISSAO: TcxGridDBColumn
              DataBinding.FieldName = 'DATAEMISSAO'
              Width = 84
            end
            object cxGridDBTableView5IDMOV: TcxGridDBColumn
              DataBinding.FieldName = 'IDMOV'
              Width = 80
            end
            object cxGridDBTableView5NUMEROMOV: TcxGridDBColumn
              DataBinding.FieldName = 'NUMEROMOV'
              Width = 95
            end
            object cxGridDBTableView5VALORLIQUIDO: TcxGridDBColumn
              DataBinding.FieldName = 'VALORLIQUIDO'
              Width = 104
            end
            object cxGridDBTableView5Column1: TcxGridDBColumn
              DataBinding.FieldName = 'RECCREATEDON'
              Width = 150
            end
            object cxGridDBTableView5Column2: TcxGridDBColumn
              DataBinding.FieldName = 'RECCREATEDBY'
              Width = 150
            end
            object cxGridDBTableView5Column3: TcxGridDBColumn
              DataBinding.FieldName = 'DATAALTERACAO'
              Width = 150
            end
            object cxGridDBTableView5Column4: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIOALTERACAO'
              Width = 150
            end
          end
          object cxGridLevel5: TcxGridLevel
            GridView = cxGridDBTableView5
          end
        end
        object Panel12: TPanel
          Left = 0
          Top = 0
          Width = 1237
          Height = 41
          Align = alTop
          TabOrder = 1
          object JvXPButton1: TJvXPButton
            Left = 99
            Top = 7
            Width = 87
            Height = 24
            Hint = 'CRMi|Excluir Item|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Excluir'
            TabOrder = 0
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B19E614C41F7000000
              206348524D00007A25000080830000F9FF000080E8000052080001155800003A
              970000176FD75A1F90000000097048597300000B0C00000B0C013F4022C80000
              031A49444154384FA5935948546114C7CFFDB67BE78EA3938D86D614A61311D1
              43418418564F85442F454FF5543DF462D1E23468332ECDE88C332E636642845A
              4AB4122DB4498B10A5A4B6A1088ED1F2D20A15968AA773D3127AEDE1C7E57EF7
              FBFFCF39FFEFBB10CFCAF274ED297C305C13499C5EBAC45FA51B10641CCA3987
              6AC9214E448930671006801ACE524F79729A6E176C186E763A2BE0C1BEBD03DF
              6F5DC3F1736D38B267D7589B3BB329001A94FD6310247194F35557572C7FDEBD
              7DDBD8E5FCFCA1A8A13643B7AFE8DDE8D956C4135144FF6EFCB92517AFA69B2F
              031A734648584F54718DB538532EF4AFC99FBCB76EEDB7C634D7CE3A8703AA0D
              0550979101CDF3DD7B9F14ACFD30BA75358EE5B9F1CB2207DE4C96EF4382BB6A
              25CFBB611A1F9F7BB2F1CCDCCCC765002AA21434BA5C5306C7B21742343919EA
              0C1DDA1C7A7D5F8639F6668E8EC34E89D775F6F5AE60133D86C226255A424C83
              4A1A2D6AB3CD1834E56443DDEC54389EE28018054521B93B0CD1D7AB337CCA35
              7CA401C6040F970A0621292044063132389696069401407C811B2A1D7608DB74
              88D1860A25CC16CE5FF490B00700FBC9E4A4E2DD5E21A0C4820B28951242A609
              212501FCBA84620AAA5409084BE1BEC8D987A724ECD2346C16FCCA7D938FBF72
              498CE9327E5013E023031F1370888EDA7AC2611216130125E65C62DAE77E123F
              A1AA0D8A7758DFCAA5D8F46C9E3191F0D827BD4C2C2BFA2D9E01FC5306AC9DB3
              D77DD4F60BA561BBCE133E5AA771A0982AFAA5D8FA7671121DAF9138A8311A83
              FF050234F751AEB5F732C0011BC7BB76315E22C5228266A5CEC8A048A30B6593
              9589AC241A45EC3C4CED9792D802FC5C4BEF4C9B353E94AC70205560B52E825E
              12154F07E6A74D165E32B9E0D407EFA41A9FFC8C4105AD59406D8A63C7F0E68D
              F87EA5070717989371BB741F4DA28B4234D8157548AD8A29029C6777A6E83F1A
              29971A2A504BC0119BB1FE5DB90F31B01B07737326223ADD3E53C21F82645046
              E272C2EAA44189C8255DF8CEE902CE1370807E928EFCDC8723258513C733D35B
              F7D3FBA169BC84356790B238324D05514BA1D753C0168088FF01C22F545F3B9C
              30DE69370000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btExcluiSolicitacaoClick
          end
          object JvXPButton4: TJvXPButton
            Left = 6
            Top = 7
            Width = 87
            Height = 24
            Hint = 'CRMi|Nova|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Nova'
            TabOrder = 1
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C0000021C49444154384FA5933D68936114856F2B3A64F06F90B874283809
              42C8E25E4DED8F682A82113B09A2BBC40A0E42C5A8494392A64DD214A4555012
              8B8BD521A5B5B5C526A2C6D076102C1D747072E8A0DBF19C7C494D3574F1C04D
              6EEEBDE7F96EDE373100FF15CE4B83BA23E6F5DDB7C28990A183A1777E4657D8
              0ABD43E6AD8D55F50FE0D4031B098CEEC5CBD5EBD8D87C88CF3F12287DBB89E9
              B57EDC9D3E86BEF82EF4462C571BDF0EA0397779FC307E6206C5AFFD48BD31C4
              E60CF1D786F4A261B2D48ED48207E7870919B2916D801EAE7D21E9C2F75F5378
              52762349436C412D4771C2326F0DD9E5DD08BD72E36CCC703A6A5EB61C80EF9E
              CD3E2E0630B3DE85240715519AEA523EBA6C187B47F0FC1E5C9D30F4846D8EAD
              2D00963682489738B044333708CDFF0128576D98E00C21C13C01916ADF019C24
              60F6CB154C96F7ABB8A352EF0D035386EE700340D7F4BCE2C7A395832AEEA8D4
              C72600DE00C6178F23FDC990E013A25C33C475EB52AEDAF0079E43B9D95718B4
              E240FE1052C503185B31A42A3410549772D5B2AB8608CFE3DA440B3AEF58912D
              07E00998DFCFAB197CB10F994A2BB26B7C1AB7A94BB96ADA30986FA95EA3E7A2
              F9D9720094ABE396E5FAE2861BCF5A11D1BDD3F074DD5D0DE5AAC97C2EC19F37
              67E56904486DBEDB56105D2B067384F1BB2A94ABA65ECDDC26C3DF00A9FDE819
              BBD4C933D121E9A415CA55538F3355B3D40C20B9184718FAE735866AEA6D0980
              FD06E9E12F535F5C65260000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = JvXPButton4Click
          end
        end
      end
      inherited TabMaquinas: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited PageControl3: TPageControl
          Width = 1237
          Height = 368
          ExplicitWidth = 1237
          ExplicitHeight = 368
          inherited TabHoraMaquinas: TTabSheet
            OnShow = TabHoraMaquinasShow
            ExplicitLeft = 4
            ExplicitTop = 4
            ExplicitWidth = 1229
            ExplicitHeight = 342
            inherited pnlEditaMaquina: TPanel
              Width = 1229
              ExplicitWidth = 1229
              inherited btSalvaMaquina: TJvXPButton
                OnClick = btSalvaMaquinaClick
              end
              inherited btCancelaMaquina: TJvXPButton
                OnClick = btCancelaMaquinaClick
              end
            end
            inherited pnlIncluiMaquina: TPanel
              Width = 1229
              ExplicitWidth = 1229
              inherited btnovamaquina: TJvXPButton
                OnClick = btnovamaquinaClick
              end
              inherited btexcluirmaquina: TJvXPButton
                OnClick = btexcluirmaquinaClick
              end
            end
            inherited cxGrid7: TcxGrid
              Width = 1229
              Height = 283
              ExplicitWidth = 1229
              ExplicitHeight = 283
            end
          end
          inherited TabSheet3: TTabSheet
            ExplicitLeft = 4
            ExplicitTop = 4
            ExplicitWidth = 1229
            ExplicitHeight = 342
            inherited pnlEditaChapa: TPanel
              Width = 1229
              ExplicitWidth = 1229
            end
            inherited pnlIncluiChapa: TPanel
              Width = 1229
              ExplicitWidth = 1229
              inherited btExcluirChapa: TJvXPButton
                Left = 67
                Top = 1
                ExplicitLeft = 67
                ExplicitTop = 1
              end
            end
            inherited cxGrid6: TcxGrid
              Width = 1229
              Height = 258
              ExplicitWidth = 1229
              ExplicitHeight = 258
            end
          end
        end
      end
      inherited tsPintura: TTabSheet
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited pnloculta2: TPanel
          inherited cxDBCheckBox1: TcxDBCheckBox
            ExplicitWidth = 227
            ExplicitHeight = 19
          end
        end
        inherited cxDBInspecaoFinal: TcxDBRadioGroup
          TabOrder = 14
        end
        object cxDBInspecao: TcxDBRadioGroup
          Left = 920
          Top = 207
          Caption = 'Inspe'#231#227'o Final'
          DataBinding.DataField = 'ACESSOPINTURA'
          DataBinding.DataSource = dmPedido.dtsPedido
          Properties.ClearKey = 16449
          Properties.ImmediatePost = True
          Properties.Items = <
            item
              Caption = 'Sim'
              Value = 'Sim'
            end>
          TabOrder = 13
          Visible = False
          Height = 137
          Width = 154
        end
      end
      inherited tsConstrucao: TTabSheet
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited cxGroupBox4: TcxGroupBox
          ExplicitWidth = 713
          Width = 713
          inherited cxDBRadioGroupColunaEntrada: TcxDBRadioGroup
            Left = 485
            ExplicitLeft = 485
          end
        end
        inherited cxGBCaracteristicaEletrica: TcxGroupBox
          ExplicitWidth = 714
          Width = 714
          inherited cxGBCorrenteCurtoCircuito: TcxGroupBox
            Left = 184
            ExplicitLeft = 184
            inherited dbCorrenteCurtoCircuito: TDBMemo
              Width = 161
              ExplicitWidth = 161
            end
          end
          inherited cxGBDisjuntor: TcxGroupBox
            Left = 367
            ExplicitLeft = 367
            inherited dbDisjuntor: TDBMemo
              Width = 150
              ExplicitWidth = 150
            end
          end
          inherited cxDBTensaoNominal: TcxDBRadioGroup
            Left = 184
            Properties.Items = <
              item
                Caption = '480V'
                Value = '480V'
              end
              item
                Caption = '690V'
                Value = '480V'
              end
              item
                Caption = '4.16KV'
                Value = '480V'
              end
              item
                Caption = '13.8KV'
                Value = '480V'
              end
              item
                Caption = '17.5KV'
                Value = '480V'
              end>
            ExplicitLeft = 184
            ExplicitWidth = 524
            Width = 524
          end
          inherited cxDBRPoloDisjAlimentador: TcxDBRadioGroup
            Left = 367
            ExplicitLeft = 367
          end
          inherited cxDBRadioGroupTerminalEntradaCXMO: TcxDBRadioGroup
            Left = 184
            ExplicitLeft = 184
          end
          inherited cxDBRadioGroupTerminalAlimentadorCXMO: TcxDBRadioGroup
            Left = 541
            ExplicitLeft = 541
          end
        end
      end
      inherited TabSheet2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited cxGrid555: TcxGrid
          Width = 1237
          ExplicitWidth = 1237
        end
        inherited cxDBMemo1: TcxDBMemo
          ExplicitWidth = 1237
          ExplicitHeight = 194
          Height = 194
          Width = 1237
        end
      end
      inherited TabSheetDesvio: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited cxGridDesvio: TcxGrid
          Width = 1237
          ExplicitWidth = 1237
        end
        inherited cxDBMemoDesvio: TcxDBMemo
          ExplicitWidth = 1237
          ExplicitHeight = 194
          Height = 194
          Width = 1237
        end
      end
      inherited TabSheetInfoTecnica: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited cxGridInfo: TcxGrid
          Width = 1237
          ExplicitWidth = 1237
        end
        inherited cxDBMemoInfo: TcxDBMemo
          ExplicitWidth = 1237
          ExplicitHeight = 194
          Height = 194
          Width = 1237
        end
      end
      object TabSheet4: TTabSheet [11]
        Caption = 'Hist'#243'rico Status'
        ImageIndex = 9
        object cxGrid10: TcxGrid
          Left = 0
          Top = 0
          Width = 1237
          Height = 174
          Align = alTop
          TabOrder = 0
          object cxGridDBTableView7: TcxGridDBTableView
            PopupMenu = PopupMenu2
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dmPedido.dsMovimentoStatus
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Editing = False
            OptionsView.GroupByBox = False
            object cxGridDBTableView7Column1: TcxGridDBColumn
              DataBinding.FieldName = 'STATUSANTIGO'
              Width = 150
            end
            object cxGridDBTableView7Column2: TcxGridDBColumn
              DataBinding.FieldName = 'STATUSNOVO'
              Width = 150
            end
            object cxGridDBTableView7Column3: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIO'
            end
            object cxGridDBTableView7Column4: TcxGridDBColumn
              DataBinding.FieldName = 'DATA'
              Width = 221
            end
          end
          object cxGridLevel7: TcxGridLevel
            GridView = cxGridDBTableView7
          end
        end
        object cxDBMemo3: TcxDBMemo
          Left = 0
          Top = 174
          Align = alClient
          DataBinding.DataField = 'MOTIVO'
          DataBinding.DataSource = dmPedido.dsMovimentoStatus
          Properties.ReadOnly = True
          TabOrder = 1
          Height = 194
          Width = 1237
        end
      end
      inherited TabSheet1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 368
        inherited cxDBMemo2: TcxDBMemo
          ExplicitWidth = 1237
          ExplicitHeight = 194
          Height = 194
          Width = 1237
        end
        inherited cxGridRevisao: TcxGrid
          Width = 1237
          ExplicitWidth = 1237
        end
      end
    end
    inherited pgMOV: TPageControl
      Top = 406
      Width = 1245
      Height = 290
      ActivePage = TabAdiantamento
      ExplicitTop = 406
      ExplicitWidth = 1245
      ExplicitHeight = 290
      inherited tsProdutos: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 262
        inherited JvNetscapeSplitter2: TJvNetscapeSplitter
          Left = 1226
          Top = 38
          Height = 224
          Visible = False
          ExplicitLeft = 379
          ExplicitTop = 0
          ExplicitHeight = 252
        end
        inherited pSpBotoes: TPanel
          Width = 1237
          Height = 38
          ExplicitWidth = 1237
          ExplicitHeight = 38
          inherited btEditarItem: TJvXPButton
            Left = 437
            Top = 1
            Visible = False
            ExplicitLeft = 437
            ExplicitTop = 1
          end
          inherited btExcluirItem: TJvXPButton
            Left = 333
            Top = 6
            Enabled = False
            Visible = False
            ExplicitLeft = 333
            ExplicitTop = 6
          end
          inherited btInserirItem: TJvXPButton
            Left = 333
            Top = 6
            Enabled = False
            Visible = False
            ExplicitLeft = 333
            ExplicitTop = 6
          end
          inherited Panel8: TPanel
            Left = 217
            Top = -5
            Visible = False
            ExplicitLeft = 217
            ExplicitTop = -5
            inherited JvLabel1: TJvLabel
              Height = 26
            end
          end
          inherited btnConsProd: TJvXPButton
            Left = 301
            Top = -10
            Visible = False
            ExplicitLeft = 301
            ExplicitTop = -10
          end
        end
        inherited Panel6: TPanel
          Left = 1235
          Top = 38
          Width = 2
          Height = 224
          Visible = False
          ExplicitLeft = 1235
          ExplicitTop = 38
          ExplicitWidth = 2
          ExplicitHeight = 224
        end
        inherited cxGrid1: TcxGrid
          Top = 38
          Width = 1226
          Height = 224
          ExplicitTop = 38
          ExplicitWidth = 1226
          ExplicitHeight = 224
          inherited cxGrid1DBTableView1: TcxGridDBTableView
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
            OptionsData.Editing = True
            OptionsView.GroupByBox = False
            object cxGrid1DBTableView1SEL: TcxGridDBColumn [0]
              DataBinding.FieldName = 'SEL'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ImmediatePost = True
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Visible = False
              Width = 20
            end
            object cxGrid1DBTableView1ENVIADO: TcxGridDBColumn [1]
              DataBinding.FieldName = 'ENVIADO'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Images = dmPedido.ImageList2
              Properties.Items = <
                item
                  ImageIndex = 2
                  Value = 0
                end
                item
                  ImageIndex = 0
                  Value = 1
                end>
              Properties.ShowDescriptions = False
              Width = 25
            end
            inherited cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
              Visible = False
              Options.Editing = False
              Width = 52
            end
            inherited cxGrid1DBTableView1IDMOV: TcxGridDBColumn
              Visible = False
              Options.Editing = False
              Width = 71
            end
            inherited cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn [4]
              Options.Editing = False
              Width = 300
            end
            inherited cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn [5]
              Options.Editing = False
              Width = 50
            end
            inherited cxGrid1DBTableView1SELECAOPRECO: TcxGridDBColumn [6]
              Visible = False
              Options.Editing = False
              Width = 79
            end
            inherited cxGrid1DBTableView1IDPRD: TcxGridDBColumn [7]
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1CODUND: TcxGridDBColumn [8]
              Options.Editing = False
              Width = 52
            end
            inherited cxGrid1DBTableView1NSEQITEM: TcxGridDBColumn [9]
              Options.Editing = False
              Width = 33
            end
            inherited cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn [10]
              Options.Editing = False
              Width = 156
            end
            inherited cxGrid1DBTableView1VALORUNITARIO: TcxGridDBColumn [11]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1VALORTOTAL: TcxGridDBColumn [12]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn [13]
              Options.Editing = False
              Width = 122
            end
            inherited cxGrid1DBTableView1PERCENTUALDESCONTO: TcxGridDBColumn [14]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1VALORDESCONTO: TcxGridDBColumn [15]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1DESENHO: TcxGridDBColumn [16]
              Options.Editing = False
              Width = 488
            end
            inherited cxGrid1DBTableView1HISTORICO: TcxGridDBColumn [17]
              Options.Editing = False
              Width = 281
            end
            inherited cxGrid1DBTableView1BASEICMS: TcxGridDBColumn [18]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1ALIQUOTAICMS: TcxGridDBColumn [19]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1VALORICMS: TcxGridDBColumn [20]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1BASEIPI: TcxGridDBColumn [21]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1ALIQUOTAIPI: TcxGridDBColumn [22]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1VALORIPI: TcxGridDBColumn [23]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1BASEST: TcxGridDBColumn [24]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1ALIQUOTAST: TcxGridDBColumn [25]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1VALORST: TcxGridDBColumn [26]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1CODGRUPO: TcxGridDBColumn [27]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1CODSUBGRUPO: TcxGridDBColumn [28]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1VALORQUILO: TcxGridDBColumn [29]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1VALORUNITORIGINAL: TcxGridDBColumn [30]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1MEDIDAS: TcxGridDBColumn [31]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1valormanual: TcxGridDBColumn [32]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1obsOPC: TcxGridDBColumn [33]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1obsDigitada: TcxGridDBColumn [34]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1PESOLIQUIDO: TcxGridDBColumn [35]
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1DESCRICAOGRUPO: TcxGridDBColumn
              Visible = False
              Options.Editing = False
            end
            inherited cxGrid1DBTableView1DESCRICAOSUBGRUPO: TcxGridDBColumn
              Visible = False
              Options.Editing = False
            end
          end
        end
      end
      inherited TabAdiantamento: TTabSheet
        ExplicitWidth = 1237
        ExplicitHeight = 262
        inherited panelbotoes: TPanel
          Top = 213
          Width = 1237
          Height = 49
          ExplicitTop = 213
          ExplicitWidth = 1237
          ExplicitHeight = 49
          inherited lblStatus: TJvLabel
            Left = 114
            Top = 5
            ExplicitLeft = 114
            ExplicitTop = 5
          end
          inherited Label40: TLabel
            Left = 912
            Top = 17
            Visible = False
            ExplicitLeft = 912
            ExplicitTop = 17
          end
          inherited btdesmembrar: TJvXPButton
            Left = 4
            Width = 104
            Caption = 'Desmembrar'
            Visible = True
            OnClick = btdesmembrarClick
            ExplicitLeft = 4
            ExplicitWidth = 104
          end
          inherited cbStatus: TJvComboBox
            Left = 114
            Top = 21
            ExplicitLeft = 114
            ExplicitTop = 21
          end
          inherited btcanceladesm: TJvXPButton
            Left = 359
            Top = 10
            OnClick = btcanceladesmClick
            ExplicitLeft = 359
            ExplicitTop = 10
          end
          inherited btconfirmadesm: TJvXPButton
            Left = 314
            Top = 10
            OnClick = btconfirmadesmClick
            ExplicitLeft = 314
            ExplicitTop = 10
          end
          inherited JvXPButton2: TJvXPButton
            Left = 870
            Top = 6
            Visible = False
            ExplicitLeft = 870
            ExplicitTop = 6
          end
          inherited JvXPButton3: TJvXPButton
            Left = 869
            Top = 6
            Visible = False
            ExplicitLeft = 869
            ExplicitTop = 6
          end
          inherited dtEntrega: TJvDateEdit
            Left = 869
            Top = 6
            Visible = False
            ExplicitLeft = 869
            ExplicitTop = 6
          end
        end
        inherited Panel9: TPanel
          Width = 1237
          Height = 213
          ExplicitWidth = 1237
          ExplicitHeight = 213
          inherited pnlPadrao: TPanel
            Left = 497
            Height = 213
            ExplicitLeft = 497
            ExplicitHeight = 213
            inherited Label38: TLabel
              Width = 370
            end
            inherited cxGrid2: TcxGrid
              Height = 200
              ExplicitHeight = 200
              inherited cxGridDBTableView1: TcxGridDBTableView
                PopupMenu = pMenuAcessorio
                OnCustomDrawCell = cxGridDBTableView1CustomDrawCell
                inherited cxGridDBTableView1SEL: TcxGridDBColumn
                  Properties.OnEditValueChanged = cxGridDBTableView1SELPropertiesEditValueChanged
                  Visible = False
                end
                object cxGridDBTableView1ENVIADO: TcxGridDBColumn [1]
                  DataBinding.FieldName = 'ENVIADO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = dmPedido.ImageList2
                  Properties.Items = <
                    item
                      ImageIndex = 0
                      Value = 1
                    end
                    item
                      ImageIndex = 2
                      Value = 0
                    end
                    item
                      ImageIndex = 3
                      Value = 2
                    end
                    item
                      ImageIndex = 1
                      Value = 4
                    end>
                  Properties.ShowDescriptions = False
                  Options.Editing = False
                  Width = 25
                end
                inherited cxGridDBTableView1DESCRICAO: TcxGridDBColumn
                  Width = 265
                end
                inherited cxGridDBTableView1QTDE: TcxGridDBColumn
                  Width = 58
                end
                inherited cxGridDBTableView1VALOR: TcxGridDBColumn
                  Visible = False
                end
                object cxGridDBTableView1EXISTEFICHA: TcxGridDBColumn
                  DataBinding.FieldName = 'EXISTEFICHA'
                  Visible = False
                end
              end
            end
          end
          inherited cxGrid4: TcxGrid
            Width = 497
            Height = 213
            ExplicitWidth = 497
            ExplicitHeight = 213
            inherited cxGridDBTableView3: TcxGridDBTableView
              PopupMenu = pMenuItem
              OnCustomDrawCell = cxGridDBTableView3CustomDrawCell
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
              inherited cxGridDBTableView3SEL: TcxGridDBColumn
                Properties.OnEditValueChanged = cxGridDBTableView3SELPropertiesEditValueChanged
                Visible = False
              end
              object cxGridDBTableView3ENVIADO: TcxGridDBColumn [1]
                DataBinding.FieldName = 'ENVIADO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = dmPedido.ImageList2
                Properties.Items = <
                  item
                    ImageIndex = 0
                    Value = 1
                  end
                  item
                    ImageIndex = 2
                    Value = 0
                  end
                  item
                    ImageIndex = 3
                    Value = 2
                  end
                  item
                    ImageIndex = 1
                    Value = 4
                  end>
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 25
              end
              inherited cxGridDBTableView3DESCRICAO: TcxGridDBColumn
                Width = 276
              end
              object cxGridDBTableView3SALDO: TcxGridDBColumn [3]
                DataBinding.FieldName = 'SALDO'
                Width = 64
              end
              inherited cxGridDBTableView3QUANTIDADE: TcxGridDBColumn
                Caption = 'Qtde. Total'
                Width = 74
              end
              object cxGridDBTableView3QTDEBAIXADA: TcxGridDBColumn [5]
                DataBinding.FieldName = 'QTDEBAIXADA'
                Visible = False
                Width = 85
              end
              inherited cxGridDBTableView3VALORUNITARIO: TcxGridDBColumn
                Visible = False
              end
              inherited cxGridDBTableView3VALORTOTAL: TcxGridDBColumn
                Visible = False
              end
              object cxGridDBTableView3PESOLIQUIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PESOLIQUIDO'
                Width = 80
              end
              object cxGridDBTableView3VOLUME: TcxGridDBColumn
                DataBinding.FieldName = 'VOLUME'
                Width = 70
              end
              object cxGridDBTableView3EXISTEFICHA: TcxGridDBColumn
                DataBinding.FieldName = 'EXISTEFICHA'
                Visible = False
              end
            end
          end
          inherited pnlExtra: TPanel
            Left = 867
            Height = 213
            ExplicitLeft = 867
            ExplicitHeight = 213
            inherited Label39: TLabel
              Width = 370
            end
            inherited cxGrid3: TcxGrid
              Height = 113
              ExplicitHeight = 113
              inherited cxGridDBTableView2: TcxGridDBTableView
                PopupMenu = pMenuExtra
                OnCustomDrawCell = cxGridDBTableView2CustomDrawCell
                inherited cxGridDBTableView2SEL: TcxGridDBColumn
                  Properties.OnEditValueChanged = cxGridDBTableView2SELPropertiesEditValueChanged
                  Visible = False
                end
                object cxGridDBTableView2ENVIADO: TcxGridDBColumn [1]
                  DataBinding.FieldName = 'ENVIADO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = dmPedido.ImageList2
                  Properties.Items = <
                    item
                      ImageIndex = 0
                      Value = 1
                    end
                    item
                      ImageIndex = 2
                      Value = 0
                    end
                    item
                      ImageIndex = 3
                      Value = 2
                    end
                    item
                      ImageIndex = 1
                      Value = 4
                    end>
                  Properties.ShowDescriptions = False
                  Options.Editing = False
                  Width = 20
                end
                inherited cxGridDBTableView2descricao: TcxGridDBColumn
                  Width = 256
                end
                inherited cxGridDBTableView2qtde: TcxGridDBColumn
                  Width = 66
                end
                inherited cxGridDBTableView2valor: TcxGridDBColumn
                  Visible = False
                end
                object cxGridDBTableView2EXISTEFICHA: TcxGridDBColumn
                  DataBinding.FieldName = 'EXISTEFICHA'
                  Visible = False
                end
                object cxGridDBTableView2ALTERADO: TcxGridDBColumn
                  DataBinding.FieldName = 'ALTERADO'
                  Visible = False
                end
              end
            end
            object Panel5: TPanel
              Left = 0
              Top = 126
              Width = 370
              Height = 87
              Align = alBottom
              BevelOuter = bvNone
              TabOrder = 1
              object Label64: TLabel
                Left = 0
                Top = 0
                Width = 370
                Height = 13
                Align = alTop
                Caption = 'Tag'
                Color = clBlack
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWhite
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = True
                ExplicitWidth = 23
              end
              object Label63: TLabel
                Left = 0
                Top = 45
                Width = 370
                Height = 13
                Align = alBottom
                Caption = 'Observa'#231#227'o | Desvio'
                Color = clBlack
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWhite
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = True
                ExplicitWidth = 119
              end
              object DBMemo2: TDBMemo
                Left = 0
                Top = 58
                Width = 370
                Height = 29
                Align = alBottom
                DataField = 'OBSERVACAO'
                DataSource = dmPedido.dtsItemPedido
                ReadOnly = True
                TabOrder = 0
              end
              object DBMemo3: TDBMemo
                Left = 0
                Top = 13
                Width = 370
                Height = 32
                Align = alClient
                DataField = 'TAG'
                DataSource = dmPedido.dtsItemPedido
                ReadOnly = True
                TabOrder = 1
              end
            end
          end
        end
      end
      inherited tabFicha: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1237
        ExplicitHeight = 262
        inherited Panel13: TPanel
          Width = 1237
          ExplicitWidth = 1237
        end
        inherited cxGrid9: TcxGrid
          Width = 1237
          Height = 217
          ExplicitWidth = 1237
          ExplicitHeight = 217
        end
      end
    end
  end
  inherited ImageList1: TImageList
    Bitmap = {
      494C010109000E00C40410001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003000000001002000000000000030
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000042424200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400424242000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484004242
      4200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004242420084848400000084000000840000005A0000005A00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084848400000084000000FF00000084000000840000005A00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000084000000FF000000FF000000FF000000840000008400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004242FF000000FF000000FF000000FF000000840000008400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00C6C6FF004242FF00000084000000FF000000840000005A000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF004242FF0000008400FFFFFF000000FF000000FF00000084000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000008400000084000000840000008400FFFFFF000000FF00424242000000
      840000005A0000005A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000840000008400000084000000
      FF000000840000005A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000084004242FF000000
      FF00000084000000840084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008400FFFFFF004242
      FF00000084008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000084000000
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000067B06002398230000000000000000000000
      000000000000000000000000000000000000FFFFFF0052ADFF0018529400185A
      9C00185A9C00185A9C00185AA500185AA500185A9C00185A9C00185294001852
      940018528C00184A84004AADFF00FFFFFF000000000000000000B5A5A5008463
      6300845A6300845A6300845A6300845A6300845A6300845A6300845A6300845A
      6300845A6300845A63008C5A5A0000000000FFFFFF0052ADFF0018529400185A
      9C00185A9C00185A9C00185AA500185AA500185A9C00185A9C00185294001852
      940018528C00184A84004AADFF00FFFFFF000000000000000000000000000000
      00000000000000000000000000000098000011730B0023982300000000000000
      000000000000000000000000000000000000FFFFFF00185AA500186BBD001873
      CE001873CE001873CE001873CE001873CE001873CE001873CE001873CE00186B
      C600186BBD00185AA500104A7B00FFFFFF000000000008CEE70000B5DE0000BD
      E70000BDE70000BDE70000C6EF0008B5DE0010B5DE0000BDEF0000BDE70000BD
      E70000BDE70000BDE700298C9C008C524A00FFFFFF00185AA500186BBD001873
      CE001873CE001873CE001873CE001873CE001873CE001873CE001873CE00186B
      C600186BBD00185AA500104A7B00FFFFFF000000000000000000000000000000
      00000000000000000000000000000084000011840B000B6A0B00239823000000
      000000000000000000000000000000000000FFFFFF001863AD001873CE00187B
      DE00187BDE00187BE7001884E700188CF700188CF700188CF700188CF700187B
      DE00186BC6001863AD0018528C00FFFFFF000000000063E7EF0000C6EF0000D6
      FF0000CEF70000CEF70000CEEF0010424A001042420018C6E70000CEF70000CE
      F70000D6FF0000CEF70021ADAD00AD848400FFFFFF001863AD001873CE00187B
      DE00187BDE00187BE7001884E700188CF700188CF700188CF700188CF700187B
      DE00186BC6001863AD0018528C00FFFFFF000000000000000000000000000000
      00000000000000000000000000000084000003730000036A0000037306002398
      230000000000000000000000000000000000FFFFFF00186BC600187BDE001884
      EF00FFFFFF0084C6FF00188CF700188CF700188CF700188CF70084C6FF00FFFF
      FF001873CE00186BBD0018529400FFFFFF00000000000000000008CEE70008DE
      FF0000D6FF0000D6FF0000D6EF000842520018394A0008CEE70000D6FF0000D6
      FF0010EFFF0000CEF7006B5A5A0000000000FFFFFF00186BC600187BDE001884
      EF001884EF001884EF0084C6FF00188CF700188CF700188CF700188CF7001884
      E7001873CE00186BBD0018529400FFFFFF000098000050D4500038E038002AD4
      2A000BB60B0000A1030000A100000373030000730000117B1100489848000660
      060023982300000000000000000000000000FFFFFF001873CE001884E700188C
      F700188CFF00FFFFFF0084C6FF00188CF700188CF70084C6FF00FFFFFF001884
      E7001873D600186BC600185A9C00FFFFFF00000000000000000063E7EF0000CE
      EF0000DEFF0000D6FF0000DEFF0000E7F70000E7F70000DEFF0000D6FF0000DE
      FF0008DEFF0008C6E7008C6B6B0000000000FFFFFF001873CE001884E700188C
      F700188CFF0084C6FF00FFFFFF0084C6FF00188CF700188CF700188CF7001884
      E7001873D600186BC600185A9C00FFFFFF000084030048E048000BCA0B0003B6
      000000AB000000A10000008F00000073000000730300006A000011730B004898
      48000B600B00239823000000000000000000FFFFFF00187BDE00188CF700188C
      FF00188CF700188CF700FFFFFF0084C6FF0084C6FF00FFFFFF00188CF7001884
      E7001873D6001873CE00185AA500FFFFFF0000000000000000000000000008CE
      E70010EFFF0000DEFF0000DEFF0008BDC60008BDD60000E7FF0000DEFF0018F7
      FF0000D6EF006B5A5A000000000000000000FFFFFF00187BDE00188CF700188C
      FF0084C6FF00FFFFFF0084C6FF00FFFFFF0084C6FF00188CF700188CF7001884
      E7001873D6001873CE00185AA500FFFFFF00067B030048E0480000C0000000B6
      000000AB000000A10000009800000084000000730300006A0000006000000B60
      1100489848000B600B002398230000000000FFFFFF001884E700188CFF00188C
      F700188CF700188CF700188CF700FFFFFF0084C6FF00188CF7001884EF00187B
      DE001873CE001873CE001863AD00FFFFFF0000000000000000000000000063E7
      EF0008DEFF0008E7FF0000E7FF00086B7300396B7B0000EFFF0010EFFF0010EF
      FF0008C6E7008C6B6B000000000000000000FFFFFF001884E700188CFF0084C6
      FF00FFFFFF0084C6FF00188CF700188CF700FFFFFF0084C6FF001884EF00187B
      DE001873CE001873CE001863AD00FFFFFF00008F000048E0500000C0000003B6
      000000AB000000A1000000980000007B000000730300006A0000006A00000060
      000016731C00489848000B60110023982300FFFFFF001884EF00188CFF00188C
      FF00188CF700188CF70084C6FF00FFFFFF00FFFFFF0084C6FF001884E7001873
      D6001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      000008CEE70008EFFF0000EFF700086B7300396B7B0000EFF70018F7FF0000E7
      FF006B5A5A00000000000000000000000000FFFFFF001884EF00188CFF00188C
      FF0084C6FF00188CF700188CF700188CF700188CF700FFFFFF0084C6FF001873
      D6001873CE001873CE001863AD00FFFFFF000384000050E0500000C0000003B6
      000000AB000000A1000000980000007B030000730300006A0000006000000058
      000023731C00489848000B58160023982300FFFFFF00188CFF002194FF002194
      FF00188CFF0084C6FF00FFFFFF001884F7001884EF00FFFFFF0084C6FF001873
      CE001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      000063E7EF0000E7F70000E7EF0010424A003110180000D6E70010EFFF0008C6
      E7008C6B6B00000000000000000000000000FFFFFF00188CFF002194FF002194
      FF00188CFF00188CFF00188CF7001884F7001884EF001884EF00FFFFFF0084C6
      FF001873CE001873CE001863AD00FFFFFF000084000048E0480000C0000003B6
      000000AB000000A10000008F0000007B0000007B0000006A000003600300166A
      0B00489848000B6011002398230000000000FFFFFF00188CFF0039A5FF0039A5
      FF0084C6FF00FFFFFF00188CFF00188CFF001884EF001884E700FFFFFF0084C6
      FF001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000008CEE70008DEDE00080000003110180021B5BD0008DEEF006B5A
      5A0000000000000000000000000000000000FFFFFF00188CFF0039A5FF0039A5
      FF002194FF001894FF00188CFF00188CFF001884EF001884E700187BDE00FFFF
      FF0084C6FF001873CE001863AD00FFFFFF00007B030050EA48000BCA0B0003B6
      000000AB000000A1000000980300037B000000730000006A000006730B004898
      480006600B00239823000000000000000000FFFFFF002194FF0052ADFF004AAD
      FF00FFFFFF002194FF002194FF001894FF00188CF7001884EF001884E700FFFF
      FF001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000063E7EF0008E7EF00085252001042420018E7E70008C6E7008C6B
      6B0000000000000000000000000000000000FFFFFF002194FF0052ADFF004AAD
      FF00299CFF002194FF002194FF001894FF00188CF7001884EF001884E700187B
      DE00FFFFFF001873CE001863AD00FFFFFF000098000060D4600040E040002AD4
      2A000BB60B0000A1030000980000007B0000007B00000B7B1100489848000660
      060023982300000000000000000000000000FFFFFF0039A5FF006BBDFF0052AD
      FF0039A5FF00319CFF00299CFF00299CFF002194FF00188CFF001884F7001884
      EF00187BDE001873CE001863AD00FFFFFF000000000000000000000000000000
      0000000000000000000063E7EF0008F7FF0018FFFF0000F7FF006B5A5A000000
      000000000000000000000000000000000000FFFFFF0039A5FF006BBDFF0052AD
      FF0039A5FF00319CFF00299CFF00299CFF002194FF00188CFF001884F7001884
      EF00187BDE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000000000000000000000084000000730000036A0000037306002398
      230000000000000000000000000000000000FFFFFF004AADFF0084C6FF006BBD
      FF0052ADFF004AADFF0039A5FF00319CFF00299CFF002194FF001894FF00188C
      F7001884EF001873CE00185A9C00FFFFFF000000000000000000000000000000
      0000000000000000000063E7EF0008F7F70010FFFF0008C6E7008C6B6B000000
      000000000000000000000000000000000000FFFFFF004AADFF0084C6FF006BBD
      FF0052ADFF004AADFF0039A5FF00319CFF00299CFF002194FF001894FF00188C
      F7001884EF001873CE00185A9C00FFFFFF000000000000000000000000000000
      0000000000000000000000000000067B03000B7B0B000B730B00239823000000
      000000000000000000000000000000000000FFFFFF00ADDEFF004AADFF00319C
      FF002194FF00188CFF00188CFF00188CF700188CF7001884EF001884E700187B
      DE001873CE00186BBD0063B5FF00FFFFFF000000000000000000000000000000
      000000000000000000000000000008CEE70010F7F7007BB5B500000000000000
      000000000000000000000000000000000000FFFFFF00ADDEFF004AADFF00319C
      FF002194FF00188CFF00188CFF00188CF700188CF7001884EF001884E700187B
      DE001873CE00186BBD0063B5FF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000008400000B7B0B0023982300000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      000000000000000000000000000063DEEF0063DEEF0000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000117B11002398230000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000073849C0000428C000000
      000000000000000000000000000000000000FFFFFF0052ADFF0018529400185A
      9C00185A9C00185A9C00185AA500185AA500185A9C00185A9C00185294001852
      940018528C00184A84004AADFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000FF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002173AD001873AD0029528400297BB50029A5D600295A
      8C00005294000863A5000000000000000000FFFFFF00185AA500186BBD001873
      CE001873CE001873CE001873CE001873CE001873CE001873CE001873CE00186B
      C600186BBD00185AA500104A7B00FFFFFF000000000000000000000000000000
      0000008000008000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000004AADDE0042B5E7000863A5002994CE0031ADDE00086B
      AD001094C6001094CE000000000000000000FFFFFF001863AD001873CE00187B
      DE00187BDE00187BE700187BE700188CFF00188CFF00188CFF00188CFF00187B
      DE00186BC6001863AD0018528C00FFFFFF000000000000000000000000000080
      0000008000000080000080000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF000000FF000000FF000000FF000000FF000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000021529400298CC6004ABDEF0042BDEF0042B5E70031ADDE0029A5
      DE0018A5D6001094C60000428C0052638400FFFFFF00186BC600187BDE001884
      EF001884EF00FFFFFF00188CFF00ADDEFF00ADDEFF00ADDEFF00188CFF001884
      EF001873CE00186BBD0018529400FFFFFF000000000000000000008000000080
      0000008000000080000000800000800000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000214A940042ADE70052C6F7004ABDEF0063BDE7004A849C001873
      A5001094CE001094C600006BA50021639400FFFFFF001873CE00187BE700188C
      FF00188CFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ADDEFF001884
      EF001873D600186BC600185A9C00FFFFFF000000000000800000008000000080
      000000FF000000FF000000800000008000008000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF0000000000000000000000FF000000FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000006BC6E70052C6EF004ABDEF006BC6EF00DEDEDE006B6B6B00295A
      73001094C6000894CE00109CCE0063ADBD00FFFFFF00187BDE00188CFF00188C
      FF00188CFF00FFFFFF00FFFFFF00188CFF00188CFF00188CFF00FFFFFF00187B
      E7001873D6001873CE00185AA500FFFFFF0000000000008000000080000000FF
      0000000000000000000000FF0000008000000080000080000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF00000000000000000000000000000000000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      000000000000218C390039A5B5004ABDEF006BC6EF00DEDEDE006B6B6B00316B
      7B0018A5D600189CCE00189CCE0000000000FFFFFF00187BE700188CFF00188C
      FF00188CFF00FFFFFF00FFFFFF00FFFFFF00188CFF00188CFF001884EF00187B
      DE001873CE001873CE001863AD00FFFFFF000000000000FF000000FF00000000
      000000000000000000000000000000FF00000080000000800000008000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF000000FF00
      0000FF000000FF00000000000000000000000000000063A55A00088C1000007B
      00003994290039CE520031AD9C0042B5DE0063C6D600D6D6D60063636300426B
      7B0029A5D60029A5D6000000000000000000FFFFFF001884EF00188CFF00188C
      FF00188CFF00188CFF00188CFF00188CFF00188CFF001884EF00187BE7001873
      D6001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000000000000000000000000000000FF000000800000008000000080
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000FF0000000000000000000000299C29004ADE6B0021B5
      310018AD290039CE520018A5390018A55A0042B54200C6B59C00525252008C73
      630042A5C600189CCE000000000000000000FFFFFF00188CFF002194FF002194
      FF00188CFF00188CFF00188CFF001884F700FFFFFF00FFFFFF00FFFFFF001873
      CE001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000FF0000008000000080
      0000008000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF000000FF000000FF000000FF00000000000000318C18004ADE6B004AE7
      730039D65A0039CE520029C6420021BD310018A51800219418006B8442000000
      000000000000000000000000000000000000FFFFFF00188CFF0039A5FF0039A5
      FF002194FF00FFFFFF00188CFF00188CFF001884EF00FFFFFF00FFFFFF001873
      D6001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FF00000080
      0000008000000080000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF0000000000000039A5390021B531004AE773004AE7
      730073D6840073B584001894210010A5180010A51800089C0800529429000000
      000000000000000000000000000000000000FFFFFF002194FF0052ADFF004AAD
      FF00299CFF00ADDEFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00187B
      DE001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000094E7A5006BF7940052EF7B004ADE
      6B00D6D6D600A5A5A500217B29000894080008A5100010A5180073C663000000
      000000000000000000000000000000000000FFFFFF0039A5FF006BBDFF0052AD
      FF0039A5FF00319CFF00ADDEFF00ADDEFF00ADDEFF00188CFF00FFFFFF001884
      EF00187BDE001873CE001863AD00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000042D663004ADE6B004ADE
      6B00D6D6D600A5A5A500399C420021BD310018A518004AA52900000000000000
      000000000000000000000000000000000000FFFFFF004AADFF0084C6FF006BBD
      FF0052ADFF004AADFF0039A5FF00319CFF00299CFF002194FF001894FF00188C
      FF001884EF001873CE00185A9C00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000005AE77B004ADE
      6B00CECECE008C8C8C005A944A0052BD4A0063C6630000000000000000000000
      000000000000000000000000000000000000FFFFFF00ADDEFF004AADFF00319C
      FF002194FF00188CFF00188CFF00188CFF00188CFF001884EF00187BE700187B
      DE001873CE00186BBD0063B5FF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000042D6
      6300B5A58C00736B63008CB54A0021B529000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000424D3E000000000000003E000000
      2800000040000000300000000100010000000000800100000000000000000000
      000000000000000000000000FFFFFF00FFFF000000000000BFFF000000000000
      9FFF000000000000CFFF000000000000F01F000000000000F01F000000000000
      F01F000000000000F01F000000000000F00F000000000000F003000000000000
      F001000000000000FF01000000000000FF81000000000000FF83000000000000
      FFC7000000000000FFFF0000000000008001FFFF8001FE7F0000C0010000FE3F
      000080000000FE1F000080000000FE0F0000C001000000070000C00100000003
      0000E003000000010000E003000000000000F007000000000000F00700000001
      0000F80F000000030000F80F000000070000FC1F0000FE0F0000FC1F0000FE1F
      0000FE3F0000FE3F8001FE7F8001FE7FFFFFFFFFFFFF8001FFFFFFFFFF9F0000
      FFFFFCFFFC030000F3FFF87FFC030000E1FFF03FF8000000C0FFE00FF8000000
      807FE30FF80000008C3FE787F80100009E1FFFC380030000FF0FFFE180030000
      FF87FFF0801F0000FFC3FFF9001F0000FFEFFFFF001F0000FFFFFFFF803F0000
      FFFFFFFFC07F0000FFFFFFFFE0FF800100000000000000000000000000000000
      000000000000}
  end
  inherited sqlFollowUp: TSQLDataSet
    Left = 475
    Top = 478
  end
  inherited dspFollowUp: TDataSetProvider
    Left = 542
    Top = 478
  end
  inherited cdsFollowUp: TClientDataSet
    Left = 619
    Top = 478
  end
  inherited dtsFollowUp: TDataSource
    Left = 700
    Top = 478
  end
  inherited PopupMenu2: TPopupMenu
    Left = 312
    Top = 232
  end
  inherited sqlDesvio: TSQLDataSet
    Top = 390
  end
  inherited dspDesvio: TDataSetProvider
    Left = 878
    Top = 478
  end
  inherited cdsDesvio: TClientDataSet
    Left = 955
    Top = 478
  end
  inherited dtsDesvio: TDataSource
    Left = 1036
    Top = 478
  end
  inherited popDesvio: TPopupMenu
    Left = 448
    Top = 232
  end
  inherited cdsInfoTecnica: TClientDataSet
    Left = 259
    Top = 494
  end
  inherited dspInfoTecnica: TDataSetProvider
    Left = 206
    Top = 470
  end
  inherited sqlInfoTecnica: TSQLDataSet
    Left = 147
    Top = 494
  end
  inherited dtsInfoTecnica: TDataSource
    Left = 324
    Top = 478
  end
  inherited popInfo: TPopupMenu
    Left = 616
    Top = 232
  end
  object pMenuItem: TPopupMenu
    Images = dmPrincipal.imgList
    Left = 324
    Top = 560
    object FichaTcnica1: TMenuItem
      Caption = 'Ficha T'#233'cnica'
      ImageIndex = 7
      OnClick = FichaTcnica1Click
    end
    object ItensComerciais2: TMenuItem
      Caption = 'Itens Comerciais'
      ImageIndex = 8
      OnClick = ItensComerciais2Click
    end
    object N1: TMenuItem
      Caption = '-'
      Visible = False
    end
    object MarcarTodos1: TMenuItem
      Caption = 'Marcar Todos'
      Enabled = False
      Visible = False
      OnClick = MarcarTodos1Click
    end
    object DesmarcarTodos1: TMenuItem
      Caption = 'Desmarcar Todos'
      Enabled = False
      Visible = False
      OnClick = DesmarcarTodos1Click
    end
  end
  object pMenuAcessorio: TPopupMenu
    Images = dmPrincipal.imgList
    Left = 688
    Top = 560
    object FichaTcnica2: TMenuItem
      Caption = 'Ficha T'#233'cnica'
      ImageIndex = 7
      OnClick = FichaTcnica2Click
    end
    object ItensComerciais1: TMenuItem
      Caption = 'Itens Comerciais'
      ImageIndex = 8
      OnClick = ItensComerciais1Click
    end
  end
  object pMenuExtra: TPopupMenu
    Images = dmPrincipal.imgList
    Left = 1088
    Top = 472
    object MenuItem1: TMenuItem
      Caption = 'Ficha T'#233'cnica'
      ImageIndex = 7
      OnClick = MenuItem1Click
    end
    object mExtraItensComerciais: TMenuItem
      Caption = 'Itens Comerciais'
      ImageIndex = 8
      OnClick = mExtraItensComerciaisClick
    end
  end
end
