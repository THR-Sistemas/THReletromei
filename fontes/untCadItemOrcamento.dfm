inherited frmCadItemOrcamento: TfrmCadItemOrcamento
  Caption = 'CRM - Cadastro de Item de Or'#231'amento'
  ClientHeight = 685
  ClientWidth = 1213
  ExplicitWidth = 1219
  ExplicitHeight = 714
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 666
    Width = 1213
    ExplicitTop = 666
    ExplicitWidth = 1213
  end
  inherited pnlBotoes: TPanel
    Height = 666
    ExplicitHeight = 666
    inherited PageControl1: TPageControl
      Height = 637
      ExplicitHeight = 637
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 609
        inherited Panel1: TPanel
          Height = 609
          ExplicitHeight = 609
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 609
        inherited Panel2: TPanel
          Height = 609
          ExplicitHeight = 609
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 637
      ExplicitTop = 637
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1097
    Height = 666
    ExplicitWidth = 1097
    ExplicitHeight = 666
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 1097
      Height = 666
      ActivePage = tbsAcess
      Align = alClient
      TabOrder = 0
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object GroupBox4: TGroupBox
          Left = 0
          Top = 0
          Width = 1089
          Height = 638
          Align = alClient
          TabOrder = 0
          object Label3: TLabel
            Left = 16
            Top = 40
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
          object Label5: TLabel
            Left = 648
            Top = 40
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
          object Label4: TLabel
            Left = 16
            Top = 104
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
          object Label7: TLabel
            Left = 152
            Top = 104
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
          object Label10: TLabel
            Left = 327
            Top = 104
            Width = 102
            Height = 13
            Caption = '&5. Sele'#231#227'o de Pre'#231'os'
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
            Left = 487
            Top = 104
            Width = 79
            Height = 13
            Caption = '&6. Pre'#231'o Unit'#225'rio'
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
            Left = 616
            Top = 104
            Width = 176
            Height = 13
            Caption = '&7. Vl. Total (Desc Item e Desc. Geral)'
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
          object Label11: TLabel
            Left = 126
            Top = 349
            Width = 55
            Height = 13
            Caption = '&8. Desenho'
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
          object Label33: TLabel
            Left = 126
            Top = 392
            Width = 52
            Height = 13
            Caption = '&9. Medidas'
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
          object Label22: TLabel
            Left = 768
            Top = 56
            Width = 81
            Height = 13
            Caption = '&9. Valor por Quilo'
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
          object Label6: TLabel
            Left = 144
            Top = 156
            Width = 81
            Height = 13
            Caption = '11. Desconto (%)'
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
            Left = 824
            Top = 8
            Width = 73
            Height = 13
            Caption = '&8. Vl. Desconto'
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
          object Label34: TLabel
            Left = 16
            Top = 156
            Width = 81
            Height = 13
            Caption = '&10. Peso L'#237'quido'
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
          object Label35: TLabel
            Left = 760
            Top = 104
            Width = 138
            Height = 13
            Caption = '&7.1. Vl. Total Com Descontos'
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
          object lblDesconto: TLabel
            Left = 488
            Top = 144
            Width = 55
            Height = 13
            Caption = 'Desconto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -9
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Visible = False
          end
          object dbDescricao: TDBEdit
            Left = 16
            Top = 80
            Width = 737
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'DESCRICAO'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 3
          end
          object dbDataEntrega: TJvDBDateEdit
            Left = 16
            Top = 120
            Width = 121
            Height = 21
            DataField = 'DATAENTREGA'
            DataSource = dmOrcamento.dtsItemOrcamento
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 4
          end
          object dbQuantidade: TDBEdit
            Left = 152
            Top = 120
            Width = 92
            Height = 21
            Hint = 'Quantidade'
            Color = clInfoBk
            DataField = 'QUANTIDADE'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 5
            OnExit = dbQuantidadeExit
          end
          object chkValorManual: TDBCheckBox
            Left = 254
            Top = 116
            Width = 65
            Height = 27
            TabStop = False
            Caption = 'Valor Manual ?'
            DataField = 'valormanual'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 6
            ValueChecked = 'S'
            ValueUnchecked = 'N'
            WordWrap = True
            OnClick = chkValorManualClick
          end
          object dbSelecao: TDBComboBox
            Left = 327
            Top = 120
            Width = 145
            Height = 21
            Style = csDropDownList
            Color = clWhite
            DataField = 'SELECAOPRECO'
            DataSource = dmOrcamento.dtsItemOrcamento
            Items.Strings = (
              'PRE'#199'O 1'
              'PRE'#199'O 2'
              'PRE'#199'O 3'
              'PRE'#199'O 4'
              'PRE'#199'O 5')
            TabOrder = 7
            OnChange = dbSelecaoChange
            OnClick = dbSelecaoClick
            OnExit = dbSelecaoExit
          end
          object dbPrecoUnitario: TDBEdit
            Left = 487
            Top = 120
            Width = 115
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            Color = clInfoBk
            DataField = 'VALORUNITARIO'
            DataSource = dmOrcamento.dtsItemOrcamento
            Enabled = False
            TabOrder = 8
            OnExit = dbPrecoUnitarioExit
          end
          object dbVlTotal: TDBEdit
            Left = 616
            Top = 120
            Width = 137
            Height = 21
            Hint = 'Valor Total'
            TabStop = False
            Color = clBtnFace
            DataField = 'VALORTOTAL'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 9
            OnChange = dbVlTotalChange
          end
          object dbDesenho: TDBEdit
            Left = 126
            Top = 368
            Width = 737
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            CharCase = ecUpperCase
            DataField = 'DESENHO'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 11
            Visible = False
          end
          object dbMedida: TDBEdit
            Left = 126
            Top = 408
            Width = 737
            Height = 21
            CharCase = ecUpperCase
            DataField = 'MEDIDAS'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 12
            Visible = False
          end
          object dbValorQuilo: TDBEdit
            Left = 768
            Top = 72
            Width = 137
            Height = 21
            Hint = 'Valor por Quilo'
            Color = clInfoBk
            DataField = 'VALORQUILO'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 16
            Visible = False
          end
          object dbDesconto: TDBEdit
            Left = 144
            Top = 172
            Width = 129
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            DataField = 'PERCENTUALDESCONTO'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 14
            OnExit = dbDescontoExit
          end
          object dbValorDesconto: TDBEdit
            Left = 802
            Top = 24
            Width = 129
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            DataField = 'VALORDESCONTO'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 15
            Visible = False
          end
          object DBEdit1: TDBEdit
            Left = 16
            Top = 172
            Width = 121
            Height = 21
            DataField = 'PESOLIQUIDO'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 13
          end
          object txtVlrTotalDesc: TEdit
            Left = 760
            Top = 120
            Width = 121
            Height = 21
            Enabled = False
            TabOrder = 10
            Visible = False
          end
          object dbe_CODIGOAUXILIAR: TDBEdit
            Left = 16
            Top = 56
            Width = 162
            Height = 21
            Hint = 'C'#243'digo Auxiliar'
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODIGOAUXILIAR'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 0
            OnExit = dbe_CODIGOAUXILIARExit
          end
          object dbe_NOMEFANTASIA: TDBEdit
            Left = 184
            Top = 56
            Width = 449
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMEFANTASIA'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 1
            OnExit = dbe_CODIGOAUXILIARExit
          end
          object dbe_CODUNDCONTROLE: TDBEdit
            Left = 648
            Top = 56
            Width = 105
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            DataField = 'CODUND'
            DataSource = dmOrcamento.dtsItemOrcamento
            TabOrder = 2
          end
        end
      end
      object tbsAcess: TTabSheet
        Caption = 'Acess'#243'rios'
        ImageIndex = 4
        OnShow = tbsAcessShow
        object JvNetscapeSplitter1: TJvNetscapeSplitter
          Left = 467
          Top = 0
          Height = 638
          Align = alRight
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitLeft = 486
          ExplicitHeight = 418
        end
        object JvNetscapeSplitter2: TJvNetscapeSplitter
          Left = 923
          Top = 0
          Height = 638
          Align = alRight
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitLeft = 942
          ExplicitHeight = 418
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 467
          Height = 638
          CustomHint = dmPrincipal.BalloonHint1
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Label23: TLabel
            Left = 0
            Top = 0
            Width = 51
            Height = 13
            CustomHint = dmPrincipal.BalloonHint1
            Align = alTop
            Caption = ' Padr'#245'es'
            Color = clBlack
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = False
          end
          object JvLabel1: TJvLabel
            Left = 0
            Top = 625
            Width = 337
            Height = 13
            CustomHint = dmPrincipal.BalloonHint1
            Align = alBottom
            Alignment = taCenter
            Caption = 'Confirme, sempre, para recalcular e gravar as informa'#231#245'es.'
            Color = clSilver
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = True
            WordWrap = True
            HotTrackFont.Charset = DEFAULT_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -11
            HotTrackFont.Name = 'MS Sans Serif'
            HotTrackFont.Style = []
          end
          object cxGrid1: TcxGrid
            Left = 0
            Top = 13
            Width = 467
            Height = 568
            CustomHint = dmPrincipal.BalloonHint1
            Align = alClient
            TabOrder = 0
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dmOrcamento.dtsPadrao
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.Deleting = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxGridDBTableView1SEL: TcxGridDBColumn
                DataBinding.FieldName = 'SEL'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                Visible = False
                Width = 20
              end
              object cxGridDBTableView1ID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                Visible = False
                Options.Editing = False
              end
              object cxGridDBTableView1Descricao: TcxGridDBColumn
                DataBinding.FieldName = 'Descricao'
                Options.Editing = False
                Width = 222
              end
              object cxGridDBTableView1Valor: TcxGridDBColumn
                DataBinding.FieldName = 'Valor'
                Options.Editing = False
                Width = 72
              end
              object cxGridDBTableView1qtde: TcxGridDBColumn
                Caption = 'Qtde.'
                DataBinding.FieldName = 'qtde'
                Width = 66
              end
              object cxGridDBTableView1tot: TcxGridDBColumn
                Caption = 'Total'
                DataBinding.FieldName = 'tot'
                Options.Editing = False
                Width = 82
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object Panel4: TPanel
            Left = 0
            Top = 581
            Width = 467
            Height = 44
            CustomHint = dmPrincipal.BalloonHint1
            Align = alBottom
            TabOrder = 1
            object btnAcessPadOk: TJvXPButton
              Left = 2
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Salvar'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 0
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
                097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
                72650041646F62652046697265776F726B734FB31F4E000002EC49444154384F
                AD935D48537114C08FCEED6D1826A8F30B1F52105BF621A10F411896B027A174
                62A815D3A27A705031B5B24C4B2DFB323FA366339D1B2E2CB3C4088DA2462F69
                1F04CD1E4452902D92C2C03C9D736F77DEB9DB4BF4871FF7FECFFEE7C739E7FE
                0788F85F510CCA197D37BAD6FCCABCA9EC65D956D3B86943FBF376ADD23909C5
                2053FDBA7A87E199E1A17E44FF3DE14102EA0675A873E930C995E44B1B48B367
                39B2B628E5050598A217456DA923A9A819D020D801A197E821EE1056C0306B18
                46582330B62BB66A756EC086C91BCFB3470D4521F4533223096D040B6F12D788
                66C0D09650D45CD4D4CBF30364854F0B0FC70DC7892207219775135D80192D19
                58D15F81169705E33BE2111A286E819D41C2C6BE466DFAE3741F38E980928C5A
                555D50A1C7E3A1E388733FE650DBAC45A8A7DF4EC204D0628F5F987B3FB72072
                3032B84D96DD22A8CDD2EE527609CBE03220D450BC8EA8264A6023855784FA7B
                FA36FF47E823EE123C3396D1DC34751A9CFA3CC52E1C9B1E43384BF15AE20C51
                4598E0107BFCC24467A253E5500995A96FAB11AED2A1CB44ABF82CB795B30B97
                7F2D63667726B729CA4E119584096AD9E317EAFA74FD2A3B09A9AAE49E6474BF
                75A3FB831BB31DD94205531EB13AFB845D9471BBFCE4762DC43EA8618F5F18DE
                11DEA4EA25210D1F3A018D6346CE47AFCF8B9D8F3A71F1DB227AE7BD98D29A22
                4A58C6ADF2FB716237F0805784EA4A754E8835449C1909F99EE50FE5E3D2D725
                5C985F40DF8C0F1B9E3488ED493286DF8FC2326C867501425A6134B7F7C2C5E5
                B95D27CE53A54E23CE7E9CC5C9379318D314230A2599D46E210CFB3DD28BB0D9
                0F3970850EDC20F8833411F4358B6DC558622B1193E532AECE043F613DA4290A
                85C041300B97F512C1FF82737F12E595F19E8565C4362808C8976FFCC13D5004
                C7E00B9CA604BE1AFC6409C34233B1173E4106EC0ACA5D1D90A08946431E9C80
                5218A74A66081F1C806930C2286C872334F370C53CA5E06A68AD21A2FF2691A3
                18FC77107E034364849AF19183EB0000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAcessPadOkClick
            end
            object btnAcessPadCancelar: TJvXPButton
              Left = 27
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Cancelar'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 1
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
                72650041646F62652046697265776F726B734FB31F4E0000037049444154384F
                85936B48936D18C71F6D3373995BEAC8AD1D9E3DA65B20E696077AB677359130
                109651D487CE2EADD84A3B806916D68488FA5010947DC98E4492259465262B33
                A35C5674848CCECD0ED4FB66A91DFE5DF798A2BD4683DF9EEBFADFD7F57FEEE7
                3E700086C5999323714AA5B2C2D85873615CDC6467545474BED52A1DAE96F13F
                61C1D2A511850643BA5BA1D8BE4E2E6F2B532A03E54A65D77AB9BCDDA350EC2E
                E279AB2B2F2FEAF7BE21894B14E3DD3ADDAED29818EC11045C58B408B777EEC4
                1DE2E29225D8376102368C19038F565BB32C2363FCE0DE8160B1282A56EB74CD
                5BA45234A4A5E1754D0D3EB7B7E3536B2B3E129FFD7E741D3B86C6CC4C544924
                58ADD5DE2CC8CCD40C318AAFA8085B250887BD9191389F9080CECA4A3C2A2F47
                9BCD061FCFC3A7D7A34D14F1A0B4144FBC5E3469B5D8161181129E6F9A69B747
                0C18AD341AA76E542A514BA9DF6AC5AD9C1C5C21D3CB945F215A0916B78C1C89
                8EEC6CF8A74DC3A9F07054C6C6C29D94349B6B6AE2B83CAB55B286E7ABF78C1A
                85462A6E1E3D1ABE90C10DA223048B99C6C67CB44ECD64544DB35AA7D79F260F
                29B730355551A656DF3A4205ADE9E978D1D080377575089C3881B7B5B5781782
                C54C0BD0D8D3FA7AB4D03A1EA79E0A95AAD39592A2E556188D199B1312DED691
                783B3F9FBEF4EFBF0F84CFE1C019EAF12A951F8A4C262B576434A69351D75912
                EF3A9DF8FAFD3BBEF4F5A1BBB717DDEC3918D27ABE7DC3F39E1E5CB6DB71917A
                AAC8A8D06412B9399326C9CBD5EA8E736161B84367E76A5919AE1517C3EF76E3
                A6C7838E102C66DAF5B56B71A9A404ED1A4D70BD36A9548FE7A7A468389B284A
                8A797EEF51990CCF68E025F12FD147FC24821B1B8A99F61F11205E11276967D7
                E8F527CD369B34B8FD8B4D26BB77DC38DC0F1576133F887E937E98F685602FEA
                24B6D391712525CDE2DEBFA78C951414842F178403FBC68EC53B92D89B7B09D6
                C866C26031D3199F8843748DDC06C3399DC311BCC84123C63F5959312B04A1B1
                9ACC5E30F90FB0CF3A2897C32308D767582CEAFEFEE05F3F0EB339CE9598B8A3
                4AA5423D1DBA7B74EF5ED226BC221ED2FD3A1B1D8D6DB404458989FB73CDE601
                13C6102346FCF4E9D2B913279A69DA5B376A342D64FA9A086CD268AE790C861D
                F34CA6AC54518CFCBD6F4832182E3777C4148B45B6203939756172B2C5969626
                8BCECE960C570B80FB05BD12B79D2E1F3A170000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAcessPadCancelarClick
            end
            object btnOutrosProd: TJvXPButton
              Left = 65
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Adicionar Acess'#243'rio de Outro Produto'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 2
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C0000031549444154384F85925D4CD3571887CF9D17DE79AB59A28B575ECC
                CD2C4606C6290571388355B338A2041333E36E361C6E3210F928AB80C2AC10A6
                C6CA47B164C2362C50F96AAB1610285BEB4041B013021D03AB7C14C7A6CFCEF9
                0F8C311ADFE497F79CE4FD3DEF7B3EC4A613F5AB33EB0633F4C59D1E7D51FBCC
                4E939BB8336EB617DE605FB19B1D052EB6E63A88CE6D25CAD882CED832B3E5BB
                164FC2B9F68CC82CFB6A117EBC8E7B21C8720528F53EC2E19FC5F520847338A4
                AD9BEECF50DFFF885F7E9FE08AF74F0CD7064828F35072DDCF87190D88B0341B
                2A44A299655FD6F076BA9DF7F26EB2B9B887B8F23BECB93CC8D6F33E361476B0
                26A79515C76C2C396CC53F39C7C613F5FF03A69E817B7896724F80ECC621F655
                F88839F71B3B4AFBD8651940F78397FD161F4935BDA45EEDA3C831887BE82111
                E912B0FE88A5B96B1206A7A0B27F9EB6C053FCD3303CFD94AEB1396E8DCCD237
                1EA2F3C13415B2414AED5D690E62ED1E61437265B390B16A536AB5BDA6F7316E
                69367685C8B9354DDAF549929BC6F8DCF60707AEDC636F451FBBCD5E2C5D014C
                ADF779FFAB2ABBF20A5DB6CA6265D851ABFD624F90EA817F246496939D53A4BB
                26486E1CE570AD9F035503986E0430D48FB03EE9AA4D7974D91E21A20CD784DE
                D4A641C2BFB6DA4FB73DC4DCFB84D33D210C1D41521DE3243504303AA7E4F841
                C253723B54EDCE4221F4DFCB9502EC3ADB2E3ECA736890886FACF60CE72467BC
                7F93DF3D43965B4EE2FC9744733C9106C1679796127352F0F129511457F00220
                36DFA94941361EABAA3B543D84C9374FAA738EF80B7B49BC2838EF158CCE9572
                C1273858A6418A35C0EEA205C029D77348D8B7B5CCCBFFF149D9183AD9B9DCB7
                949FFAD76A7FE6E7FE77A9B8BD8C6DB902119DD3A84194A217A42E36E2B88D5F
                1FC3A79671A27204DDA35F68E6C5E81E3BA21D4503BC2C05FB40BE71C1CDBF48
                A89A609B2C948391D92434B3CA6A1F9BF71A80928C55E1C9950DFA923BC41863
                892F11181A056EFF512DABBD2E4DFCF84AF3A2D45DE8329B839159B7894C11E6
                D87CA19D5B75D6CC42BCA58ADE14EF48AD935ABE901725CD42FC0768BF4A70AE
                26EBB20000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnOutrosProdClick
            end
            object btnExcluirOutrosProd: TJvXPButton
              Left = 89
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Excluir'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 3
              AutoGray = False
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
              OnClick = btnExcluirOutrosProdClick
            end
            object btImportarPrd: TJvXPButton
              Left = 113
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Importar Produtos'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 4
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                8649444154384FA592810D80200C0419C54D5CC58D1CC1511CC55194579FBC85
                22E225179AD66F4824743045F7FBFC0CC3B4BAC40E6D98BA60B85CA51B3EE7A3
                342860BD4AAD727971084A7D9AC2804DDC44D180FA08030E2C1AA25B3483438B
                06D55F37A07334C16637AD0BDCEF6A0B86FB04AF0BEC6F54F4B16570D06A46E9
                297B9A5B867000949273B86E9026940000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btImportarPrdClick
            end
            object btnExportarEstrutura: TJvXPButton
              Left = 137
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Salvar Estrutura Padr'#227'o'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 5
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000001
                5B49444154384F63F0CEE8FDEF99D6F5DF3DB9EDBF6B42F37FE7B8FAFF8ED135
                FF1D222BFEDB8595FEB70929FC6F1598F7DFC22FFBBFB94FFA7F53CF94FFC6EE
                09FF0D5D62FFEB3B45FE071BB0F1D095FFEB0F5EFAFFEBCA31A2F0DCF507FFCF
                59BB1FD50047DF18AC8AB161905A0C037A166CFDFFEFF72FA27076DD14EC0660
                B30D1BC6690036DBB0E141EC82CF178F62B511197F3C7F18B7019D7337FD6F9B
                B5FE7FF3F435FF1BA6ACFC5F3B71D9FFAABEC5FFCBBB16FC2F699FFBBFB065D6
                FFBCC6E9F80DF0CBEE03A74A97B886FF0E5155FF6D438B812931179C0A8D3D12
                FF9BB8C5E137C02BA3E7FF97AF3FFEBF79F3E6FF8D1B37FE7FF8F0E1FF8F1F3F
                FEBF7AF5EAFFCB576FFE1B3847633760D196E370034020AF69F6FFB4CA892806
                7CFBF60DBB015D0B7680F3C2824D47E106C0BC40D000A086F9A0DCD8316FDBFF
                75FB2F1265004A6602018FD4CEF9C8D9F9CC993338316A768EFC0F00E7F5F8C8
                D87AB0AF0000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnExportarEstruturaClick
            end
          end
        end
        object Panel5: TPanel
          Left = 933
          Top = 0
          Width = 156
          Height = 638
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 1
          object Panel14: TPanel
            Left = 0
            Top = 0
            Width = 156
            Height = 638
            Align = alClient
            TabOrder = 0
            object Label25: TLabel
              Left = 1
              Top = 1
              Width = 154
              Height = 13
              Align = alTop
              Caption = ' Totais'
              Color = clBlack
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWhite
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
              ExplicitWidth = 40
            end
            object Label28: TLabel
              Left = 25
              Top = 51
              Width = 112
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'Acess'#243'rios Padr'#245'es'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label29: TLabel
              Left = 36
              Top = 106
              Width = 101
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'Acess'#243'rios Extras'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label30: TLabel
              Left = 72
              Top = 187
              Width = 65
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'Pre'#231'o Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Bevel1: TBevel
              Left = 11
              Top = 173
              Width = 145
              Height = 9
              Shape = bsTopLine
            end
            object edtVlrPad: TJvValidateEdit
              Left = 16
              Top = 67
              Width = 121
              Height = 21
              Color = clSilver
              CriticalPoints.MaxValueIncluded = False
              CriticalPoints.MinValueIncluded = False
              DisplayFormat = dfCurrency
              DecimalPlaces = 2
              EditText = '0,00'
              ReadOnly = True
              TabOrder = 0
            end
            object edtVlrExt: TJvValidateEdit
              Left = 16
              Top = 123
              Width = 121
              Height = 21
              Color = clSilver
              CriticalPoints.MaxValueIncluded = False
              CriticalPoints.MinValueIncluded = False
              DisplayFormat = dfCurrency
              DecimalPlaces = 2
              EditText = '0,00'
              ReadOnly = True
              TabOrder = 1
            end
            object edtVlrTot: TJvValidateEdit
              Left = 16
              Top = 202
              Width = 121
              Height = 21
              Color = clSilver
              CriticalPoints.MaxValueIncluded = False
              CriticalPoints.MinValueIncluded = False
              DisplayFormat = dfCurrency
              DecimalPlaces = 2
              EditText = '0,00'
              ReadOnly = True
              TabOrder = 2
            end
          end
        end
        object Panel6: TPanel
          Left = 477
          Top = 0
          Width = 446
          Height = 638
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 2
          object Label24: TLabel
            Left = 0
            Top = 0
            Width = 40
            Height = 13
            Align = alTop
            Caption = ' Extras'
            Color = clBlack
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = False
          end
          object Panel7: TPanel
            Left = 0
            Top = 547
            Width = 446
            Height = 91
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label26: TLabel
              Left = 8
              Top = 4
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
            end
            object Label27: TLabel
              Left = 8
              Top = 44
              Width = 63
              Height = 13
              Caption = 'Valor Original'
            end
            object Label31: TLabel
              Left = 127
              Top = 44
              Width = 28
              Height = 13
              Caption = 'Qtde.'
            end
            object Label32: TLabel
              Left = 238
              Top = 44
              Width = 93
              Height = 13
              Caption = 'Total (C/ desconto)'
            end
            object edtDescri: TDBEdit
              Left = 8
              Top = 19
              Width = 329
              Height = 21
              DataField = 'Descricao'
              DataSource = dmOrcamento.dtsExtra
              TabOrder = 0
            end
            object edtVlr: TDBEdit
              Left = 8
              Top = 59
              Width = 99
              Height = 21
              DataField = 'VALORORIGINAL'
              DataSource = dmOrcamento.dtsExtra
              TabOrder = 1
            end
            object edtQtde: TDBEdit
              Left = 127
              Top = 59
              Width = 99
              Height = 21
              DataField = 'qtde'
              DataSource = dmOrcamento.dtsExtra
              TabOrder = 2
            end
            object edtTotal: TDBEdit
              Left = 238
              Top = 59
              Width = 99
              Height = 21
              TabStop = False
              Color = clSilver
              DataField = 'TOTAL'
              DataSource = dmOrcamento.dtsExtra
              ReadOnly = True
              TabOrder = 3
            end
            object ToolBar1: TToolBar
              Left = 343
              Top = 2
              Width = 101
              Height = 87
              Align = alRight
              ButtonHeight = 87
              ButtonWidth = 33
              Caption = 'ToolBar1'
              TabOrder = 4
              object Panel13: TPanel
                Left = 0
                Top = 0
                Width = 185
                Height = 87
                Align = alClient
                TabOrder = 0
                object btnAcessNovo: TJvXPButton
                  Left = 16
                  Top = 16
                  Width = 22
                  Height = 22
                  Hint = 'Novo'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 0
                  AutoGray = False
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                    0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                    5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
                    8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
                    314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
                    0049454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAcessNovoClick
                end
                object btnAcessEditar: TJvXPButton
                  Left = 42
                  Top = 16
                  Width = 22
                  Height = 22
                  Hint = 'Editar'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 1
                  AutoGray = False
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
                    000000200806000000737A7AF4000000206348524D00007A25000080830000F9
                    FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
                    7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
                    F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
                    400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
                    822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
                    1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
                    42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
                    7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
                    4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
                    743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
                    3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
                    7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
                    4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
                    CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
                    C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
                    4E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAcessEditarClick
                end
                object btnAcessExcluir: TJvXPButton
                  Left = 68
                  Top = 16
                  Width = 22
                  Height = 22
                  Hint = 'Excluir'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 2
                  AutoGray = False
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                    0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                    D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
                    67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
                    01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
                    A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
                    40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
                    BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
                    A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
                    1AB30000000049454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAcessExcluirClick
                end
                object btnAcessOk: TJvXPButton
                  Left = 16
                  Top = 45
                  Width = 22
                  Height = 22
                  Hint = 'Salvar'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 3
                  AutoGray = False
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                    0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
                    097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
                    72650041646F62652046697265776F726B734FB31F4E000002EC49444154384F
                    AD935D48537114C08FCEED6D1826A8F30B1F52105BF621A10F411896B027A174
                    62A815D3A27A705031B5B24C4B2DFB323FA366339D1B2E2CB3C4088DA2462F69
                    1F04CD1E4452902D92C2C03C9D736F77DEB9DB4BF4871FF7FECFFEE7C739E7FE
                    0788F85F510CCA197D37BAD6FCCABCA9EC65D956D3B86943FBF376ADD23909C5
                    2053FDBA7A87E199E1A17E44FF3DE14102EA0675A873E930C995E44B1B48B367
                    39B2B628E5050598A217456DA923A9A819D020D801A197E821EE1056C0306B18
                    46582330B62BB66A756EC086C91BCFB3470D4521F4533223096D040B6F12D788
                    66C0D09650D45CD4D4CBF30364854F0B0FC70DC7892207219775135D80192D19
                    58D15F81169705E33BE2111A286E819D41C2C6BE466DFAE3741F38E980928C5A
                    555D50A1C7E3A1E388733FE650DBAC45A8A7DF4EC204D0628F5F987B3FB72072
                    3032B84D96DD22A8CDD2EE527609CBE03220D450BC8EA8264A6023855784FA7B
                    FA36FF47E823EE123C3396D1DC34751A9CFA3CC52E1C9B1E43384BF15AE20C51
                    4598E0107BFCC24467A253E5500995A96FAB11AED2A1CB44ABF82CB795B30B97
                    7F2D63667726B729CA4E119584096AD9E317EAFA74FD2A3B09A9AAE49E6474BF
                    75A3FB831BB31DD94205531EB13AFB845D9471BBFCE4762DC43EA8618F5F18DE
                    11DEA4EA25210D1F3A018D6346CE47AFCF8B9D8F3A71F1DB227AE7BD98D29A22
                    4A58C6ADF2FB716237F0805784EA4A754E8835449C1909F99EE50FE5E3D2D725
                    5C985F40DF8C0F1B9E3488ED493286DF8FC2326C867501425A6134B7F7C2C5E5
                    B95D27CE53A54E23CE7E9CC5C9379318D314230A2599D46E210CFB3DD28BB0D9
                    0F3970850EDC20F8833411F4358B6DC558622B1193E532AECE043F613DA4290A
                    85C041300B97F512C1FF82737F12E595F19E8565C4362808C8976FFCC13D5004
                    C7E00B9CA604BE1AFC6409C34233B1173E4106EC0ACA5D1D90A08946431E9C80
                    5218A74A66081F1C806930C2286C872334F370C53CA5E06A68AD21A2FF2691A3
                    18FC77107E034364849AF19183EB0000000049454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAcessOkClick
                end
                object btnAcessCancelar: TJvXPButton
                  Left = 42
                  Top = 45
                  Width = 22
                  Height = 22
                  Hint = 'Cancelar'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 4
                  AutoGray = False
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
                    72650041646F62652046697265776F726B734FB31F4E0000037049444154384F
                    85936B48936D18C71F6D3373995BEAC8AD1D9E3DA65B20E696077AB677359130
                    109651D487CE2EADD84A3B806916D68488FA5010947DC98E4492259465262B33
                    A35C5674848CCECD0ED4FB66A91DFE5DF798A2BD4683DF9EEBFADFD7F57FEEE7
                    3E700086C5999323714AA5B2C2D85873615CDC6467545474BED52A1DAE96F13F
                    61C1D2A511850643BA5BA1D8BE4E2E6F2B532A03E54A65D77AB9BCDDA350EC2E
                    E279AB2B2F2FEAF7BE21894B14E3DD3ADDAED29818EC11045C58B408B777EEC4
                    1DE2E29225D8376102368C19038F565BB32C2363FCE0DE8160B1282A56EB74CD
                    5BA45234A4A5E1754D0D3EB7B7E3536B2B3E129FFD7E741D3B86C6CC4C544924
                    58ADD5DE2CC8CCD40C318AAFA8085B250887BD9191389F9080CECA4A3C2A2F47
                    9BCD061FCFC3A7D7A34D14F1A0B4144FBC5E3469B5D8161181129E6F9A69B747
                    0C18AD341AA76E542A514BA9DF6AC5AD9C1C5C21D3CB945F215A0916B78C1C89
                    8EEC6CF8A74DC3A9F07054C6C6C29D94349B6B6AE2B83CAB55B286E7ABF78C1A
                    85462A6E1E3D1ABE90C10DA223048B99C6C67CB44ECD64544DB35AA7D79F260F
                    29B730355551A656DF3A4205ADE9E978D1D080377575089C3881B7B5B5781782
                    C54C0BD0D8D3FA7AB4D03A1EA79E0A95AAD39592A2E556188D199B1312DED691
                    783B3F9FBEF4EFBF0F84CFE1C019EAF12A951F8A4C262B576434A69351D75912
                    EF3A9DF8FAFD3BBEF4F5A1BBB717DDEC3918D27ABE7DC3F39E1E5CB6DB71917A
                    AAC8A8D06412B9399326C9CBD5EA8E736161B84367E76A5919AE1517C3EF76E3
                    A6C7838E102C66DAF5B56B71A9A404ED1A4D70BD36A9548FE7A7A468389B284A
                    8A797EEF51990CCF68E025F12FD147FC24821B1B8A99F61F11205E11276967D7
                    E8F527CD369B34B8FD8B4D26BB77DC38DC0F1576133F887E937E98F685602FEA
                    24B6D391712525CDE2DEBFA78C951414842F178403FBC68EC53B92D89B7B09D6
                    C866C26031D3199F8843748DDC06C3399DC311BCC84123C63F5959312B04A1B1
                    9ACC5E30F90FB0CF3A2897C32308D767582CEAFEFEE05F3F0EB339CE9598B8A3
                    4AA5423D1DBA7B74EF5ED226BC221ED2FD3A1B1D8D6DB404458989FB73CDE601
                    13C6102346FCF4E9D2B913279A69DA5B376A342D64FA9A086CD268AE790C861D
                    F34CA6AC54518CFCBD6F4832182E3777C4148B45B6203939756172B2C5969626
                    8BCECE960C570B80FB05BD12B79D2E1F3A170000000049454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAcessCancelarClick
                end
                object btnOutrosAces: TJvXPButton
                  Left = 68
                  Top = 45
                  Width = 22
                  Height = 22
                  Hint = 'Adicionar Acess'#243'rio de Outro Produto'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 5
                  AutoGray = False
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                    0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                    1974455874536F6674776172650041646F626520496D616765526561647971C9
                    653C0000031549444154384F85925D4CD3571887CF9D17DE79AB59A28B575ECC
                    CD2C4606C6290571388355B338A2041333E36E361C6E3210F928AB80C2AC10A6
                    C6CA47B164C2362C50F96AAB1610285BEB4041B013021D03AB7C14C7A6CFCEF9
                    0F8C311ADFE497F79CE4FD3DEF7B3EC4A613F5AB33EB0633F4C59D1E7D51FBCC
                    4E939BB8336EB617DE605FB19B1D052EB6E63A88CE6D25CAD882CED832B3E5BB
                    164FC2B9F68CC82CFB6A117EBC8E7B21C8720528F53EC2E19FC5F520847338A4
                    AD9BEECF50DFFF885F7E9FE08AF74F0CD7064828F35072DDCF87190D88B0341B
                    2A44A299655FD6F076BA9DF7F26EB2B9B887B8F23BECB93CC8D6F33E361476B0
                    26A79515C76C2C396CC53F39C7C613F5FF03A69E817B7896724F80ECC621F655
                    F88839F71B3B4AFBD8651940F78397FD161F4935BDA45EEDA3C831887BE82111
                    E912B0FE88A5B96B1206A7A0B27F9EB6C053FCD3303CFD94AEB1396E8DCCD237
                    1EA2F3C13415B2414AED5D690E62ED1E61437265B390B16A536AB5BDA6F7316E
                    69367685C8B9354DDAF549929BC6F8DCF60707AEDC636F451FBBCD5E2C5D014C
                    ADF779FFAB2ABBF20A5DB6CA6265D851ABFD624F90EA817F246496939D53A4BB
                    26486E1CE570AD9F035503986E0430D48FB03EE9AA4D7974D91E21A20CD784DE
                    D4A641C2BFB6DA4FB73DC4DCFB84D33D210C1D41521DE3243504303AA7E4F841
                    C253723B54EDCE4221F4DFCB9502EC3ADB2E3ECA736890886FACF60CE72467BC
                    7F93DF3D43965B4EE2FC9744733C9106C1679796127352F0F129511457F00220
                    36DFA94941361EABAA3B543D84C9374FAA738EF80B7B49BC2838EF158CCE9572
                    C1273858A6418A35C0EEA205C029D77348D8B7B5CCCBFFF149D9183AD9B9DCB7
                    949FFAD76A7FE6E7FE77A9B8BD8C6DB902119DD3A84194A217A42E36E2B88D5F
                    1FC3A79671A27204DDA35F68E6C5E81E3BA21D4503BC2C05FB40BE71C1CDBF48
                    A89A609B2C948391D92434B3CA6A1F9BF71A80928C55E1C9950DFA923BC41863
                    892F11181A056EFF512DABBD2E4DFCF84AF3A2D45DE8329B839159B7894C11E6
                    D87CA19D5B75D6CC42BCA58ADE14EF48AD935ABE901725CD42FC0768BF4A70AE
                    26EBB20000000049454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnOutrosAcesClick
                end
              end
            end
          end
          object cxGrid2: TcxGrid
            Left = 0
            Top = 13
            Width = 446
            Height = 534
            Align = alClient
            TabOrder = 1
            object cxGridDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dmOrcamento.dtsExtra
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.Deleting = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxGridDBTableView2SEL: TcxGridDBColumn
                DataBinding.FieldName = 'SEL'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                Visible = False
                Width = 20
              end
              object cxGridDBTableView2ID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                Visible = False
                Options.Editing = False
              end
              object cxGridDBTableView2Descricao: TcxGridDBColumn
                DataBinding.FieldName = 'Descricao'
                Options.Editing = False
                Width = 213
              end
              object cxGridDBTableView2Valor: TcxGridDBColumn
                DataBinding.FieldName = 'Valor'
                Options.Editing = False
                Width = 78
              end
              object cxGridDBTableView2qtde: TcxGridDBColumn
                Caption = 'Qtde.'
                DataBinding.FieldName = 'qtde'
                Options.Editing = False
                Width = 75
              end
              object cxGridDBTableView2TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'TOTAL'
                Options.Editing = False
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxGridDBTableView2
            end
          end
        end
      end
      object tsBarramento: TTabSheet
        Caption = 'Barramentos'
        ImageIndex = 5
        OnShow = tsBarramentoShow
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Panel8: TPanel
          Left = 0
          Top = 0
          Width = 933
          Height = 638
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Label36: TLabel
            Left = 0
            Top = 0
            Width = 75
            Height = 13
            Align = alTop
            Caption = ' Barramentos'
            Color = clBlack
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object JvLabel5: TJvLabel
            Left = 0
            Top = 625
            Width = 337
            Height = 13
            Align = alBottom
            Alignment = taCenter
            Caption = 'Confirme, sempre, para recalcular e gravar as informa'#231#245'es.'
            Color = clSilver
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = True
            WordWrap = True
            HotTrackFont.Charset = DEFAULT_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -11
            HotTrackFont.Name = 'MS Sans Serif'
            HotTrackFont.Style = []
          end
          object cxGrid3: TcxGrid
            Left = 0
            Top = 13
            Width = 933
            Height = 568
            Align = alClient
            TabOrder = 0
            object cxGridDBTableView3: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dmOrcamento.dtsBarramentos
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.Deleting = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxGridDBTableView3Column1: TcxGridDBColumn
                DataBinding.FieldName = 'SEL'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ValueChecked = 1
                Properties.ValueUnchecked = 0
                Options.ShowCaption = False
                Width = 20
              end
              object cxGridDBTableView3descricao: TcxGridDBColumn
                DataBinding.FieldName = 'descricao'
                Options.Editing = False
                Width = 349
              end
              object cxGridDBTableView3valor: TcxGridDBColumn
                DataBinding.FieldName = 'valor'
                Options.Editing = False
              end
              object cxGridDBTableView3qtde: TcxGridDBColumn
                DataBinding.FieldName = 'qtde'
              end
              object cxGridDBTableView3TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'TOTAL'
                Options.Editing = False
                Width = 121
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = cxGridDBTableView3
            end
          end
          object Panel9: TPanel
            Left = 0
            Top = 581
            Width = 933
            Height = 44
            Align = alBottom
            TabOrder = 1
            object btSalvarBarramento: TJvXPButton
              Left = 0
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Salvar'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 0
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
                097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
                72650041646F62652046697265776F726B734FB31F4E000002EC49444154384F
                AD935D48537114C08FCEED6D1826A8F30B1F52105BF621A10F411896B027A174
                62A815D3A27A705031B5B24C4B2DFB323FA366339D1B2E2CB3C4088DA2462F69
                1F04CD1E4452902D92C2C03C9D736F77DEB9DB4BF4871FF7FECFFEE7C739E7FE
                0788F85F510CCA197D37BAD6FCCABCA9EC65D956D3B86943FBF376ADD23909C5
                2053FDBA7A87E199E1A17E44FF3DE14102EA0675A873E930C995E44B1B48B367
                39B2B628E5050598A217456DA923A9A819D020D801A197E821EE1056C0306B18
                46582330B62BB66A756EC086C91BCFB3470D4521F4533223096D040B6F12D788
                66C0D09650D45CD4D4CBF30364854F0B0FC70DC7892207219775135D80192D19
                58D15F81169705E33BE2111A286E819D41C2C6BE466DFAE3741F38E980928C5A
                555D50A1C7E3A1E388733FE650DBAC45A8A7DF4EC204D0628F5F987B3FB72072
                3032B84D96DD22A8CDD2EE527609CBE03220D450BC8EA8264A6023855784FA7B
                FA36FF47E823EE123C3396D1DC34751A9CFA3CC52E1C9B1E43384BF15AE20C51
                4598E0107BFCC24467A253E5500995A96FAB11AED2A1CB44ABF82CB795B30B97
                7F2D63667726B729CA4E119584096AD9E317EAFA74FD2A3B09A9AAE49E6474BF
                75A3FB831BB31DD94205531EB13AFB845D9471BBFCE4762DC43EA8618F5F18DE
                11DEA4EA25210D1F3A018D6346CE47AFCF8B9D8F3A71F1DB227AE7BD98D29A22
                4A58C6ADF2FB716237F0805784EA4A754E8835449C1909F99EE50FE5E3D2D725
                5C985F40DF8C0F1B9E3488ED493286DF8FC2326C867501425A6134B7F7C2C5E5
                B95D27CE53A54E23CE7E9CC5C9379318D314230A2599D46E210CFB3DD28BB0D9
                0F3970850EDC20F8833411F4358B6DC558622B1193E532AECE043F613DA4290A
                85C041300B97F512C1FF82737F12E595F19E8565C4362808C8976FFCC13D5004
                C7E00B9CA604BE1AFC6409C34233B1173E4106EC0ACA5D1D90A08946431E9C80
                5218A74A66081F1C806930C2286C872334F370C53CA5E06A68AD21A2FF2691A3
                18FC77107E034364849AF19183EB0000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btSalvarBarramentoClick
            end
            object btCancelarBarramento: TJvXPButton
              Left = 23
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Cancelar'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 1
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
                72650041646F62652046697265776F726B734FB31F4E0000037049444154384F
                85936B48936D18C71F6D3373995BEAC8AD1D9E3DA65B20E696077AB677359130
                109651D487CE2EADD84A3B806916D68488FA5010947DC98E4492259465262B33
                A35C5674848CCECD0ED4FB66A91DFE5DF798A2BD4683DF9EEBFADFD7F57FEEE7
                3E700086C5999323714AA5B2C2D85873615CDC6467545474BED52A1DAE96F13F
                61C1D2A511850643BA5BA1D8BE4E2E6F2B532A03E54A65D77AB9BCDDA350EC2E
                E279AB2B2F2FEAF7BE21894B14E3DD3ADDAED29818EC11045C58B408B777EEC4
                1DE2E29225D8376102368C19038F565BB32C2363FCE0DE8160B1282A56EB74CD
                5BA45234A4A5E1754D0D3EB7B7E3536B2B3E129FFD7E741D3B86C6CC4C544924
                58ADD5DE2CC8CCD40C318AAFA8085B250887BD9191389F9080CECA4A3C2A2F47
                9BCD061FCFC3A7D7A34D14F1A0B4144FBC5E3469B5D8161181129E6F9A69B747
                0C18AD341AA76E542A514BA9DF6AC5AD9C1C5C21D3CB945F215A0916B78C1C89
                8EEC6CF8A74DC3A9F07054C6C6C29D94349B6B6AE2B83CAB55B286E7ABF78C1A
                85462A6E1E3D1ABE90C10DA223048B99C6C67CB44ECD64544DB35AA7D79F260F
                29B730355551A656DF3A4205ADE9E978D1D080377575089C3881B7B5B5781782
                C54C0BD0D8D3FA7AB4D03A1EA79E0A95AAD39592A2E556188D199B1312DED691
                783B3F9FBEF4EFBF0F84CFE1C019EAF12A951F8A4C262B576434A69351D75912
                EF3A9DF8FAFD3BBEF4F5A1BBB717DDEC3918D27ABE7DC3F39E1E5CB6DB71917A
                AAC8A8D06412B9399326C9CBD5EA8E736161B84367E76A5919AE1517C3EF76E3
                A6C7838E102C66DAF5B56B71A9A404ED1A4D70BD36A9548FE7A7A468389B284A
                8A797EEF51990CCF68E025F12FD147FC24821B1B8A99F61F11205E11276967D7
                E8F527CD369B34B8FD8B4D26BB77DC38DC0F1576133F887E937E98F685602FEA
                24B6D391712525CDE2DEBFA78C951414842F178403FBC68EC53B92D89B7B09D6
                C866C26031D3199F8843748DDC06C3399DC311BCC84123C63F5959312B04A1B1
                9ACC5E30F90FB0CF3A2897C32308D767582CEAFEFEE05F3F0EB339CE9598B8A3
                4AA5423D1DBA7B74EF5ED226BC221ED2FD3A1B1D8D6DB404458989FB73CDE601
                13C6102346FCF4E9D2B913279A69DA5B376A342D64FA9A086CD268AE790C861D
                F34CA6AC54518CFCBD6F4832182E3777C4148B45B6203939756172B2C5969626
                8BCECE960C570B80FB05BD12B79D2E1F3A170000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btCancelarBarramentoClick
            end
            object btMarcarBarramento: TJvXPButton
              Left = 56
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Marcar todos'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 2
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C000001FF49444154384FA552414F1341141EC2851FC381C49BB684939A18
                1249B0461112ADF15C5113E289A32604A256292218758178335C501389174E12
                029290608CB05BB6DDB60B6D81B6BBB4DD8FF766B6A5906824BCEC376FE7EDFB
                BEF96666058033410E971F7F5CE878388D60BFF65FE05EE264EB025CE0F09C02
                AAFF80E71401B7247B7D8E1208DED72879D0751D9B9B0CE318748261249088DB
                486DED30919C4C715202012950413C6E42374C18948F9080B995866D15F069E9
                25DA2798C2020D0E6A02C9640A66C222247D58B02C1BB98C83B9957174BE15B8
                32A904DAFB6738D504A41DE4778AD8B677914E6F2395B291C9E4B097ADE0EBCA
                24BADE088488DCF9BA26D078066A82ABA302EBC632F6F365E4732538FBC0ECE2
                08BAC7046E8E0B74D3F76FAB13B237A8165502BE1D743D17E8A5663DF90B2803
                D12F3770FD95404F8C568F0ACCFF7C87325D0487DAF60907A111813E6ABC37D6
                82E8DC35F4D23BCFEFC49AF17D95C80E502CD0403716887C608A2FE09F41EC73
                08B78605C2E4241C6DC2ED6702775F34C14CFF46951C954A0704F51F5C6814F0
                D564CC2E0CA2EF29AD3A444EC89165FFE10B82EB5688ECE2C07565DF5F05387E
                AC4D23FC44C0CE6EA842959E4A55029E274BC7B6D0F1406DE134E17394C0C547
                9ACE0556656B81884698A2774DCECF47DED7C173EEBD3430B35B17A068259C3B
                25DA00884396F1ECED67C61E840000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btMarcarBarramentoClick
            end
            object btDesmarcarBarramento: TJvXPButton
              Left = 80
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Desmarcar todos'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 3
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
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
                4022C8000000B649444154384FA590410AC23010457B201742779A94AED4E3C4
                68413C8EA6160FE2413C81E0BA30CE0C248E1082490AAF24E1CFEB4F1B00A882
                5FBBF3FDD11F6FA0ADFB0BCAE2CC2B08E800E6390B9EF102BD77D1500A6DC7AF
                40150944831241672729C03A91508A4E36E03A91500A4D1FF502AE1309A5E06B
                D73450E62A0405FF602D056C8B8452540B7EAED01FF2AFC0335EB019DC930EC8
                4AD59471C8886BC7FB95B904684FD9ED697A07013E0BA4CD640900CD07380C3F
                35AE914BBC0000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btDesmarcarBarramentoClick
            end
            object btOutrosProdutos: TJvXPButton
              Left = 116
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Adicionar Acess'#243'rio de Outro Produto'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 4
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C0000031549444154384F85925D4CD3571887CF9D17DE79AB59A28B575ECC
                CD2C4606C6290571388355B338A2041333E36E361C6E3210F928AB80C2AC10A6
                C6CA47B164C2362C50F96AAB1610285BEB4041B013021D03AB7C14C7A6CFCEF9
                0F8C311ADFE497F79CE4FD3DEF7B3EC4A613F5AB33EB0633F4C59D1E7D51FBCC
                4E939BB8336EB617DE605FB19B1D052EB6E63A88CE6D25CAD882CED832B3E5BB
                164FC2B9F68CC82CFB6A117EBC8E7B21C8720528F53EC2E19FC5F520847338A4
                AD9BEECF50DFFF885F7E9FE08AF74F0CD7064828F35072DDCF87190D88B0341B
                2A44A299655FD6F076BA9DF7F26EB2B9B887B8F23BECB93CC8D6F33E361476B0
                26A79515C76C2C396CC53F39C7C613F5FF03A69E817B7896724F80ECC621F655
                F88839F71B3B4AFBD8651940F78397FD161F4935BDA45EEDA3C831887BE82111
                E912B0FE88A5B96B1206A7A0B27F9EB6C053FCD3303CFD94AEB1396E8DCCD237
                1EA2F3C13415B2414AED5D690E62ED1E61437265B390B16A536AB5BDA6F7316E
                69367685C8B9354DDAF549929BC6F8DCF60707AEDC636F451FBBCD5E2C5D014C
                ADF779FFAB2ABBF20A5DB6CA6265D851ABFD624F90EA817F246496939D53A4BB
                26486E1CE570AD9F035503986E0430D48FB03EE9AA4D7974D91E21A20CD784DE
                D4A641C2BFB6DA4FB73DC4DCFB84D33D210C1D41521DE3243504303AA7E4F841
                C253723B54EDCE4221F4DFCB9502EC3ADB2E3ECA736890886FACF60CE72467BC
                7F93DF3D43965B4EE2FC9744733C9106C1679796127352F0F129511457F00220
                36DFA94941361EABAA3B543D84C9374FAA738EF80B7B49BC2838EF158CCE9572
                C1273858A6418A35C0EEA205C029D77348D8B7B5CCCBFFF149D9183AD9B9DCB7
                949FFAD76A7FE6E7FE77A9B8BD8C6DB902119DD3A84194A217A42E36E2B88D5F
                1FC3A79671A27204DDA35F68E6C5E81E3BA21D4503BC2C05FB40BE71C1CDBF48
                A89A609B2C948391D92434B3CA6A1F9BF71A80928C55E1C9950DFA923BC41863
                892F11181A056EFF512DABBD2E4DFCF84AF3A2D45DE8329B839159B7894C11E6
                D87CA19D5B75D6CC42BCA58ADE14EF48AD935ABE901725CD42FC0768BF4A70AE
                26EBB20000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btOutrosProdutosClick
            end
            object btExcluirBarramento: TJvXPButton
              Left = 140
              Top = 10
              Width = 22
              Height = 22
              Hint = 'Excluir'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 5
              AutoGray = False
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
              OnClick = btExcluirBarramentoClick
            end
          end
        end
        object Panel10: TPanel
          Left = 933
          Top = 0
          Width = 156
          Height = 638
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 1
          object Label37: TLabel
            Left = 0
            Top = 0
            Width = 40
            Height = 13
            Align = alTop
            Caption = ' Totais'
            Color = clBlack
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object Label38: TLabel
            Left = 72
            Top = 179
            Width = 65
            Height = 13
            BiDiMode = bdRightToLeft
            Caption = 'Pre'#231'o Final'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentBiDiMode = False
            ParentFont = False
          end
          object Bevel2: TBevel
            Left = 8
            Top = 165
            Width = 145
            Height = 9
            Shape = bsTopLine
          end
          object DBEdit2: TDBEdit
            Left = 23
            Top = 194
            Width = 124
            Height = 21
            Hint = 'Valor Total'
            Color = clSilver
            DataField = 'TOTALGERAL'
            DataSource = dmOrcamento.dtsBarramentos
            ReadOnly = True
            TabOrder = 0
          end
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Hist'#243'rico'
        ImageIndex = 2
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Panel11: TPanel
          Left = 0
          Top = 41
          Width = 1089
          Height = 597
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object JvNetscapeSplitter3: TJvNetscapeSplitter
            Left = 1058
            Top = 0
            Width = 9
            Height = 597
            Align = alRight
            MinSize = 18
            Maximized = True
            Minimized = False
            ButtonCursor = crDefault
            ExplicitLeft = 1077
            ExplicitHeight = 418
            RestorePos = 350
          end
          object JvNetscapeSplitter4: TJvNetscapeSplitter
            Left = 1028
            Top = 0
            Width = 9
            Height = 597
            Align = alRight
            MinSize = 18
            Maximized = True
            Minimized = False
            ButtonCursor = crDefault
            ExplicitLeft = 725
            ExplicitTop = 1
            ExplicitHeight = 484
            RestorePos = 352
          end
          object pnlObsDigitada: TPanel
            Left = 0
            Top = 0
            Width = 1028
            Height = 597
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 0
            object JvLabel3: TJvLabel
              Left = 0
              Top = 0
              Width = 17
              Height = 158
              Align = alLeft
              Caption = 'Digita'#231#227'o Manual (Livre)  '
              Color = 50688
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = True
              Angle = 90
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -13
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
            end
            object memObsDigitada: TDBMemo
              Left = 17
              Top = 0
              Width = 1011
              Height = 597
              Align = alClient
              DataField = 'obsDigitada'
              DataSource = dmOrcamento.dtsItemOrcamento
              ScrollBars = ssVertical
              TabOrder = 0
            end
          end
          object pnlHistorico: TPanel
            Left = 1067
            Top = 0
            Width = 22
            Height = 597
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 1
            object JvLabel4: TJvLabel
              Left = 0
              Top = 0
              Width = 17
              Height = 182
              Align = alLeft
              Caption = 'Hist'#243'rico Final (Autom'#225'tico)  '
              Color = 8454143
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = True
              Angle = 90
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -13
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
            end
            object memHist: TDBMemo
              Left = 17
              Top = 0
              Width = 5
              Height = 597
              Align = alClient
              Color = clSilver
              DataField = 'HISTORICO'
              DataSource = dmPedido.dtsItemPedido
              ReadOnly = True
              ScrollBars = ssVertical
              TabOrder = 0
            end
          end
          object Panel12: TPanel
            Left = 1037
            Top = 0
            Width = 21
            Height = 597
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 2
            object JvLabel6: TJvLabel
              Left = 0
              Top = 0
              Width = 17
              Height = 242
              Align = alLeft
              Caption = 'Opcionais Relacionados (Autom'#225'tico)  '
              Color = 12615680
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = True
              Angle = 90
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -13
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
            end
            object memObsOPCs: TDBMemo
              Left = 17
              Top = 0
              Width = 4
              Height = 597
              Align = alClient
              Color = clSilver
              DataField = 'obsOPC'
              DataSource = dmPedido.dtsItemPedido
              ReadOnly = True
              ScrollBars = ssVertical
              TabOrder = 0
            end
          end
        end
        object pnlTopHistorico: TPanel
          Left = 0
          Top = 0
          Width = 1089
          Height = 41
          Align = alTop
          TabOrder = 1
          object btnMensagem: TJvXPButton
            Left = 0
            Top = 3
            Width = 33
            Height = 33
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
              000000190806000000C4E985630000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
              72650041646F62652046697265776F726B734FB31F4E0000056F49444154484B
              B5546B4C936714FED039D1CDCBBC0C754E9D738966CBCC327FB82C2E71FA6366
              CE096CA0D3808B732A46C7B65F1B2ED9BCE06DD12C6E4611E5AE8272A7D802A5
              94425B5A5A5A6DB9140A6D6969E98D52A094023E3B1F4687B44BF663FE78F27D
              E779CF39CF7BCE7BDE9701F0DC1192FCBF11920C05FF08A685E2FF0B429253E1
              723956BBFBBC356E7BD7695B4DD237A68CB075A1FCFE0D21C9A9703A1DE70383
              6EF8BD6EF4BB8C70B6173A2CC2A403A17C4321243919FA92A80F07DD165B4573
              3F54C67E20308CB1611F3C0E135C4E47A9CBDDB795FC664E8D9B8C90E413D878
              915FFBCCC51EB5AE07F38E5563CD290D8E97DBA1307811F079313ED48781FE3E
              D8ED76614141F18650395884242F2D63C23DCD492903E63BF0B87AD166ECC5AE
              8B5CCCDC770BCC9E122CF949816FF37A50D1E24120308236ED43EC8B8BA9DCCF
              3021872388E8C858F1CEA0E5CF7AA7FA0A5A6E27C1DCE3404B5B2BBC2E2B1EB4
              1B7034A51A1187EE80D99D8FB93F88B13BD78D4B698548888F82AC646FF1D09D
              992BA7E67CC630F1B6C60D5A6F3A8C8264541F5C8A56411E8C3637F822090AB9
              7C74E9DBE94CBCD01B4C38774F8CB77FBC4B6205589C5084C3C7FF80807B0DA3
              B6BF0CFAE24D5193F33EFDB1577DBCC36BCE803A2B019C5D3350FBEB56182D76
              B4E83A5029AC03872F448352057BAF0D036E07C6065C70F45A917A5F8E0F7E29
              83403F047DD9152852E2E0355F87EDFE47EC403C2BD2DF7C7E7FA03901B589B3
              5010BB088DA529D0997AC11388D0A068825CA90697FECBAB6BD1D96580D96C86
              D562C188D7091F8DB6ABCF87AA9FB74399C460BCED205CEAB3B1412236D9C5B8
              71D53604B80C5497DF85426584A449078148848A9ABA0988A472C8944D30180C
              E8B19861341A0846583D80AEBE0C1DA92F010D0CC6D491308B2F3C6DD953118B
              F4427C401909D492D9340FCEA603A812CA71EFBE0C150221446229AA456214F1
              F813D569B45A12E846876108D64E3EFCCAF5807A2E206630AA8E4177FDB9E820
              1193E41C89EC0404644A5F01E4D3E1916D80809F4E424A1455D4A3522483A6B9
              1375321572CBA5A8113F445FC7593C522FA58D2DA098E5407D184648C4203A13
              2C62A89F2CB288022200D57CF815CB20AF3D867C4E3938B7D220BD7B1972A108
              5D9D22F469A9239A25C08315807215C5901889F8555F422F4C0E16D1D79E89F7
              37EE00AAC994D0AE648B01C5EB40CB0A8C352D46D3ED586AC15EF8DAB640C73B
              82AEB2CD402B256DA6B752F526F952158D64D73118567E8176C1E960119D3039
              7E58FED963917AB65DAFD20E17C059B9126D05D1F06B3F01F46F016D6F001D6B
              D12B894247E1360C49A90AED6B244290518C88814F118D56FEA96091D69AD371
              C30DDB013E99E239D4B259E8295A0B033716632DF42CA9A9322555A6A40B4D2D
              84260283AA2DA00714AE0A6A95723E89509B8524228F82B6EA64F0746905C9FB
              7D5212A1330954BD0853FE46F40AC956D30E1B68342594803D2BE9C2C75F097D
              E5B331A65A8BEECA48F494ACC7B8287C623A87649178587922264844C34DDCE9
              977F8AE19297612ADE824131ED5E329D825E20CC22B0092683E558D09B289D0D
              B76833BA8B36D13D9B81E1C6CFA12E3DFACF8DCFCACA6232B37323326E5CDEA4
              C98F725A4ADE87AF6639C67934EFDC6918E54DC7186F1AD961416079767D942E
              F0A34A0683356B602EDA006D61744FEA8DB48D99D9B723D8FCACC834424C7A66
              5ECACDD4AB1C4EE6110D2F7D8F8E9376C8CC493F6CE5A41FB294A527D8CBD28F
              7882916067D727FCD20E9A79195FE94A3313353753AF956664E75E67F3B2F927
              CAC9CACA0CCBCBBE187E35B77DCE77395898988388DF72B0EA640ED69CC8C1EA
              B33943EB7ECFB1BE37152CCFAEB37EAC3F1BF73DC55FCB55CFCDCDBC14CEE69D
              68D793BE3D3F80F91B3CF21F2554C80C430000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnMensagemClick
          end
        end
      end
      object tsTributos: TTabSheet
        Caption = 'Tributos'
        ImageIndex = 2
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object GroupBox1: TGroupBox
          Left = 8
          Top = 8
          Width = 409
          Height = 57
          Caption = ' &1. ICMS'
          TabOrder = 0
          object Label13: TLabel
            Left = 8
            Top = 15
            Width = 77
            Height = 13
            Caption = 'Base de C'#225'lculo'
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
          object Label14: TLabel
            Left = 136
            Top = 15
            Width = 40
            Height = 13
            Caption = 'Al'#237'quota'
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
          object Label15: TLabel
            Left = 264
            Top = 15
            Width = 24
            Height = 13
            Caption = 'Valor'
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
          object dbBaseICMS: TDBEdit
            Left = 8
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'BASEICMS'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 0
          end
          object dbAliquotaICMS: TDBEdit
            Left = 136
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'ALIQUOTAICMS'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 1
          end
          object dbValorICMS: TDBEdit
            Left = 264
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'VALORICMS'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 2
          end
        end
        object GroupBox2: TGroupBox
          Left = 8
          Top = 72
          Width = 409
          Height = 57
          Caption = ' &2. IPI'
          TabOrder = 1
          object Label16: TLabel
            Left = 8
            Top = 15
            Width = 77
            Height = 13
            Caption = 'Base de C'#225'lculo'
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
          object Label17: TLabel
            Left = 136
            Top = 15
            Width = 40
            Height = 13
            Caption = 'Al'#237'quota'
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
          object Label18: TLabel
            Left = 264
            Top = 15
            Width = 24
            Height = 13
            Caption = 'Valor'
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
          object dbBaseIPI: TDBEdit
            Left = 8
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'BASEIPI'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 0
          end
          object dbAliquotaIPI: TDBEdit
            Left = 136
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'ALIQUOTAIPI'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 1
          end
          object dbValorIPI: TDBEdit
            Left = 264
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'VALORIPI'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 2
          end
        end
        object GroupBox3: TGroupBox
          Left = 8
          Top = 136
          Width = 409
          Height = 57
          Caption = ' &3. ICMS-ST'
          TabOrder = 2
          object Label19: TLabel
            Left = 8
            Top = 15
            Width = 77
            Height = 13
            Caption = 'Base de C'#225'lculo'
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
          object Label20: TLabel
            Left = 136
            Top = 15
            Width = 40
            Height = 13
            Caption = 'Al'#237'quota'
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
          object Label21: TLabel
            Left = 264
            Top = 15
            Width = 24
            Height = 13
            Caption = 'Valor'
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
          object dbBaseST: TDBEdit
            Left = 8
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'BASEST'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 0
          end
          object dbAliquotaST: TDBEdit
            Left = 136
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'ALIQUOTAST'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 1
          end
          object dbValorST: TDBEdit
            Left = 264
            Top = 31
            Width = 110
            Height = 21
            Hint = 'Quantidade'
            Color = clBtnFace
            DataField = 'VALORST'
            DataSource = dmOrcamento.dtsItemOrcamento
            ReadOnly = True
            TabOrder = 2
          end
        end
      end
      object TabSheet4: TTabSheet
        Caption = 'Tabelas'
        ImageIndex = 3
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Label39: TLabel
          Left = 8
          Top = 8
          Width = 41
          Height = 13
          Caption = '&1. Grupo'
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
        object Label40: TLabel
          Left = 8
          Top = 48
          Width = 63
          Height = 13
          Caption = '&2. Sub-Grupo'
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
        object dbe_CODTB2FAT: TDBEdit
          Left = 8
          Top = 24
          Width = 105
          Height = 21
          Color = clBtnFace
          DataField = 'CODGRUPO'
          DataSource = dmOrcamento.dtsItemOrcamento
          ReadOnly = True
          TabOrder = 0
        end
        object dbeTB2_DESCRICAO: TDBEdit
          Left = 120
          Top = 24
          Width = 481
          Height = 21
          Color = clBtnFace
          DataField = 'DESCRICAOGRUPO'
          DataSource = dmOrcamento.dtsItemOrcamento
          ReadOnly = True
          TabOrder = 1
        end
        object dbe_CODTB3FAT: TDBEdit
          Left = 8
          Top = 64
          Width = 105
          Height = 21
          Color = clBtnFace
          DataField = 'CODSUBGRUPO'
          DataSource = dmOrcamento.dtsItemOrcamento
          ReadOnly = True
          TabOrder = 2
        end
        object dbeTB3_DESCRICAO: TDBEdit
          Left = 120
          Top = 64
          Width = 481
          Height = 21
          Color = clBtnFace
          DataField = 'DESCRICAOSUBGRUPO'
          DataSource = dmOrcamento.dtsItemOrcamento
          ReadOnly = True
          TabOrder = 3
        end
      end
    end
  end
  object pnlRecalculando: TPanel
    Left = 514
    Top = 280
    Width = 151
    Height = 91
    Color = clMenuBar
    ParentBackground = False
    TabOrder = 3
    Visible = False
    object JvGIFAnimator1: TJvGIFAnimator
      Left = 1
      Top = 1
      Width = 149
      Height = 64
      AsyncDrawing = True
      Animate = True
      Center = True
      Image.Data = {
        A036000047494638396130003000D50000040204848284444244C4C2C4242224
        646264A4A2A4E4E2E4141214545254343234747274B4B2B4949694D4D2D4F4F2
        F40C0A0C8C8A8C4C4A4CCCCACC2C2A2C6C6A6CACAAAC1C1A1C5C5A5C3C3A3C7C
        7A7CBCBABCFCFAFCECEEEC9C9E9CDCDEDC040604848684444644C4C6C4242624
        646664A4A6A4E4E6E4141614545654343634747674B4B6B49C9A9CD4D6D4F4F6
        F40C0E0C8C8E8C4C4E4CCCCECC2C2E2C6C6E6CACAEAC1C1E1C5C5E5C3C3E3C7C
        7E7CBCBEBCFCFEFC00000000000000000021FF0B4E45545343415045322E3003
        0100000021F9040909003D002C00000000300030000006FEC09E70482C1A0135
        D7A781303A9FD0A850F2391C3E11A9368A52358BA1EB75E4A4E420DB27003773
        8C44C548B53A2B820C1CDE499536DE26336D1B174431621F7544053C8C3C0300
        7D44026D800E3A4472628942081F8D7A5F913D37036D6D237C4211879B3D319F
        8E90A23D002B0EA60E1EB2997443340F9F1C70B39CA5A63312AA55579B0CB016
        B2C43D18B8332C4DBC078912B02F0469200A39A142201681B70E15AE73DA3D30
        13B021462030204510311B1B2629F743396E991A7041C7A11D3D4AC03A400E04
        0A0210C925D847D14306590022A40B2482868339057AD8808561080004102192
        20F0AF478D0D2C76C48419E05B0F0223D04D50D04345FE031318EEBD6A34E01E
        00083752AE84D83207C57D2CF6312801A3478109B702B42442E000A307147A80
        B84060E58DA5246E444B187526CC7D2678D2C070110A8C022550F4408976A559
        34440050D037730745036BB740507A16E20D14894D8A30F136664CBD91609048
        BB19220AC05120E0B0B1C1F00E68A21677267003F4961B1A18B0B09083D843D6
        08226B0170430521692020E83699A3C28215C7932F284161F8168717505C883E
        1DC5E71E090C98D8CEBDBB079EC460944D39BE3C8C16DBB5AB37B15E83B4A465
        D1AA2C7B437BF7FB160C5C22D6D8AFFFF13794C05E7E04AE678000D2A044DE82
        114190420410461843043104208073520000C30D1CFE76E8210C18D2824055D2
        0010221400905043083A5C280A000F3DB6D51608E040610C13DAD4C743AB81A8
        980421E078630CC3F491945FF491F844381AE0E8A493E0EDC8204417CC28040A
        150C49E196150000C20D4A3E01415520C467E6529899B4829343C6A0C14504D4
        A0C1021910D11200340890830A209CD4DF782B9173C39342462041131054801C
        727AC120800C025445400E7A0A109658642D48C205D12020E4843114F05B0F02
        AC602A72CD4980010E18C82018A5B086F2E5669C8D2A4402372E70A9101724B7
        820635A080400AAC6280010A37544AA902D16868E68CE148A0806B002470EA71
        C9A0602CB11854A9829E39846B2B2D30206025149E241C776A055569BB2A0629
        107201A502E899C1B97D805082A9736A90CA05C61A8BC36FE2C02A808EC46460
        6A7205FC8300BC38A4D0AD1030C01AEE19D2C060DCAFC7EDEA6EB1699A51AF9E
        BB8A42C0A9A626108DBBEFA6094106E1DA7BA213282C3027A344684B2CB1B626
        1B33B3C40020C2C275E62CB0B169D2228E001990330B010A8CBB57C0C4262D62
        95D268018208EFBA9A75D615CB904398A204010021F9040909003E002C000000
        003000300085040204848284444244C4C2C4242224A4A2A4646264E4E2E41412
        14949294545254D4D2D4343234B4B2B4747274F4F2F40C0A0C8C8A8C4C4A4CCC
        CACC2C2A2CACAAAC6C6A6C1C1A1C9C9A9C5C5A5CDCDADC3C3A3CBCBABC7C7A7C
        FCFAFC040604848684444644C4C6C4242624A4A6A4646664E4E6E41416149496
        94545654D4D6D4343634B4B6B4747674F4F6F40C0E0C8C8E8C4C4E4CCCCECC2C
        2E2CACAEAC6C6E6C1C1E1C9C9E9C5C5E5CDCDEDC3C3E3CBCBEBC7C7E7CFCFEFC
        00000000000006FE409F70482C1A0125912C82303A9FD0A8303459C86401A936
        7A9ABD8C81AB95E524AC20DB2740C1E13474C5B075C129026087DC649636DA1A
        6D1C2417443C73323B451939790715007D441B2C3B941C0E85320B1388440803
        8C8C225F914217803B6D2C7C42018789431D8D8C8FA54200352C1C9630903E3C
        9A9A7542140BA1072A70B6422FA8BB1C02AD629D4218C73928BECB3E0A96A905
        5F8662C302D71A36691F332BA4431028CFBA063E725789102CB3079844003329
        0CB4F9F8C0A3000914123E48F2C681C60907D368F858344B449321366E78E8E1
        A1853609242A84241121E02D1EA902E9A03040D3840C3EACCD8A3104018F073D
        72F670416088FE0183050C9228E0009D8F3FBB2A51F0B122020A050A79CCAAA0
        10420A153AB32AF3B18184D7AF5E6F64409322500B857E401D5830C207030E59
        B39A203424C38D0A05F08E3CC867848215028BBC4891E10400101BE3E63421C1
        0E810E428186EC554A800BC53D1E24A06BE4838E0442F11A3C51AA05E61D0CB4
        40508061A8570C81B548489C738182D8502E5830886185AD0F182E9BE8D0AE0F
        800B332EFE662081B313000C3218984EDD008E142370A78170E24277EF17BC9F
        401322028CF3E8D12700B174D90B02F0E38F803F9FC00B10E9D327300FC3C2B6
        0B23D830C27C0212506080E6F1A7E079E6D5B08D80F30D28E180040498020CFB
        ED87217F30FE44B0C13608C427E28808402081032D7490228A1D74E00060DB00
        F0820D34D668E30BDA0D21231A31E62805003664508305BE95F2C10536107002
        5A7DBC10038A2DB450542921D6679F8FEEE800A5032EB6F06124495248607147
        505082945142D9427B7D9C30627D1730E9490A51A6D9650BB77D309E141FA0F1
        018415D2071F69FD18502797505A3003900A6490019B3E6873DC7C1700F00102
        074658A1723E9C10659728D620809F8D6690420A4D40B0CE0C68BC50DF088472
        37227C3668F3828B6A2AA05C7429E0E0A80D1F30A083003A6C00C009AF12C0A3
        0F104018E008CEF910029419F434C409BD3A7A1D022F0CEBED0B088869A0A4EF
        052A67A4A5230840819C0008E0A8A919F88680B7C42200E488645EFAC2B951D8
        4058B60A7CF102B1040B1C218158FE184306BE3ADA960FF312ACC34500063A02
        A7B650F06EAF31F832B00E200B404AB35602BBCD6AD99A6A14C4F44E7CEDC1D0
        FE8783AFBD0A60ABC402280780A0E32E8300610CA34A44B7C482CCA9ABF4AD5C
        0A002BC00BA90F1F13CCE97115DAB0EC3200123A74CB645ABAEF365A4017B249
        609F4CC10A145C5D4A100021F9040909003C002C000000003000300085040204
        848284444244C4C2C4242224A4A2A4646264E4E2E4141214949294545254D4D2
        D4343234B4B2B47472740C0A0C8C8A8C4C4A4CCCCACC2C2A2CACAAAC6C6A6CFC
        FAFC1C1A1C9C9A9C5C5A5CDCDADC3C3A3CBCBABC7C7A7C040604848684444644
        C4C6C4242624A4A6A4646664E4E6E4141614949694545654D4D6D4343634B4B6
        B47476740C0E0C8C8E8C4C4E4CCCCECC2C2E2CACAEAC6C6E6CFCFEFC1C1E1C9C
        9E9C5C5E5CDCDEDC3C3E3CBCBEBC7C7E7C00000100000000000000000006FE40
        9E70482C1A0199C66A87303A9FD0A830B7E2581DD26C143169191DD695AEE024
        303CDA2720322AD85445878E33A7140101188C134B1B2F3623822726442C1C55
        2B76442F300B8E36007E442A05822314064460733A8B422D2B8F7A1C5E934226
        3614960505134387881C9F3C2C7A8F0B1892A73C00379682053BBB0E62889F22
        03A30B211BBC432D8105AB23CEB556749F2EB77A10BBCF3C11C0982E5E9C558B
        1B8EEB1217691E2231A6431E1FD496283C60C6233C2D23B81C91B833E1C5846F
        3C3C5470E122400E3443188CA380C144056C1C6CF050C00D468326432EB8D080
        4303896F3918427001A1C341210066DC1BA142840C592F78B858062302FE3407
        0B70E03850B2C610052E12AC5469C01D0F40975CF188B1030208340ED6C1C080
        E641041D43C3128523840184954A19BAF8F0E2018F1796289C7452A381A30104
        784C182156AC8442435E9C65A9966100113C084478F9A48582170800B0D040B4
        F2D0032172DCA95101AD67171D106A5141D232D1143B9C1E51D141E5CA9520FD
        90302D74C42B291E400448DB507416107D3944F00DC544860F0902F439E50142
        8A03122AB83D05C04417700026E400AC664204058FC1837F11C12876B80DD2AB
        4F6F4301800D0E58C89F4FDF41DE67062CD0D8CFBFBF850A33D027607C2CE4C3
        0B0030F4A7207F1AC4175F070E38289F031D64F00C001A2CB8600920FE4C4820
        842C40E8C072BCECA0A18210782080012CB6D8E20D3110A7C503406960E38D36
        2EC0C2745000F00044CF78206316D581808202B74D02C005351060029069B4B0
        010A195499017769984080080474D9C290447810839519DC80C20D49A6D1A408
        5C7259C33C4E0040C00B5552796695E6F97141977C7249C005504203429D55DE
        50A70000788040A04678E0960735B4B9E5A44EDE416706775299C10B220080C0
        0639E4701F4C432CB9E505005417E9A492C6C60302989269E61909819A83001B
        3CAA25A0FEF859290F0F68C9679722A03AC40365626A660EF388706BA8DB01D0
        649735982A298F0F44CA66A4AA09A142B220E4F9EA0602DC5AEE8FAC5BB24980
        A2AC12506DA92D10BBEE6631D4006576A1969BC32B1E0C2BC203D20EFB66118A
        B6C06871CFDEBA4157E97689460B6D6E0B26912A946BB153F0B03ADD05928AE0
        2A2F35587C2B03BB3C30ECBCC0AECAE7C15A7860ABC2DCC1A3EEBF4398D03196
        932060EEAD31D2E327973C4A2BE9BBBCB4906F0EB91261329F35F0F86A9FE22A
        2982BE519B3CB3D34BBA09272F085CB07542ED069AA8C1E01039ADBB13971D85
        0726D4F064D941000021F9040909003F002C0000000030003000850402048482
        84444244C4C2C4242224A4A2A4646264E4E2E4141214949294545254D4D2D434
        3234B4B2B4747274F4F6F40C0A0C8C8A8C4C4A4CCCCACC2C2A2CACAAAC6C6A6C
        ECEAEC1C1A1C9C9A9C5C5A5CDCDADC3C3A3CBCBABC7C7A7CFCFEFC0406048486
        84444644C4C6C4242624A4A6A4646664E4E6E4141614949694545654D4D6D434
        3634B4B6B4747674FCFAFC0C0E0C8C8E8C4C4E4CCCCECC2C2E2CACAEAC6C6E6C
        ECEEEC1C1E1C9C9E9C5C5E5CDCDEDC3C3E3CBCBEBC7C7E7C00000006FEC09F70
        482C1A01B25CC906333A9FD0A8905528950A26A9360A23408C266BA59070E268
        A0ED13C08BC522B4A2695C4D1501AE4EA744511B5111116E0108442655251576
        44121D2D7A31007E44146E6F312A44165605058B4230057A8F254D9342082109
        31098104438715569F3F168E3D9092A73F000A82823116BA61558A4304357A8E
        2D0CBB433021966ECD3F61579E43018E7A3D1EBACE3F3C11AD6E1E5F73888B1C
        8FB82D0D286A2038245F44200E968212D5C5D81029A370E9B8434204856F3F40
        6870E1C202038414049123A4E38A95083F1A29EB50C094100C2126CC98A0E31B
        03171E1C3034414017001D97A611C8C049C40F1FB75AB410F0CCC4FE88193316
        CC1881638808952A5D3870A000DE0F90E42214A560C3830049263AE0EA11230D
        080935840A0D3A83DA0F0A0CD3A6B521208D00601A100EC150E0518D57243288
        242BB643A1210290A64CDAB0280E1E07A14010210106000B22C5020DDA828311
        0C2A94324CB952AE161691270B1DE0C2E9110A1690A254E9518D01BE41276420
        A10504071B9A1D083BC563AFD00A57FD2090A0D2429F53007C88EC60A0DE2904
        045A4F024081876927007070E021800777EF3C385C47FE36478E0CE7D3C79000
        808686F7F0E36B5081019C8A0D3B0EE4DFAFFFC00A1D2ABC17E07C1A00081F4F
        BB00D0027F0CF637C08000EA10E17B00DA94E000F9F5A7E17E13FEB0309F0EF2
        A960206DCED8D020833BB800020D3248D0E28B32B4D812382098D0420F38E688
        630716380705086938030001F581830003E115750A0A0DDC70410EAF4C024175
        E0F1F0971F097CA0E5073798B3853CE00920260F51FAB1C2965B6E10171400A0
        B05D77DD7927C0956AD480E6962FB4C0826710D0206798DC1D0400905280F005
        0D27DCB9E50309042904002CC0F99D001CB0501F08049040009DDF008041A618
        789AC0038A6A19021110FCC91D071C1090C6900464EA6A4218E080411A30689A
        293C9076F082A20B380A429C9422E611029AEAEA1806BAE2E02909BA7A210408
        2AEC70E7008EFE40029C0CD08969B204E00064A6D0BA0A5DB2A424843A04041E
        5CA0E503FB1001007408C8F569ACBBFE0001BE9942901DBF384847800701B0E0
        0704F390308FB8FA921B2BAEE82AECD97409434BC25F20804BCF471AD3B94BAE
        00EB8229BF41221CEDAC42E2ABAB7310583C8F7328683CDEC10E9370DDBEE46E
        FCE83CB23AEBCCC8F8669B31BF3E4217ABC2E0FC1073A6D2B55CAECE8F321BAE
        74A7400043B6D31E9D29D6835E9DB414FFC6EAF3D73FA380030A584F12040021
        F9040909003F002C000000003000300085040204848284444244C4C2C4242224
        A4A2A4646264E4E2E4141214949294545254343234B4B2B4747274F4F2F4D4D2
        D40C0A0C8C8A8C4C4A4C2C2A2CACAAAC6C6A6CECEAEC1C1A1C9C9A9C5C5A5C3C
        3A3CBCBABC7C7A7CFCFAFCDCDADCCCCACC040604848684444644242624A4A6A4
        646664E4E6E4141614949694545654343634B4B6B4747674F4F6F4D4D6D40C0E
        0C8C8E8C4C4E4C2C2E2CACAEAC6C6E6CECEEEC1C1E1C9C9E9C5C5E5C3C3E3CBC
        BEBC7C7E7CFCFEFCDCDEDCCCCECC00000006FEC09F70482C1A01A25004F7323A
        9FD0A85016815933D26CF465831853D6EACE791981B450158BD5181533D54424
        5004940A2414016D44341A6C154D43605530744439242414053B007C4423806B
        2C1244297230734410092478795E914208342C1C800D3684309A8842198BA024
        1C90A44222946B19B7298687431737A08D0532B8431034A9AA1342609BC1420D
        B37834B7C93F0B801C6B255E99117288328BA137276800175D4520386CA80D39
        3F70D27420218C78140A75047210C8F6034986140A261024B0E60F0B1A2F6258
        B1C2E287005AA0128C127282C58A0D2B52649B9022038E0C19625CB8052046AA
        79132E04D814A15E355A053428C3C160C3FE061D1B185C18A202E54194297220
        28758A4D83A1047054500149163F0E6740E4B801D2E7C70DC884D83878D224D2
        05673450924070C88904050A6060452082CFBB2B8092583A64418AB27F8D2A50
        7761C1402810720878010047D7BC3F7D925061E48400B2644BC6689B45C657A0
        79573028A1CE09001B0A8C96CDB0114D0AAF7823B89102424649A42249A980AC
        63C50D0D9CA1BCD05032052B52201AF424C13AD98B0BAD230118A1A2F4130027
        264C90B1BDBB8C11839201C81120812BF309CC0710703A8762F702E02BD6C017
        578C0F3E7C3CC8BF5FBF8F0F296810DF7B040EB8807824F4E7DF82FB31205F7C
        10CA77202E0030A0DF7E18FAB7DF0623FE0CE8A180F30D954C09F96968A20FD8
        10B0800A2BB6C8E2022704A7053C143030838D38CE408101D13901828C59B063
        1D2E105C40800DF5F1810006FA45701C1F209C400001234C79462401F460420F
        07F850C195520080C09453563942925AE87000976C0EB01914007051259536CC
        191E1A28AC79809E3DF4700C67201849669D5412A00E00100029840A544DF001
        9F7B72E94200608A45A69953DAD0C40B642699CD093AF0C0C3031720B083076C
        425AD11020144AE891311664039D046425E50567EC20AAA824FC684EAA6C6E00
        66AB54CE7902982798592563B356694385BBF2D08100428020C1005CEA490141
        52665A290485CE0942AB9882C041B4AE3CF8B0110834F8B0A70BF5108128028C
        1591ECA5EA807B2904271C806E05455C50020B6169012EA6366455AC953F9480
        AE056892721AA6E0090101C55E00F001BA30282AC50B73667A0BB1648E22420B
        D13A302185658EB0AC320B9B21040014A03B83360797392408180F31420DD19A
        10F18C641ED91ACF45571A40B40F541AC9BD671671B099AD41B0310F2DFCA3CD
        0F10BCE0F40FC49AE9340429D0F0CCD6519C36A8C7684311A50DC76E1D040021
        F9040909003C002C000000003000300085040204848284444244C4C2C4242224
        A4A2A4646264E4E2E4141214949294545254D4D2D4343234B4B2B47472740C0A
        0C8C8A8C4C4A4CCCCACC2C2A2CACAAAC6C6A6CFCFAFC1C1A1C9C9A9C5C5A5CDC
        DADC3C3A3CBCBABC7C7A7C040604848684444644C4C6C4242624A4A6A4646664
        E4E6E4141614949694545654D4D6D4343634B4B6B47476740C0E0C8C8E8C4C4E
        4CCCCECC2C2E2CACAEAC6C6E6CFCFEFC1C1E1C9C9E9C5C5E5CDCDEDC3C3E3CBC
        BEBC7C7E7C00000100000000000000000006FE409E70482C1A019B19EBF5303A
        9FD0A850E460B11C20A936FA30798C11ABB5E23411BEDBE7249341D58AE16B87
        4C04A05CAEDD3B5D6CA1D8190A2D4411555774432A782E0915007C44356D376D
        1B44205655883C0F3B2E109F3B4D90420F289494282643611D9A442F7809A08E
        A4896CA719208F3C986288171F9FA01022B6431E7F946C7B610EAE88069FB32E
        37BCC73C13B919372F5F71AF3C228BC40869002D5E451E11936C313C85BF3C1E
        0E8B9F114500351B35D73C006208C8D1EFDF856D815AE4C8C4C2008F0D9FA675
        182504018902230ABCB85623C7408F2A10F0029083CD8D53352E5470C582010F
        698C204080570A0586111947D8B83084C0FEC08F0236C418E567922A1E355EA0
        88F1E8053117B53C6C8080B32ACE09434CE4D8FAD1E38633D9726DF837048127
        170178D6E8801127468C09CCF5F4481768481E08445C204B44AA8A1676DAE6C4
        4921014D222D046EF8C95585AD0936ACBAB59141EE11132ABC0245C3E745D5B7
        053A10D00280C006AE04F94A61D0964201080C543F793061EB8655A40018B051
        E044048A901E20E09C9B00834151D25DB860627973132680E756C12280F5EBD6
        59E40080808077EF22C07F97CE07C40A0E1C56E848BFFEFC8A08DF09848F1F5E
        EF310027D0AB47AF7F3D071BE0D5509F80F1F1640B0036F0C7DE7EFC8D608608
        108A278280222067CB0DEC29B8200706FEA053434A1F86F821797C78A0C00936
        A4A8628A18A040DC131EC8461A73D8707201013558C6470B2E0CA0435AA47860
        867CDEBDA84507302C00030C031860A413DCD1279F8E5BC8A0E4953034B00B14
        1ECE37E17C16A6E142924B9209430213F0E5C18DDF1118DE2A003C20A3103130
        2502074962A964082CBC58C377F57957C3202D7CA72360158D70C0012B5C8000
        0B21E899E70C7D1149208E263CB28F7C7F7E31C10A257000CF0C07E0506A0200
        0030C1091290A9240C1470E60178F3A9238409F585D7420B0BD0E0EB011E6050
        EAA21A38460F080DB80A830DFF0C8923710F10399F54BE562B4005A6E260EA0A
        9C3D60800E498660491DC2214A04AEA480AE9243B5BE46604208A6968AC30D45
        5C60400558A5116DA0357C2100BB34E483C2B08B4A10E6816ECA87DCBFECE603
        4003F296BAC39C52B4309FA0BCACDBB0101BA440700A8715275F8416325C6D3E
        009DB068B61860B32F78B8096172BB43D400C3B038C070701AB3B6099CC62713
        41EAB01C3CB905BA22500934CDC834606A0A28BBDC82911B58C0EEB8C8BC70C3
        6835262741B51A18DDB51622C870800CF91E13040021F9040909003D002C0000
        00003000300085040204848284444244C4C2C4242224A4A2A4646264E4E2E414
        1214949294545254343234B4B2B4747274D4D2D4F4F6F40C0A0C8C8A8C4C4A4C
        CCCACC2C2A2CACAAAC6C6A6C1C1A1C9C9A9C5C5A5C3C3A3CBCBABC7C7A7CECEA
        ECDCDADCFCFEFC040604848684444644C4C6C4242624A4A6A464666414161494
        9694545654343634B4B6B4747674FCFAFC0C0E0C8C8E8C4C4E4CCCCECC2C2E2C
        ACAEAC6C6E6C1C1E1C9C9E9C5C5E5C3C3E3CBCBEBC7C7E7CECEEECDCDEDC0000
        0100000000000006FEC09E70482C1A0194544603323A9FD0A8B096C9A46E2AA9
        360A42008CAAEA2D0373226ADFEDB3866B9F8A1A6B555104481A2CCB5B5D8468
        0438024C442A63562945322C8B2C197C45086D823814845557744310262C780D
        164D8F421081A538084361869942388C8B8EA24304A5800BA99737AC27342C1C
        0DC004B243201A926E421A5773430A9D782C3069C33D3580D72A4D8597883D04
        AFBF2E6A001010D342000BC702C2615519742037D0C01A75173217E700272404
        355E8844BAA681C9023129CA285AF4CB0404222E5244781141C03417FE0868AC
        F170088575271028B942A287024F9D2A8D1211E285CB1721500939A191843F7F
        27429102D446DCFE894004BEB8FAD5E80B08452F124CA4F842D8A88C1A6B1208
        C846800012E7862030818706AA0B26924658AA348038AD356EA6ADC9B1878B0B
        679F409021C39C8489635F8ED551B208880B376F122051431681962F292608A1
        20AE111735A20E1E9C558B80C411949AB8A0050064C1854551C0ABB40185CA50
        40D08CEC789CC4173A0484120502C26C51002E5068FDF8C4850BBE81033FD171
        1800195C3D29B7A0020002C993A313282E0A478112D8B36B2FC02E2A54A92438
        CB021022FBF512E7AF17683A782DE1EFE271BFC85EE17AFD12F751D0B49951B0
        3FDE6A28A05E7AE86157400A9ED550C3050A36B820806A8070175E4CE125C16D
        4F8080DA16FCFEC8340C0417FCE3211F2E043043050DC417214DD161A8050D1B
        C4B8C10C295007857392DD34E216186CB0420E2BC4688345377EC656461042A1
        838C4CAE10025646FC25997B04BC8180002A3A41810C001050420E3E82F9E306
        0C80524464E06D248E023B7CD0820ED39823840B36C4E04009219930E69831AE
        600211204CB6D63F277C7142071F24FAC02D2414304209255910839D31440000
        002484D0249828CC16E86019E524040809246A6A0610AC70C0013C8C00C10B0E
        503A41163D0080830D6082B9C10BE7B0F8CF6D1A3C60EA070F50A0020FACAEBA
        800194C65AC16C10A430838F2BD03A043908B8700E082B0CFB410100A8902C0F
        3CE0700203AD944EDACD1027A460405F5BA4D0C2B01DB493ECAA38F49042AC0E
        C49A43925B40C083B71C0821EEB802D45A40B30E34B0E1161C78EB4147C7226C
        F004934E3A804AB2D480A8A92DACAB01B2C9E65B6B08FD52FA02353078BBC134
        E2228BACC9D50CD0EC060043A1C2BC8ADE32C4C8160F6102BF313C3B0C081898
        0A2721E31E40730F102C1CC3080953D3830434D853C402322BEB970819846635
        14103020730E368ECD0701288C6003BCB204010021F9040909003C002C000000
        003000300085040204848284444244C4C6C4242224A4A2A4646264E4E6E41412
        14949294545254343234B4B2B4747274D4D6D4F4F6F40C0A0C8C8A8C4C4A4C2C
        2A2CACAAAC6C6A6C1C1A1C9C9A9C5C5A5C3C3A3CBCBABC7C7A7CDCDEDCCCCECC
        FCFEFC040604848684444644242624A4A6A4646664F4F2F41416149496945456
        54343634B4B6B4747674DCDADCFCFAFC0C0E0C8C8E8C4C4E4C2C2E2CACAEAC6C
        6E6C1C1E1C9C9E9C5C5E5C3C3E3CBCBEBC7C7E7CE4E2E4D4D2D4000001000000
        00000000000006FE409E70482C1A79B4DB6DF2393A9F50A7E926508AA2582800
        02308A04996AE6E83275B34E17610D298AA8D4311190C2601408B4F1B3161168
        4D43134A624504762836217A45106B047E26445F8472421F30188977818C3C7C
        227E7E9D835537963C0B76888B9E43267F7E0416436F5560432E289A369AB4AE
        4200907D042E425F194A96377636893767C03C6AA190345D94853C169AAB286D
        595B5C4500348F6B79D9A73C002118CEBD314626139273267E3408D19FA2347E
        C208DD48C143C42A3B303A4D93D060450382B964ADA1014E083E487E5CB808A3
        8416B34489680C819061C68A930E8D59EC238A8089407C1E519C362186852EAA
        7A6110D00580FE0803271B3A5C21520804898FFCECE381E09F087B465C644281
        C298091428576C68B8A14245A6FFACC91231F30302857B20B5B9C1B56103A115
        8A12F960411452B97A680815BAB58180AF455C981B268A5F96144383364001F5
        0900C12DF1A221C0B781812B7A3EC032A79251BBB71552A045F301C268340060
        018E6AC28285D6AF5F9B58AD07C004140672EBCE8D22060004E786112640FB70
        8417C8932B8F90E11CD2A4BF3C0168A0BC7AF20D7DC292AD0629BAE715C88F8B
        7F313E07AC506389159316E278F504C7E14B784C838685FAF8ED7776F5414083
        0D5A6DA59543029C36974BD2FCB61F231F84304009076C6018162E3470C10924
        3496050114FEB4E0C1871EDCE08901058C3002051724948509013C0022883978
        128189239438C20B194C3812061CBCF8220A9E3440A3892516B00201138A8083
        8F2F6AF0C1461A7A3141392750508095569A58830DFC7CC002931FEA60000012
        ECC001070D44F3C1192E44A081062720E0820D0514796289140039C4026096F0
        82242674A003073A3830010F049C0027013CD8F0A60A384828CC0A76D6380208
        9D10C02403F2B01300A183EA0003041474D0C10E2A7C108006383CDA291D0998
        986500FC5C0062071210B18003A172E08008319C7AEA0E0BA0A0810A6FC2D9C9
        070A9C50620D9D0EF101061160B0DF0705100A6A0474086B6A060814D02AB22A
        C0500402B33028C0281A30B0D06B0722A5B083B03B1024C1B138B44AC1829E40
        3000A8845620C402F4763006008A3EAA01093AA25181B6830E10480AA6CE6BB0
        103120CBAA060C60E64AA0BD7290AB10F2D22B0700393CDA6A8CC084A043A83A
        D4D0C902F3D66C8909326CACC108FC661183BB843A106D2ADE5E3C84A31A5F60
        60141F44A0ED0CFC503CACD19724D0AA0C224AC3C30D062C6044B03577E0F55C
        37C02099D646405080B00C2C8D76143444A04204EB0213040021F9040909003B
        002C000000003000300085040204848284444244C4C2C4242224646264A4A2A4
        E4E2E4141214949294545254343234747274D4D2D4B4B2B4F4F2F40C0A0C8C8A
        8C4C4A4CCCCACC2C2A2C6C6A6C1C1A1C9C9A9C5C5A5C3C3A3C7C7A7CBCBABCFC
        FAFCACAEACDCDADC040604848684444644C4C6C4242624646664A4A6A4141614
        949694545654343634747674B4B6B4F4F6F40C0E0C8C8E8C4C4E4CCCCECC2C2E
        2C6C6E6C1C1E1C9C9E9C5C5E5C3C3E3C7C7E7CBCBEBCFCFEFCDCDEDC00000100
        000000000000000000000006FEC09D70482C1A770802C104383A9F5027643622
        8C4CD12C140069164D55E5EC086979B5C7969200F95AADE3E24860CBB4D0C68F
        B23AFB104D6B2371431674360231784510814B7F6F04833B1F29873675678A7A
        2355557E42166F82447396888A6E544A16438091A3421019967508A844009055
        773B809C4A4331A63614B7456ABF824D607B7108B402196D5A5C5D4500336B4A
        B6AE623B000B97D10292420833B6B8CCE8991F9DAA00BE546316C3299FB12918
        1828C5432D61C44C13C2EC578B0F5476EDA0002DDDA41828F661A8818257AF3D
        9D967CD2B366469B0F162CF02220CEC68226D824488CB80F4BAC808D103439C7
        C9A5115987A4ED682140E2FE3E8A355E0C44A24A5018411F11E03B12CF429318
        FCF6B1DCF7825511909D6096D36262650D7E14170C3D964D94954C5A2844FC3A
        11830D874F00B4281AE99605145FF186D80AE503A06C16F1004881570185A578
        3E40402C188105C6443ED430E0A0B265071D680840AB68C60B059F1588FE2C61
        C48E1B1C72A85ECD9AC50B633B62305041BBB66D06311EB0DEBD1A07EC02B367
        AB103E9C760116BC798BF86DBB367115150C2467CDA102EC0CC5196898BD7D38
        031B2D4034F040BE3C79180520535B50A380FBF7EFEF45C1065791DCFA826D74
        6830A102E7282DD400420028E017C50C277870800E0BA6808A022E44E8420002
        A85704022A78C0E08607FEC8808A0A2E241081841AC4F09F101F283000871CBE
        A64801118CE8828C11903003670474A0E1823C3248C3072DA46093134AC47343
        02118A9824080AB483038B3C8A800100020CC01F09677CE0450B1A9450020808
        B4A00008328A386204121011C3013D2ED8C00DB62080030C748A50CC0C209410
        C1180A78E9A57FD85410A38C1132808F05505EE00F002AC0D080A33048F0C105
        1B545AC2070C786940090698F64D0C1A2439A27F4480B0E10A02A83901A40D88
        400005956EB0C20631F4E9E797F87C204000677A3A0404126820142E27B00A43
        0000C4202B0E952ED042029B6A1AC28502EC854708AB428A032BCA32BB020E0E
        0A706B09178C850A04992B34F0E8A30508A16CA5CC3A0840009A725AC3895A14
        4027A40E7CB2C0B7B3AEE0E04206444B2E01B09980C3BA304C30ADBBF06E80C3
        02420020C3B80CC02680B1279CB140A5B36E30702F1770EA65B9C650906D0303
        F803F1B7B28EBC83AD9C46806F5F373C0A03966A4AECB3CC1004B0A90114C3B6
        43061824520405217FEB328A19486095D14F407042AC3F520D9B05379470035F
        6804010021F90409090040002C000000003000300086040204848284444244C4
        C2C4242224A4A2A4646264E4E2E4141214949294545254D4D2D4343234B4B2B4
        747274F4F2F40C0A0C8C8A8C4C4A4CCCCACC2C2A2CACAAAC6C6A6CECEAEC1C1A
        1C9C9A9C5C5A5CDCDADC3C3A3CBCBABC7C7A7CFCFAFC040604848684444644C4
        C6C4242624A4A6A4646664E4E6E4141614949694545654D4D6D4343634B4B6B4
        747674F4F6F40C0E0C8C8E8C4C4E4CCCCECC2C2E2CACAEAC6C6E6CECEEEC1C1E
        1C9C9E9C5C5E5CDCDEDC3C3E3CBCBEBC7C7E7CFCFEFC00000100000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000007FE8040828384858640
        0804042800878E8F908E10382404242891999000108D8528958A3887209D9A8F
        308A04109F9696A3AD0438ACA785208A9538208428AA24B08389952418B58510
        BE8BBCAEB2840038AAB29EC640B724C304BB8218AEBF84C2C3C5D483BD948AE2
        40BDB2DE8293A194B4E34000CC953082BDD78AE4A19598F28352E9FBD508142E
        58C8FAE93A054184827F839E452380205DB45112A3553C86225EBB1E3F7E9C70
        E011C4307300F2511A95EA1541422028F098090C8883903837C8D0966E983D10
        94EC01E186ED9EA0673305F010C0215E0A9C383F34A021E896AA59D53060309A
        C815A379285828553A93C746201AA0427D10A32282A0FE106D41A3B40B068DA4
        7899F20412E3835A9C2744008100C3A3210030603422B0B43153A61C8C46E400
        F2EF8F1DD34E21284B5629876C8E401838609900351C8D9772E041C3F0211801
        6E40BDB057D366D502189CD544A1C48B1F17548C03408283001638329F024041
        8269801010D4B6A520468EEBD8736488C042B9310C62F136E630CAC68E03E7CF
        A35FBF42B03C022A34C89F3F3F3E8105EBD31F58BFBF044009F2A9A083060212
        38A006326CA05F7EE89D5703403268A0C380075688600C0CEA979E0600D14060
        80030A189F0A0C40E042073DA498E2002936A0C274CB9120810C34CE28C38C12
        50E09D5CBB51931840007050C0001D18B0232410C8FE6083051248760A06118C
        30C30233CCC0003522B8E0810B2E58C0028C862060819454966902350638E082
        9A5C9AA0E3232048D0C29474D2E95E2D0A70C9A5076A3AF0D021046450259583
        5699020876C5750806C9A16081966C462A406620D45066A10B34A040900D74D0
        820ED380E0090416C4108303850960C39A7CEAE9020F845050289D03A08A4805
        2DA0D8806918B8908207C58860AAA91A348281026CAEB9A691836050E7021324
        40C25116A0D881A70280104109DC26205A0C094410EE73C499E0C0967C164B88
        078316C0012124E4DA420F9E52C26D01DC5220400C11F07B2A4F415AD0674DD5
        88E08008258560EDB50E30C76D05F8D2008307C3C24610C1BB84C0C002078A42
        C2C3B5F3B6500326BDE18BEF952C840B6E0C01B8660C04055C4B6F07C201D11B
        B7255440C13C3698DA6F04321CA9890A9E829C032D24DC5B420154014182C5C3
        86800E352854406FC8020C7233C425340D8006E0F69B800E007170ADB5214C93
        34BE39378D48003FC7E083CB99C4DB43AE0D4CAB75CE05F4ED3610120C7BAAD0
        9080E0C0D92A6456F2C37F03D0730221FC3D0E0B32EC5C08096C73ABF7202030
        C0418F009112C2D225440066E89A606043020E4C4D4D200021F9040909003F00
        2C000000003000300085040204848284444244C4C2C4242224A4A2A4646264E4
        E2E4141214949294545254D4D2D4343234B4B2B4747274F4F2F40C0A0C8C8A8C
        4C4A4CCCCACC2C2A2CACAAAC6C6A6C1C1A1C9C9A9C5C5A5CDCDADC3C3A3CBCBA
        BC7C7A7CFCFAFCECEAEC040604848684444644C4C6C4242624A4A6A464666414
        1614949694545654D4D6D4343634B4B6B4747674F4F6F40C0E0C8C8E8C4C4E4C
        CCCECC2C2E2CACAEAC6C6E6C1C1E1C9C9E9C5C5E5CDCDEDC3C3E3CBCBEBC7C7E
        7CFCFEFCECEEEC00000006FEC09F70482C1A7F0802E104383A9F5027C4462290
        4ED12CD42640184F55A5ED088234B54740CBD373298A27AB750C1743D04692AB
        C7FF1088714A2474434955241778450A7C8D37807204843F00364A62678A3F04
        0F8D6D02437187938687899A4200289E3D0320428162432097543677A8B09D9E
        19B082924317725558B9430EAC395E60827410615404AF5A101B22C5431032AC
        213F8155639582555E45202FD3B31539071326E93F0A6C8D3E0449CD3F2FBF92
        993F20B1E5849838C08EDD0E116700D06095620A8941CBC20C7A310400826861
        D2052848F080861B148450D8C3C7C3861F104E5CA0E8ED12810B4D004C892427
        5D8C8E1DD9A9E840B1C3FEBC02F02A46B3F1EA5F248936FA75D0C00E27BB093A
        7EAC7020A15F11002FD02179F88BEBADAB0C4A70E438C06A165A2E6B31710242
        C1889C1D2769316465D095A0475ED45870A0A30CBC511CDAFD8A87040C150764
        C4C815C80602B35900901020575119C0B324844890000667CF3002AC808C0601
        89191450ABA670E587890932622F902D63F688A88C75E810A09BF7EEDF1706CC
        1E5E3B76710CC618F85EDE5BF70AD8C4690F7F946B05EFEBD77F0BD8C06376F1
        E80B26A430C6E577F3EB1B0840A851A1010DF7F0699450403AF205062B566CC0
        BF023F83A45100B09231F9E0820A000CC040430519D4C7960E2928B0024B785C
        D0010B1C64C8C20C9AFEAC90C18719A440818343BC60000D3B64C8010B3BE0A0
        89041FE200620C00B22540012AB2C8418AB8E1A1C387290029A30E0111614304
        2BEEA0238B2C84500605451EA1924531C898010E5686C8403F20DCA0E2971C14
        50D50A189450007DB39C01410A2DB48003042030904296577EC8E1100468A8E4
        8A3498E0C50B289420E80D635C60020F2624B2419B0EB4104313084018220E41
        6650552860EE10C01F94E05042050508BA01082D4400030C3C0010430B1D34EA
        001D20D810439D572244440D4CA2B0021124DC00AAA00508632A0CA612B068A3
        6DE2900E0014280024364280208009021848490B660A5A82010010406C02A652
        0081098CB6CA8039A933CC1025141B840A2C0658787BAA677FCCD02AA3166086
        06080908FAEB629B9C6A6A04240881430BC8B6000A8131002B6804D3780BEEA9
        21FD6043A3F73A00AD220894096C012709E1ADA9E0162C840209B7F0462E6199
        5941092D6422EFB015E76301A32DE49B0B01EE165000A7229F0A2EC1442C7A2F
        B7B9006002B08F1231F2BC35539201A340E7328304550B71A4C030642D190314
        12C8960342C72CB6312718D0010EA7E412040021F9040909003E002C00000000
        3000300085040204848284444244C4C2C4242224A4A2A4646264E4E2E4141214
        949294545254D4D2D4343234B4B2B4747274F4F2F40C0A0C8C8A8C4C4A4CCCCA
        CC2C2A2CACAAAC6C6A6C1C1A1C9C9A9C5C5A5CDCDADC3C3A3CBCBABC7C7A7CEC
        EAECFCFAFC040604848684444644C4C6C4242624A4A6A4646664141614949694
        545654D4D6D4343634B4B6B47476740C0E0C8C8E8C4C4E4CCCCECC2C2E2CACAE
        AC6C6E6C1C1E1C9C9E9C5C5E5CDCDEDC3C3E3CBCBEBC7C7E7CECEEECFCFEFC00
        000000000006FE409F70482C1A419D47AF72323A9FD0A830F5E9596DD26CF4B2
        42183156EBC1098200B44F80097750498AB670CF633C11083508DA48501DD831
        3544716174442E770424177B45227F90118372864200358A7735678D42357E6C
        6D1B438456953E087724778C9D9601906C159CA573432035AB78247AAE42082A
        6CC20A42B595178924244DBE4306A16C035EC6422099B9352068102B025E4410
        2CC27F2D3ED497AAABDF44202EDAEC3631313A37EF428FE38109722A3E889978
        3855B373679D8F1B0B62245C304300270028201D382081018F30347C205B45A2
        868B210010E4E248C05E078528178C48404208090D7F70E058E14340050E26B4
        A5DA75E10CFE0017987425B22742DE820946638C70F0D102CC032FECB11B59D2
        070882AA147514E8C301D2852939D094612207D7223FCDA0CAA42C6B1EB43230
        A09CBBA081542D107201D474E2EC2D092C8ED26DB5C7455B45B94EDC7502C1C4
        00B03AFC4A8190B5632F3435428C58A043842F3B356A20902C0500810D845DB5
        235D4D408700B06307D8E14006EB2C104E5CD0BDFBC2EE137A32B0E0C0420771
        E31C9237A0E9EB5F2280BA5CCC489EBCF871EB927C05855EB9C6F0E3D4A9177F
        D14C2FC7F3D71C70405EBC3D7218CD763E9F4F0001841B186CE8B751603F0A11
        B745F153680416E85180009CF05133102C860600320460030A30047804051B6C
        C04B2727FED0504001257C48412704E4908300396CB089162EA4F0610930C248
        4C23DD9C68E30ACC3C01C2060980186305208ED2080536A288620E322C58C405
        1DF8E8248C2D004099924F20301A37471A7924015C01F0428C3F169080433284
        F0420400DE728B081964204283241429270144D410630140168041061F4110C0
        0B8086C00802295890821732B499C10D2B9CE10291720AC0804027C008248C0E
        08E2030030001A01A00C8060400BA49A0080006DA6704306CC24B8828D27CA50
        84012F06C0409D9F26F06904BA91EA400B1D5C4081AAAB66208140976C80E206
        0659B5410A1B5CB6A909677A9A01001790DAC2AF25C190EA0D29B4341501544A
        21C3A79ED506F0510DDB76C0AD0F24B459AC020EEE8104A0BABE208027C0FEDA
        029D3EB0B9E8A2B7365393A78076C0490D0EF8EB00C027649082C412375BD89F
        2FE81A81ACFCF6FBEF101BDCB0EAAA39344381A79F1A2010C3EE920AB00F104C
        AC28BDDAA17B666AECFEFAEE1089AA9AC2B1BE009042C6113854E7AF2DBFBC29
        9BE06ADA0C092A1A91EDB6A4A6B6692EE51A7C4406DAAAAC757C0A98A080C57B
        0401003B}
    end
    object Label41: TLabel
      AlignWithMargins = True
      Left = 1
      Top = 64
      Width = 149
      Height = 26
      Alignment = taCenter
      AutoSize = False
      Caption = 'Recalculando Aguarde...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
  end
end
