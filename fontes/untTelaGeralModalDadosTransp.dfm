inherited frmTelaGeralModalDadosTransp: TfrmTelaGeralModalDadosTransp
  Caption = 'Dados Transportadora'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlPrincipal: TPanel
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 1372
      Height = 670
      ActivePage = TabSheet1
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 2
      ExplicitTop = 2
      ExplicitWidth = 205
      ExplicitHeight = 301
      object TabSheet1: TTabSheet
        Caption = 'Identifica'#231#227'o'
        ImageIndex = 1
        object Label1: TLabel
          Left = 16
          Top = 15
          Width = 79
          Height = 13
          Caption = 'C'#243'digo Cli./For.:'
        end
        object Label2: TLabel
          Left = 416
          Top = 87
          Width = 76
          Height = 13
          Caption = 'Inscr. Estadual:'
        end
        object Label3: TLabel
          Left = 16
          Top = 111
          Width = 23
          Height = 13
          Caption = 'Rua:'
        end
        object Label4: TLabel
          Left = 16
          Top = 135
          Width = 41
          Height = 13
          Caption = 'N'#250'mero:'
        end
        object Label5: TLabel
          Left = 208
          Top = 135
          Width = 69
          Height = 13
          Caption = 'Complemento:'
        end
        object Label6: TLabel
          Left = 416
          Top = 135
          Width = 28
          Height = 13
          Caption = 'Bairro'
        end
        object Label7: TLabel
          Left = 16
          Top = 159
          Width = 23
          Height = 13
          Caption = 'CEP:'
        end
        object Label8: TLabel
          Left = 208
          Top = 159
          Width = 37
          Height = 13
          Caption = 'Cidade:'
        end
        object Label9: TLabel
          Left = 416
          Top = 159
          Width = 17
          Height = 13
          Caption = 'UF:'
        end
        object Label10: TLabel
          Left = 552
          Top = 159
          Width = 23
          Height = 13
          Caption = 'Pa'#237's:'
        end
        object Label11: TLabel
          Left = 16
          Top = 184
          Width = 46
          Height = 13
          Caption = 'Telefone:'
        end
        object Label12: TLabel
          Left = 16
          Top = 208
          Width = 22
          Height = 13
          Caption = 'Fax:'
        end
        object Label13: TLabel
          Left = 248
          Top = 208
          Width = 32
          Height = 13
          Caption = 'E-Mail:'
        end
        object Label14: TLabel
          Left = 16
          Top = 232
          Width = 43
          Height = 13
          Caption = 'Contato:'
        end
        object Label15: TLabel
          Left = 16
          Top = 40
          Width = 75
          Height = 13
          Caption = 'Nome Fantasia:'
        end
        object Label16: TLabel
          Left = 16
          Top = 64
          Width = 31
          Height = 13
          Caption = 'Nome:'
        end
        object Label17: TLabel
          Left = 16
          Top = 87
          Width = 73
          Height = 13
          Caption = 'CNPJ/CPF/CEI:'
        end
        object DBText1: TDBText
          Left = 104
          Top = 15
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'CODTRA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText2: TDBText
          Left = 104
          Top = 40
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'NOMEFANTASIA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText3: TDBText
          Left = 104
          Top = 64
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'NOME'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText4: TDBText
          Left = 104
          Top = 87
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'CGC'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText5: TDBText
          Left = 496
          Top = 87
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'INSCRESTADUAL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText6: TDBText
          Left = 104
          Top = 111
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'RUA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText7: TDBText
          Left = 104
          Top = 135
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'NUMERO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText8: TDBText
          Left = 280
          Top = 135
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'COMPLEMENTO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText9: TDBText
          Left = 456
          Top = 135
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'BAIRRO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText10: TDBText
          Left = 104
          Top = 159
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'CEP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText11: TDBText
          Left = 104
          Top = 184
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'TELEFONE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText12: TDBText
          Left = 104
          Top = 208
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'FAX'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText13: TDBText
          Left = 104
          Top = 232
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'CONTATO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText14: TDBText
          Left = 280
          Top = 159
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'CIDADE'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText15: TDBText
          Left = 456
          Top = 159
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'CODETD'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText16: TDBText
          Left = 584
          Top = 159
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'PAIS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText17: TDBText
          Left = 288
          Top = 208
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'EMAIL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
  end
end
