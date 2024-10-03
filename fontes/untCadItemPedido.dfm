inherited frmCadItemPedido: TfrmCadItemPedido
  Caption = 'Cadastro de Item do Pedido'
  ClientHeight = 683
  ClientWidth = 1224
  ExplicitWidth = 1230
  ExplicitHeight = 712
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 664
    Width = 1224
    ExplicitTop = 664
    ExplicitWidth = 1224
  end
  inherited pnlBotoes: TPanel
    Height = 664
    ExplicitHeight = 664
    inherited PageControl1: TPageControl
      Height = 635
      ExplicitHeight = 635
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 607
        inherited Panel1: TPanel
          Height = 607
          ExplicitHeight = 607
          inherited btnAtualizar: TJvXPButton
            Top = 279
            Enabled = False
            Visible = False
            ExplicitTop = 279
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
        ExplicitHeight = 607
        inherited Panel2: TPanel
          Height = 607
          ExplicitHeight = 607
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 635
      ExplicitTop = 635
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1108
    Height = 664
    ExplicitWidth = 1108
    ExplicitHeight = 664
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 1108
      Height = 664
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      TabStop = False
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object gbCampos: TGroupBox
          Left = 0
          Top = 0
          Width = 1100
          Height = 636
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
            Top = 278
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
            Visible = False
          end
          object Label7: TLabel
            Left = 16
            Top = 107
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
            Left = 303
            Top = 107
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
            Left = 495
            Top = 107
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
            Top = 107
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
            Left = 96
            Top = 360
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
            Left = 96
            Top = 400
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
            Left = 32
            Top = 530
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
            Left = 184
            Top = 150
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
            Left = 54
            Top = 487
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
            Top = 150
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
            Left = 32
            Top = 573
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
            Left = 495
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
            DataSource = dmPedido.dtsItemPedido
            ReadOnly = True
            TabOrder = 3
          end
          object dbDataEntrega: TJvDBDateEdit
            Left = 16
            Top = 294
            Width = 121
            Height = 21
            DataField = 'DATAENTREGA'
            DataSource = dmPedido.dtsItemPedido
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 4
            Visible = False
          end
          object dbQuantidade: TDBEdit
            Left = 16
            Top = 123
            Width = 162
            Height = 21
            Hint = 'Quantidade'
            Color = clInfoBk
            DataField = 'QUANTIDADE'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 5
          end
          object chkValorManual: TDBCheckBox
            Left = 204
            Top = 120
            Width = 93
            Height = 27
            TabStop = False
            Caption = 'Valor Manual ?'
            DataField = 'valormanual'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 6
            ValueChecked = 'S'
            ValueUnchecked = 'N'
            WordWrap = True
            OnClick = chkValorManualClick
            OnExit = chkValorManualExit
          end
          object dbSelecao: TDBComboBox
            Left = 303
            Top = 123
            Width = 169
            Height = 21
            Style = csDropDownList
            Color = clWhite
            DataField = 'SELECAOPRECO'
            DataSource = dmPedido.dtsItemPedido
            Items.Strings = (
              'PRE'#199'O 1'
              'PRE'#199'O 2'
              'PRE'#199'O 3'
              'PRE'#199'O 4'
              'PRE'#199'O 5')
            TabOrder = 7
            TabStop = False
            OnClick = dbSelecaoClick
            OnExit = dbSelecaoExit
          end
          object dbPrecoUnitario: TDBEdit
            Left = 495
            Top = 123
            Width = 115
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            TabStop = False
            Color = clInfoBk
            DataField = 'VALORUNITARIO'
            DataSource = dmPedido.dtsItemPedido
            Enabled = False
            TabOrder = 8
          end
          object dbVlTotal: TDBEdit
            Left = 616
            Top = 123
            Width = 137
            Height = 21
            Hint = 'Valor Total'
            TabStop = False
            Color = clBtnFace
            DataField = 'VALORTOTAL'
            DataSource = dmPedido.dtsItemPedido
            ReadOnly = True
            TabOrder = 9
            OnChange = dbVlTotalChange
          end
          object dbDesenho: TDBEdit
            Left = 96
            Top = 375
            Width = 737
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            CharCase = ecUpperCase
            DataField = 'DESENHO'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 11
            Visible = False
          end
          object dbMedida: TDBEdit
            Left = 96
            Top = 416
            Width = 737
            Height = 21
            CharCase = ecUpperCase
            DataField = 'MEDIDAS'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 12
            Visible = False
          end
          object dbValorQuilo: TDBEdit
            Left = 32
            Top = 546
            Width = 137
            Height = 21
            Hint = 'Valor por Quilo'
            Color = clInfoBk
            DataField = 'VALORQUILO'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 16
            Visible = False
          end
          object dbDesconto: TDBEdit
            Left = 184
            Top = 166
            Width = 162
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            TabStop = False
            DataField = 'PERCENTUALDESCONTO'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 14
            OnExit = dbDescontoExit
          end
          object dbValorDesconto: TDBEdit
            Left = 32
            Top = 503
            Width = 129
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            DataField = 'VALORDESCONTO'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 15
            Visible = False
          end
          object DBEdit1: TDBEdit
            Left = 16
            Top = 166
            Width = 162
            Height = 21
            TabStop = False
            DataField = 'PESOLIQUIDO'
            DataSource = dmPedido.dtsItemPedido
            Enabled = False
            TabOrder = 13
          end
          object txtVlrTotalDesc: TEdit
            Left = 32
            Top = 589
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 1
            OnExit = dbe_CODIGOAUXILIARExit
          end
          object dbe_CODUNDCONTROLE: TDBEdit
            Left = 648
            Top = 56
            Width = 105
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            TabStop = False
            DataField = 'CODUND'
            DataSource = dmPedido.dtsItemPedido
            Enabled = False
            TabOrder = 2
          end
        end
      end
      object tbsAcess: TTabSheet
        Caption = 'Acess'#243'rios'
        ImageIndex = 4
        OnShow = tbsAcessShow
        object JvNetscapeSplitter1: TJvNetscapeSplitter
          Left = 542
          Top = 0
          Height = 576
          Align = alRight
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitLeft = 486
          ExplicitHeight = 418
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 542
          Height = 576
          CustomHint = dmPrincipal.BalloonHint1
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Label23: TLabel
            Left = 0
            Top = 0
            Width = 542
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
            ExplicitWidth = 51
          end
          object cxGrid1: TcxGrid
            Left = 0
            Top = 13
            Width = 542
            Height = 563
            CustomHint = dmPrincipal.BalloonHint1
            Align = alClient
            PopupMenu = popItens
            TabOrder = 0
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dmPedido.dtsCRMESTRUVENDAPRODUTOS
              DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.Deleting = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxGridDBTableView1CODCOLIGADA: TcxGridDBColumn
                DataBinding.FieldName = 'CODCOLIGADA'
                Visible = False
              end
              object cxGridDBTableView1IDMOV: TcxGridDBColumn
                DataBinding.FieldName = 'IDMOV'
                Visible = False
              end
              object cxGridDBTableView1NSEQITMMOV: TcxGridDBColumn
                DataBinding.FieldName = 'NSEQITMMOV'
                Visible = False
              end
              object cxGridDBTableView1ID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                Visible = False
              end
              object cxGridDBTableView1CODCOLPRD: TcxGridDBColumn
                DataBinding.FieldName = 'CODCOLPRD'
                Visible = False
              end
              object cxGridDBTableView1IDPRD: TcxGridDBColumn
                DataBinding.FieldName = 'IDPRD'
                Visible = False
              end
              object cxGridDBTableView1NOMEFANTASIA: TcxGridDBColumn
                DataBinding.FieldName = 'NOMEFANTASIA'
                Options.Editing = False
                Width = 230
              end
              object cxGridDBTableView1VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR'
                Options.Editing = False
                Width = 75
              end
              object cxGridDBTableView1QTDE: TcxGridDBColumn
                DataBinding.FieldName = 'QTDE'
                Width = 75
              end
              object cxGridDBTableView1VALORORIGINAL: TcxGridDBColumn
                DataBinding.FieldName = 'VALORORIGINAL'
                Visible = False
              end
              object cxGridDBTableView1IDORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'IDORIGEM'
                Visible = False
              end
              object cxGridDBTableView1IDPEDIDO: TcxGridDBColumn
                DataBinding.FieldName = 'IDPEDIDO'
                Visible = False
              end
              object cxGridDBTableView1TOTALITEM: TcxGridDBColumn
                DataBinding.FieldName = 'TOTALITEM'
                Options.Editing = False
                Width = 80
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
        end
        object Panel5: TPanel
          Left = 0
          Top = 576
          Width = 1100
          Height = 60
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          object Panel14: TPanel
            Left = 0
            Top = 0
            Width = 1100
            Height = 60
            Align = alClient
            TabOrder = 0
            object Label25: TLabel
              Left = 1
              Top = 1
              Width = 1098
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
              Left = 208
              Top = 20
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
              Left = 352
              Top = 20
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
              Left = 782
              Top = 20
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
            object Label26: TLabel
              Left = 638
              Top = 20
              Width = 82
              Height = 13
              BiDiMode = bdLeftToRight
              Caption = 'Descontos (%)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object cxDBTextEdit3: TcxDBTextEdit
              Left = 208
              Top = 33
              DataBinding.DataField = 'TOTALGERAL'
              DataBinding.DataSource = dmPedido.dtsCRMESTRUVENDAPRODUTOS
              Properties.Alignment.Horz = taRightJustify
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit3PropertiesChange
              TabOrder = 0
              Width = 138
            end
            object cxDBTextEdit1: TcxDBTextEdit
              Left = 352
              Top = 33
              DataBinding.DataField = 'TOTALGERAL'
              DataBinding.DataSource = dmPedido.dtsExtra
              Properties.Alignment.Horz = taRightJustify
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit3PropertiesChange
              TabOrder = 1
              Width = 138
            end
            object cxTextEdit2: TcxTextEdit
              Left = 782
              Top = 33
              Properties.Alignment.Horz = taRightJustify
              Properties.ReadOnly = True
              TabOrder = 2
              Text = 'cxTextEdit2'
              Width = 138
            end
            object cxDBTextEdit2: TcxDBTextEdit
              Left = 638
              Top = 33
              DataBinding.DataField = 'DESCONTOACESSORIOS'
              DataBinding.DataSource = dmPedido.dtsItemPedido
              Properties.Alignment.Horz = taRightJustify
              Properties.ReadOnly = False
              Properties.OnChange = cxDBTextEdit3PropertiesChange
              TabOrder = 3
              OnExit = cxDBTextEdit2Exit
              Width = 138
            end
          end
        end
        object Panel6: TPanel
          Left = 552
          Top = 0
          Width = 548
          Height = 576
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 2
          object Label24: TLabel
            Left = 0
            Top = 0
            Width = 548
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
            ExplicitWidth = 40
          end
          object cxGrid2: TcxGrid
            Left = 0
            Top = 13
            Width = 548
            Height = 427
            Align = alClient
            PopupMenu = popItens
            TabOrder = 0
            object cxGridDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dmPedido.dtsExtra
              DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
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
                Width = 230
              end
              object cxGridDBTableView2Valor: TcxGridDBColumn
                DataBinding.FieldName = 'Valor'
                Options.Editing = False
                Width = 75
              end
              object cxGridDBTableView2qtde: TcxGridDBColumn
                Caption = 'Qtde.'
                DataBinding.FieldName = 'qtde'
                Options.Editing = False
                Width = 75
              end
              object cxGridDBTableView2TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'TOTALITEM'
                Options.Editing = False
                Width = 80
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxGridDBTableView2
            end
          end
          object Panel8: TPanel
            Left = 0
            Top = 440
            Width = 548
            Height = 136
            Align = alBottom
            BevelOuter = bvNone
            TabOrder = 1
            object Label36: TLabel
              Left = 0
              Top = 43
              Width = 548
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
              Transparent = False
              ExplicitWidth = 119
            end
            object Label41: TLabel
              Left = 0
              Top = 0
              Width = 548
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
              Transparent = False
              ExplicitWidth = 23
            end
            object DBMemo1: TDBMemo
              Left = 0
              Top = 56
              Width = 548
              Height = 80
              Align = alBottom
              DataField = 'OBSERVACAO'
              DataSource = dmPedido.dtsItemPedido
              TabOrder = 0
            end
            object DBMemo2: TDBMemo
              Left = 0
              Top = 13
              Width = 548
              Height = 30
              Align = alClient
              DataField = 'TAG'
              DataSource = dmPedido.dtsItemPedido
              TabOrder = 1
            end
          end
        end
      end
      object tsBarramento: TTabSheet
        Caption = 'Barramentos'
        ImageIndex = 5
        OnShow = tsBarramentoShow
        object Label27: TLabel
          Left = 0
          Top = 0
          Width = 1100
          Height = 13
          CustomHint = dmPrincipal.BalloonHint1
          Align = alTop
          Caption = 'Barramentos'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          ExplicitWidth = 71
        end
        object cxGrid3: TcxGrid
          Left = 0
          Top = 13
          Width = 1100
          Height = 563
          Align = alClient
          PopupMenu = popItens
          TabOrder = 0
          object cxGridDBTableView3: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dmPedido.dtsBarramentos
            DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxGridDBTableView3descricao: TcxGridDBColumn
              DataBinding.FieldName = 'descricao'
              Options.Editing = False
              Width = 230
            end
            object cxGridDBTableView3valor: TcxGridDBColumn
              DataBinding.FieldName = 'valor'
              Options.Editing = False
              Width = 75
            end
            object cxGridDBTableView3qtde: TcxGridDBColumn
              DataBinding.FieldName = 'qtde'
              Width = 75
            end
            object cxGridDBTableView3TOTAL: TcxGridDBColumn
              DataBinding.FieldName = 'TOTALITEM'
              Options.Editing = False
              Width = 80
            end
          end
          object cxGridLevel3: TcxGridLevel
            GridView = cxGridDBTableView3
          end
        end
        object Panel4: TPanel
          Left = 0
          Top = 576
          Width = 1100
          Height = 60
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          object Panel7: TPanel
            Left = 0
            Top = 0
            Width = 1100
            Height = 60
            Align = alClient
            TabOrder = 0
            object Label31: TLabel
              Left = 1
              Top = 1
              Width = 1098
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
            object Label32: TLabel
              Left = 208
              Top = 20
              Width = 71
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'Barramentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label37: TLabel
              Left = 782
              Top = 20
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
            object Label38: TLabel
              Left = 638
              Top = 20
              Width = 82
              Height = 13
              BiDiMode = bdLeftToRight
              Caption = 'Descontos (%)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object cxDBTextEdit4: TcxDBTextEdit
              Left = 208
              Top = 33
              DataBinding.DataField = 'TOTALGERAL'
              DataBinding.DataSource = dmPedido.dtsBarramentos
              Properties.Alignment.Horz = taRightJustify
              Properties.ReadOnly = True
              Properties.OnChange = cxDBTextEdit4PropertiesChange
              TabOrder = 0
              Width = 138
            end
            object cxTextEdit1: TcxTextEdit
              Left = 782
              Top = 33
              Properties.Alignment.Horz = taRightJustify
              Properties.ReadOnly = True
              TabOrder = 1
              Text = 'cxTextEdit2'
              Width = 138
            end
            object cxDBTextEdit6: TcxDBTextEdit
              Left = 638
              Top = 33
              DataBinding.DataField = 'DESCONTOBARRAMENTOS'
              DataBinding.DataSource = dmPedido.dtsItemPedido
              Properties.Alignment.Horz = taRightJustify
              Properties.ReadOnly = False
              Properties.OnChange = cxDBTextEdit4PropertiesChange
              TabOrder = 2
              OnExit = cxDBTextEdit6Exit
              Width = 138
            end
          end
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Hist'#243'rico'
        ImageIndex = 2
        object Panel11: TPanel
          Left = 0
          Top = 41
          Width = 1100
          Height = 595
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object JvNetscapeSplitter3: TJvNetscapeSplitter
            Left = 1069
            Top = 0
            Width = 9
            Height = 595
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
            Left = 1039
            Top = 0
            Width = 9
            Height = 595
            Align = alRight
            MinSize = 18
            Maximized = True
            Minimized = False
            ButtonCursor = crDefault
            ExplicitLeft = 837
            ExplicitTop = 6
            ExplicitHeight = 484
            RestorePos = 352
          end
          object pnlObsDigitada: TPanel
            Left = 0
            Top = 0
            Width = 1039
            Height = 595
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 0
            object JvLabel3: TJvLabel
              Left = 0
              Top = 0
              Width = 17
              Height = 595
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
              ExplicitHeight = 158
            end
            object memObsDigitada: TDBMemo
              Left = 17
              Top = 0
              Width = 1022
              Height = 595
              Align = alClient
              Color = clSilver
              DataField = 'obsDigitada'
              DataSource = dmPedido.dtsItemPedido
              ReadOnly = True
              ScrollBars = ssVertical
              TabOrder = 0
            end
          end
          object pnlHistorico: TPanel
            Left = 1078
            Top = 0
            Width = 22
            Height = 595
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 1
            object JvLabel4: TJvLabel
              Left = 0
              Top = 0
              Width = 17
              Height = 595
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
              ExplicitHeight = 182
            end
            object memHist: TDBMemo
              Left = 17
              Top = 0
              Width = 5
              Height = 595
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
            Left = 1048
            Top = 0
            Width = 21
            Height = 595
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 2
            object JvLabel6: TJvLabel
              Left = 0
              Top = 0
              Width = 17
              Height = 595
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
              ExplicitHeight = 242
            end
            object memObsOPCs: TDBMemo
              Left = 17
              Top = 0
              Width = 4
              Height = 595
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
          Width = 1100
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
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
            DataSource = dmPedido.dtsItemPedido
            ReadOnly = True
            TabOrder = 2
          end
        end
      end
      object TabSheet4: TTabSheet
        Caption = 'Tabelas'
        ImageIndex = 3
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
          DataSource = dmPedido.dtsItemPedido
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
          DataSource = dmPedido.dtsItemPedido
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
          DataSource = dmPedido.dtsItemPedido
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
          DataSource = dmPedido.dtsItemPedido
          ReadOnly = True
          TabOrder = 3
        end
      end
    end
  end
  object popItens: TPopupMenu
    OnPopup = popItensPopup
    Left = 40
    Top = 248
    object NovoItem1: TMenuItem
      Caption = 'Novo Item'
      OnClick = NovoItem1Click
    end
    object EditarItem1: TMenuItem
      Caption = 'Editar Item'
      OnClick = EditarItem1Click
    end
    object ExcluirItem1: TMenuItem
      Caption = 'Excluir Item'
      OnClick = ExcluirItem1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object SelecionarItem1: TMenuItem
      Caption = 'Selecionar Item'
      OnClick = SelecionarItem1Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object ImportarEstrutura1: TMenuItem
      Caption = 'Importar Estrutura'
      OnClick = ImportarEstrutura1Click
    end
    object DefinirEstruturacomoPadro1: TMenuItem
      Caption = 'Definir Estrutura como Padr'#227'o'
      OnClick = DefinirEstruturacomoPadro1Click
    end
  end
end
