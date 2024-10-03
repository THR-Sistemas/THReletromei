inherited frmVisaoPedido: TfrmVisaoPedido
  Caption = 'Vis'#227'o de Pedido'
  ClientHeight = 650
  ClientWidth = 1114
  ExplicitWidth = 1130
  ExplicitHeight = 689
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 627
    Width = 1114
    ExplicitTop = 627
    ExplicitWidth = 1114
  end
  inherited pnlBotoes: TPanel
    Height = 627
    ExplicitHeight = 627
    inherited pnlMovimento: TPanel
      Top = 598
      Visible = False
      ExplicitTop = 598
    end
    inherited Panel1: TPanel
      Top = 569
      Visible = False
      ExplicitTop = 569
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 569
      ExplicitHeight = 569
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 541
        inherited Panel2: TPanel
          Height = 541
          ExplicitHeight = 541
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 998
    Height = 627
    ExplicitWidth = 998
    ExplicitHeight = 627
    inherited cxGrid1: TcxGrid
      Top = 113
      Width = 998
      Height = 279
      ExplicitTop = 113
      ExplicitWidth = 998
      ExplicitHeight = 279
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        PopupMenu = pImprimeGrid
        DataController.DataSource = dmPedido.dtsPedido
        Images = ImageList2
        OptionsSelection.MultiSelect = True
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
        end
        object cxGrid1DBTableView1IDMOV: TcxGridDBColumn
          DataBinding.FieldName = 'IDMOV'
          Width = 72
        end
        object cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn
          DataBinding.FieldName = 'NUMEROMOV'
          Width = 80
        end
        object cxGrid1DBTableView1STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ImageList2
          Properties.Items = <
            item
              ImageIndex = 0
              Value = 'Or'#231'amento'
            end
            item
              ImageIndex = 13
              Value = 'Or'#231'amento Perdido'
            end
            item
              ImageIndex = 2
              Value = 'Cancelado'
            end
            item
              ImageIndex = 1
              Value = 'Pedido de Venda'
            end
            item
              ImageIndex = 10
              Value = 'Bloqueado'
            end
            item
              ImageIndex = 3
              Value = 'Or'#231'amento/Compra'
            end
            item
              ImageIndex = 14
              Value = 'Engenharia'
            end
            item
              ImageIndex = 15
              Value = 'Planejamento'
            end
            item
              ImageIndex = 16
              Value = 'Expedi'#231#227'o'
            end
            item
              ImageIndex = 18
              Value = 'Corte'
            end
            item
              ImageIndex = 19
              Value = 'Reposi'#231#227'o de Estoque'
            end
            item
              ImageIndex = 21
              Value = 'Montagem'
            end>
          Properties.ShowDescriptions = False
          Width = 55
        end
        object cxGrid1DBTableView1DESCRICAOSTATUS: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOSTATUS'
          Width = 148
        end
        object cxGrid1DBTableView1INTEGRADO: TcxGridDBColumn
          DataBinding.FieldName = 'INTEGRADO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = dmPedido.ImageList2
          Properties.Items = <
            item
              ImageIndex = 5
              Value = 'N'
            end
            item
              ImageIndex = 6
              Value = 'S'
            end
            item
              ImageIndex = 14
              Value = 'P'
            end>
          Width = 56
        end
        object cxGrid1DBTableView1DESCRICAOINTEGRADO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOINTEGRADO'
          Width = 107
        end
        object cxGrid1DBTableView1STATUSENG: TcxGridDBColumn
          DataBinding.FieldName = 'STATUSENG'
          Width = 102
        end
        object cxGrid1DBTableView1DATAFECHAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAFECHAMENTO'
          Width = 108
        end
        object cxGrid1DBTableView1IDTIPOPEDIDO: TcxGridDBColumn
          DataBinding.FieldName = 'IDTIPOPEDIDO'
        end
        object cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAEMISSAO'
        end
        object cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'DATAENTREGA'
        end
        object cxGrid1DBTableView1PRAZOENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'PRAZOENTREGA'
        end
        object cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn
          DataBinding.FieldName = 'CODFILIAL'
        end
        object cxGrid1DBTableView1CODCFO: TcxGridDBColumn
          DataBinding.FieldName = 'CODCFO'
        end
        object cxGrid1DBTableView1CODCOLCFO: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLCFO'
        end
        object cxGrid1DBTableView1CODLOC: TcxGridDBColumn
          DataBinding.FieldName = 'CODLOC'
        end
        object cxGrid1DBTableView1IDNAT: TcxGridDBColumn
          DataBinding.FieldName = 'IDNAT'
        end
        object cxGrid1DBTableView1CODCPG: TcxGridDBColumn
          DataBinding.FieldName = 'CODCPG'
        end
        object cxGrid1DBTableView1NUMPEDIDO: TcxGridDBColumn
          DataBinding.FieldName = 'NUMPEDIDO'
        end
        object cxGrid1DBTableView1CODRPR: TcxGridDBColumn
          DataBinding.FieldName = 'CODRPR'
        end
        object cxGrid1DBTableView1IDREVISAOORCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'IDREVISAOORCAMENTO'
        end
        object cxGrid1DBTableView1CONTATOORCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'CONTATOORCAMENTO'
        end
        object cxGrid1DBTableView1TIPOFRETE: TcxGridDBColumn
          DataBinding.FieldName = 'TIPOFRETE'
        end
        object cxGrid1DBTableView1CODTRA: TcxGridDBColumn
          DataBinding.FieldName = 'CODTRA'
        end
        object cxGrid1DBTableView1HISTORICO: TcxGridDBColumn
          DataBinding.FieldName = 'HISTORICO'
        end
        object cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOCRIACAO'
        end
        object cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATACRIACAO'
        end
        object cxGrid1DBTableView1USUARIOALTERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOALTERACAO'
        end
        object cxGrid1DBTableView1DATAALTERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAALTERACAO'
        end
        object cxGrid1DBTableView1VALORBRUTO: TcxGridDBColumn
          DataBinding.FieldName = 'VALORBRUTO'
        end
        object cxGrid1DBTableView1VALORLIQUIDO: TcxGridDBColumn
          DataBinding.FieldName = 'VALORLIQUIDO'
        end
        object cxGrid1DBTableView1VALORIPI: TcxGridDBColumn
          DataBinding.FieldName = 'VALORIPI'
        end
        object cxGrid1DBTableView1VALORST: TcxGridDBColumn
          DataBinding.FieldName = 'VALORST'
        end
        object cxGrid1DBTableView1COMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'COMISSAO'
        end
        object cxGrid1DBTableView1IDMOTIVO: TcxGridDBColumn
          DataBinding.FieldName = 'IDMOTIVO'
        end
        object cxGrid1DBTableView1CODTMV: TcxGridDBColumn
          DataBinding.FieldName = 'CODTMV'
        end
        object cxGrid1DBTableView1SERIE: TcxGridDBColumn
          DataBinding.FieldName = 'SERIE'
        end
        object cxGrid1DBTableView1STATUSORIGINAL: TcxGridDBColumn
          DataBinding.FieldName = 'STATUSORIGINAL'
        end
        object cxGrid1DBTableView1MOTIVOBLOQUEIO: TcxGridDBColumn
          DataBinding.FieldName = 'MOTIVOBLOQUEIO'
        end
        object cxGrid1DBTableView1MOTIVODESBLOQUEIO: TcxGridDBColumn
          DataBinding.FieldName = 'MOTIVODESBLOQUEIO'
        end
        object cxGrid1DBTableView1USUARIODESBLOQUEIO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIODESBLOQUEIO'
        end
        object cxGrid1DBTableView1DATADESBLOQUEIO: TcxGridDBColumn
          DataBinding.FieldName = 'DATADESBLOQUEIO'
        end
        object cxGrid1DBTableView1USUARIOBLOQUEIO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOBLOQUEIO'
        end
        object cxGrid1DBTableView1DATABLOQUEIO: TcxGridDBColumn
          DataBinding.FieldName = 'DATABLOQUEIO'
        end
        object cxGrid1DBTableView1USUARIOINTEGRACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOINTEGRACAO'
        end
        object cxGrid1DBTableView1DATAINTEGRACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAINTEGRACAO'
        end
        object cxGrid1DBTableView1IDMOVGERADO: TcxGridDBColumn
          DataBinding.FieldName = 'IDMOVGERADO'
        end
        object cxGrid1DBTableView1NORDEMGERADO: TcxGridDBColumn
          DataBinding.FieldName = 'NORDEMGERADO'
        end
        object cxGrid1DBTableView1USUARIOESTORNO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOESTORNO'
        end
        object cxGrid1DBTableView1DATAESTORNO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAESTORNO'
        end
        object cxGrid1DBTableView1OBS: TcxGridDBColumn
          DataBinding.FieldName = 'OBS'
        end
        object cxGrid1DBTableView1DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCONTO'
        end
        object cxGrid1DBTableView1comentario: TcxGridDBColumn
          DataBinding.FieldName = 'comentario'
        end
        object cxGrid1DBTableView1IDFOLLOWUP: TcxGridDBColumn
          DataBinding.FieldName = 'IDFOLLOWUP'
        end
        object cxGrid1DBTableView1DATAFOLLOWUP: TcxGridDBColumn
          DataBinding.FieldName = 'DATAFOLLOWUP'
        end
        object cxGrid1DBTableView1NOMECLIENTE: TcxGridDBColumn
          DataBinding.FieldName = 'NOMECLIENTE'
        end
        object cxGrid1DBTableView1CNPJCLIENTE: TcxGridDBColumn
          DataBinding.FieldName = 'CNPJCLIENTE'
        end
        object cxGrid1DBTableView1NOMETRANSP: TcxGridDBColumn
          DataBinding.FieldName = 'NOMETRANSP'
        end
        object cxGrid1DBTableView1DESCRICAOTIPOPEDIDO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOTIPOPEDIDO'
        end
        object cxGrid1DBTableView1NOMEFILIAL: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEFILIAL'
        end
        object cxGrid1DBTableView1NOMELOCALESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'NOMELOCALESTOQUE'
        end
        object cxGrid1DBTableView1NOMENATUREZA: TcxGridDBColumn
          DataBinding.FieldName = 'NOMENATUREZA'
        end
        object cxGrid1DBTableView1CODNATUREZA: TcxGridDBColumn
          DataBinding.FieldName = 'CODNATUREZA'
        end
        object cxGrid1DBTableView1DESCRICAOCPG: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOCPG'
        end
        object cxGrid1DBTableView1NOMEREPRESENTANTE: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEREPRESENTANTE'
        end
        object cxGrid1DBTableView1DESCRICAOREVISAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOREVISAO'
        end
        object cxGrid1DBTableView1DESCRICAOMOTIVO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOMOTIVO'
        end
        object cxGrid1DBTableView1FRETE: TcxGridDBColumn
          DataBinding.FieldName = 'FRETE'
        end
        object cxGrid1DBTableView1CIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'CIDADE'
        end
        object cxGrid1DBTableView1CODETD: TcxGridDBColumn
          DataBinding.FieldName = 'CODETD'
          Width = 28
        end
        object cxGrid1DBTableView1DESCRICAOFOLLOWUP: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOFOLLOWUP'
          Width = 280
        end
        object cxGrid1DBTableView1EMBALAGEM: TcxGridDBColumn
          DataBinding.FieldName = 'EMBALAGEM'
        end
        object cxGrid1DBTableView1VOLUME: TcxGridDBColumn
          DataBinding.FieldName = 'VOLUME'
        end
        object cxGrid1DBTableView1PESOLIQUIDO: TcxGridDBColumn
          DataBinding.FieldName = 'PESOLIQUIDO'
        end
        object cxGrid1DBTableView1PESOBRUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PESOBRUTO'
        end
        object cxGrid1DBTableView1IDMOVSOL: TcxGridDBColumn
          DataBinding.FieldName = 'IDMOVSOL'
          Width = 81
        end
        object cxGrid1DBTableView1DTPREVLIBERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DTPREVLIBERACAO'
          Width = 109
        end
        object cxGrid1DBTableView1CODUSUPROJETISTA: TcxGridDBColumn
          DataBinding.FieldName = 'CODUSUPROJETISTA'
        end
        object cxGrid1DBTableView1DTSOLICITACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DTSOLICITACAO'
          Width = 108
        end
        object cxGrid1DBTableView1INICIOPROJETO: TcxGridDBColumn
          DataBinding.FieldName = 'INICIOPROJETO'
          Width = 105
        end
        object cxGrid1DBTableView1FIMPROJETO: TcxGridDBColumn
          DataBinding.FieldName = 'FIMPROJETO'
          Width = 107
        end
        object cxGrid1DBTableView1TEMPOPROJETO: TcxGridDBColumn
          DataBinding.FieldName = 'TEMPOPROJETO'
          Width = 84
        end
        object cxGrid1DBTableView1TEMSOLICITACAO: TcxGridDBColumn
          DataBinding.FieldName = 'TEMSOLICITACAO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = ImageList2
          Properties.Items = <
            item
              ImageIndex = 8
              Value = 1
            end
            item
              ImageIndex = 7
              Value = 0
            end>
          Properties.ShowDescriptions = False
          Width = 126
        end
        object cxGrid1DBTableView1GERAEXPEDICAO: TcxGridDBColumn
          DataBinding.FieldName = 'GERAEXPEDICAO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Images = dmPrincipal.imgList
          Properties.Items = <
            item
              ImageIndex = 5
              Value = 1
            end
            item
              Value = 0
            end>
          Properties.ShowDescriptions = False
        end
        object cxGrid1DBTableView1Column1: TcxGridDBColumn
          DataBinding.FieldName = 'HORASPROJETO'
          Width = 84
        end
        object cxGrid1DBTableView1Column2: TcxGridDBColumn
          DataBinding.FieldName = 'DATAMETAFINALIZACAO'
          Width = 134
        end
        object cxGrid1DBTableView1Column3: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOVALIDADOR'
        end
        object cxGrid1DBTableView1Column4: TcxGridDBColumn
          DataBinding.FieldName = 'DATAVALIDADOR'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 998
      Height = 84
      ExplicitWidth = 998
      ExplicitHeight = 84
      object Label2: TLabel [0]
        Left = 638
        Top = 59
        Width = 53
        Height = 13
        Align = alCustom
        Alignment = taCenter
        Caption = 'Data Inicial'
        Transparent = True
      end
      object Label3: TLabel [1]
        Left = 826
        Top = 59
        Width = 48
        Height = 13
        Align = alCustom
        Alignment = taCenter
        Caption = 'Data Final'
        Transparent = True
      end
      inherited edtPesquisa: TEdit
        Top = 55
        ExplicitTop = 55
      end
      inherited cbPesquisa: TComboBox
        Top = 55
        ExplicitTop = 55
      end
      inherited btnLocalizar: TJvXPButton
        Top = 53
        ExplicitTop = 53
      end
      inherited cbFiltro: TCheckBox
        Left = 361
        Top = 46
        ExplicitLeft = 361
        ExplicitTop = 46
      end
      object cmbFiltro2: TcxImageComboBox
        Left = 638
        Top = 15
        EditValue = '0'
        Properties.Images = ImageList2
        Properties.Items = <
          item
            Description = 'N'#227'o Integrado'
            ImageIndex = 5
            Value = 0
          end
          item
            Description = 'Integrado'
            ImageIndex = 6
            Value = 1
          end
          item
            Description = 'Parcialmente Integrado'
            ImageIndex = 20
            Value = 2
          end
          item
            Description = 'Todos'
            ImageIndex = 12
            Value = 3
          end>
        TabOrder = 4
        OnClick = cmbFiltro2Click
        Width = 149
      end
      object cmbFiltro1: TcxImageComboBox
        Left = 491
        Top = 15
        EditValue = '0'
        Properties.Images = ImageList2
        Properties.Items = <
          item
            Description = 'Todos'
            ImageIndex = 11
            Value = 0
          end
          item
            Description = 'Pedidos de Venda'
            ImageIndex = 1
            Value = 1
          end
          item
            Description = 'Cancelado'
            ImageIndex = 2
            Value = 3
          end
          item
            Description = 'Engenharia'
            ImageIndex = 14
            Value = 4
          end
          item
            Description = 'Planejamento'
            ImageIndex = 15
            Value = 5
          end
          item
            Description = 'Expedi'#231#227'o'
            ImageIndex = 16
            Value = 6
          end
          item
            Description = 'Corte'
            ImageIndex = 18
            Value = 7
          end
          item
            Description = 'Reposi'#231#227'o de Estoque'
            ImageIndex = 19
            Value = 8
          end
          item
            Description = 'Montagem'
            ImageIndex = 21
            Value = 9
          end>
        TabOrder = 5
        OnClick = cmbFiltro1Click
        Width = 141
      end
      object btnImprimir: TJvXPButton
        Left = 3
        Top = 7
        Width = 50
        Height = 36
        CustomHint = dmPrincipal.BalloonHint1
        TabOrder = 6
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D494844520000001C
          0000001C0806000000720DDF940000000467414D410000B18F0BFC6105000000
          097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
          72650041646F62652046697265776F726B734FB31F4E000006A949444154484B
          95966B4C544714C749DBA4B526B5F181461E4DEC078AA2A02E52C55A04455E0B
          2C028AA082F27E65110D166D5940833C543418AD600C0A18F58B4A8BBC6CACAD
          698D266A0B0A228FDDE5B12B2268E207C0BDA7E73F72A9C0B64D27F9EDCC9D7B
          E7FC67CE3933B316446496B8B858FBB2B2D29A8ACA8AEAF3E7CF0B2A2A2AAA2B
          2B2BA7505555557DF1E2C5EA4B972EFD5856565665696939DD9C4D60B613E4E7
          E77FF5E4C913D2EBF59256AB957440A713E8757A09FDDDFA6EA9A7A747EAEDED
          95FAFAFA24E3B367F46753D390B595D54C733681D94EA0D16429DA5850DBA5A5
          CECECE71BABABAA84BAB25AD4E27D0EBBB05DDDDDD643418E8E1830783161616
          1F9BB309CC76820307F22A8440671775B477504747C7DF82022DE9B42C08747A
          E2D5526F6F1F35373F1ACDC8C84C37671398ED04F9F945CD30ACEDD40A511979
          12E8D769F5424CAC10823DBDD4DADA46797985E5E66C02B39D805778B7A3BD5D
          0860753278E69812C772023DEC52439F815A1EB7526EEEA1EFCDD904663B41EE
          81BC7B4F9F3E15EE9B2C88BEB742107E0B271171E2D0A3E6C7949393F7FF0535
          9ADC5FDBDA9E8AD5981313AE946131CE5632188DD4D4D44CD99A8345E66C02F1
          63FB99ADEDA2458B021C1C1CFC162F5EECCBB56F5656CE6318C7AC614C86B700
          F57172F48DD506CE4CA3C148FDBC25060707A99D136C5FE6773FB00D2F67E715
          7E2E2E2E4A6767677F1B1BDB19E3828AE58A620F770F5ABF7E3DF9F8F8504040
          00D9D97D418E8E8EB47CF972522814021EF8AF289C15B464C9121EA3A04D9B36
          914AA522FF007F522AFDC8E54B97F07141B55A5D5B50504025252523E5E5E523
          67CE9C197173739318F2F2F2227F7F7FDAB871236DDEBC99C2C3C3292222629C
          B0B0300A0909A1C0C040F2F6F62137B7AFD1365DB87061B8B4B474F8C89123C3
          393939141B1B5B2004B9CC3A5C54D47AF9F265AAABABA3FBF7EFD3EDDBB72536
          6C4A4848A05DBB765166662665676773BAE751616121151515D1E1C38745FBD0
          A1439C95B9B47FFF7EDABD7B37C5C5C5517A7ABA343434284E9F969616E9CE9D
          3B545C5C7C4D08CE9E3DFBF3E89D3BB5308C41050585A4D1684CEC1AD38A152B
          68D5AA55B466CD1A5ABB762DAD5BB78E3C3D3D278030B8BBBB8B6F5C5D5D85EB
          E1193E63A5B367CF9ACE959F339D3E7D1A13BE210439591C5481AA1EB825223C
          82589C121313A52D5BB648A121A1C28D809F69EBD6ADB46DDB368A8C8CA41D3B
          7650747434C5C4C44C60278F4F4A4AA2B4B43413BF37C5C7C79B525353F1FC8B
          105CBA6CA9826768C42C3163A55249A1A1A1A4E4B861451B366C107104DEDEDE
          22A9FCFCFC445C0162171414340E9EC7262445456E97A2B94E4E4EC6F3EF2280
          4E4E8EAE2CD20F01952A90828383296C73980463BEBEBE6202B2711964B10C04
          649095A839FE527C7C82949498482929298829627B8FE5DEB3E05809C1205590
          C8B688AD111868E27D242D5CB890D8E5E3E07932F6F6F613B0B3B32327272769
          27AF0C62EAB434DABB772FDC0CC1F721B86A9D87C7336F2F6FE1AA1076A7EB6A
          5769DEBC79928D8D0D595B5B8F636565F59FE03B4E44DE46C1C8054A4D4DA13D
          7BF6505C7CDC5DB1423E5996719C0C5E2C081762A3C255C83AB8F3DDD801B4E5
          3EC417598A58CB7D1E1EEEFCECC9718CA2C484444A1E73694C74CC6F08A1C582
          050BEC79F37623D051515114C51FAAD5698440F30140C78E1DC31E121C3F7E9C
          8E1E3D2ADAA84F9C3841A74E9DA293274F8A36E07F0ABCBDBE157B37636F067D
          B36F1F656569B0DA9F45964E9BF6D17C56EF484949153342AAABD3D4C2D0E8E8
          A838987180CBD712CE57B90FB73C6A809BE5E5CB97F4EAD52B2A2D2D13AEE42D
          414929C9228E91DBB7D7CA27CD877CB43DC049825961F919191974E5CA157E4F
          64E41BE0F9F3E7343434246A18EDEFEFA7818101F10E3578F1E2057F2D893157
          AF5E63C154317988E2C4E2EC1797B2384BD99D25FCC100A7713F9F79066EBF6C
          68681483610802108461DC0858852C82362682DA64328931F5F58D12BBF0051F
          1446B6FD1C70BC13F8D55B412ED3185BC69A99C5C9937BEB160E0612C600AE25
          08C0CDC3C3C3F4FAF56B1A1919116DF401B95CBF5E27AD5CB952C5B62C199B31
          BB1FF0ABB78293512A030EE2109724495CBCB8071143C44EFE4B8167D4B82F51
          E31BB9DCBC798B7CBC7D3DB939C5F6940EB07AF59A5C1842C12A50208E02B7BD
          79F346B4E522BF93CBC3877FD09C3973DDB939C5F6940E307FFE7CDBEAEAEACA
          868686BAC6C6C67AAE411DA8AFAF6FE06BAC7132B5B5B5376A6A6A7EC2377C17
          E6CB2E9CCC948E77E1329D9931C627637CCACC7A879963F51C662EF38F7FF389
          C8E22F8A77DF220EA4FBB00000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnImprimirClick
      end
      object btIntegrar: TJvXPButton
        Left = 59
        Top = 7
        Width = 80
        Height = 36
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Pedido - Integrar'
        TabOrder = 7
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
          000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C0000038F49444154484BB5535B4F5457182526C5F8D6F4CD687C31BE1153
          B50A268A55611C0A0EC88C30C870D3803788BEF9077CF5A90DB12928C294CBC0
          78034DEB0DB4AD0A11191D6DD518F5C12B0A8297E13633CBF5EDCD1E8E2415E6
          C195AC9C73D6FEBEB5F639E7DB09001204A5779150721B89257750C9FB2E728C
          F79889AC134A6D574910954501242A4342799B004F2F16786EA28F44C57FC0BE
          C7C0FED9F089E6CE7B80F4D2A7AFB0070B3E0BF0F421D17D2D1A745F032A1F00
          7B19B0E75F6037773713A54EB8F73E50F510705F27AF468385BD488C05B83A23
          555BBB58C857DE758BBBE923B91B6145EFFFD3D4A8FA00036FD383A1E2E5BA14
          A98A056477847A3CFF00E52C2E6763F90D20F0962BB3446048F7487F05C3C4CB
          D11EEAE1920E70748C8F6FEF067650DAC16B6050F5C505D990F48A8778892765
          1D90757204A54C2DBBAA69D0FE8AAFCDFFB19B3F505DA771671038FD7CB29830
          FDE295793224920EB0FB3FA0E80A623428E54ECAB8A3E9BA792EE15014FF3D29
          12457F4DADD9DBDE8BA4036CBE7728EC448C069ECB539A55B76A56DDD46FBB04
          D85A8645D2011B9B86E03ECFF1BAA0695070714AB3EA56CDAA9BFA7C7A6D6C54
          53A203D67B0790F70790F7A7A641FEB9C99B2FC05A23F7D2BF955EEB1BDE88A4
          0352EB5EC3D90138CF681A14F21BCF84027E7703D759DD9F4BAFD4A3FD22E980
          35B52FB1E554045B4E47150D0A380DC59CED62CEF636CB7495F24095F1501671
          F6F379A80C72DBA1FA734E85B1A6E685483A60F5E16770F827E0381E563430CF
          4217BFAB411E4DAD6B06D927A2EA79B37F1CE249E880E4EAA7C8F28D21AB755C
          D1C03C0B5D9C0C0327C3AC6B069BFD11E593D93282E46A4BC0AAC3FDB0377E44
          46D3087EF24DC88282F74E1819CDA38A39FC794EEEDCC9A06C7E67A34B8D4166
          5B14F6A690F2124F4207A41CF938915E3F0C9BF73D0322E8B69CCED9A29B9F3C
          C31786ADE11DD28E0D21B9F6831CE5C937383270776DCD20D2EA86606B1C4346
          AB6E982DA4D6EEE3E1FA7D5479889778724907241DEC3E94DC00A4D587B0A176
          10E9DE31D89AF9BA0CB2B77D999B5A68DC18465AC388EA150FF112CF58C0BC85
          498B57D40C3F5AE965839FA7B07E143FFE361017A5477AC543BCC4331640CCF9
          2EC5EDF8FED7E1472BEA8175C73925322971507AA4573CC44B3CAD0182B9DF7C
          3B3F75C9818BD54B7FEEBFB5BC0E88874B7F7913945EF1102F31FC2C60D951FD
          26E422F207323D4EAE24A5573C1462015F8F48F8047EF2C3F011B6C329000000
          0049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btIntegrarClick
      end
      object btnEstornar: TJvXPButton
        Left = 145
        Top = 7
        Width = 80
        Height = 36
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Pedido - Estornar'
        TabOrder = 8
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D494844520000001C
          0000001C0806000000720DDF940000000467414D410000B18F0BFC6105000000
          097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
          72650041646F62652046697265776F726B734FB31F4E000006A849444154484B
          BD957B50537716C7AFABD5D6696B98AE63DB5D7CF00A6F08E165900031488809
          0F0301E42D0FA92202CAC307D4501E160ADA6A6BD1E52105138C8D8124222F79
          892868694585D4B1FB985D67FFD89DEEFEB1B3D3CE74BF7B6E5618EC6476F61F
          F6CE7CE6DCFB3BBF7BBEBFDFF99D732F03E0FF8AD5C195C4EAE04AC2B8D67C67
          D5B15230818513361BE38D2ED69CD6A09C30C5E7BEDEDCA036F31BB54F85355D
          F322D59505E1D196C77C65EDCCBBD6DE590E232B1BB63DF4C9ECECA94F6643AD
          4D5884716D7EB3513D27ABED5C68ACEE324F55762CFCADBCED098A2F3D46C1E7
          7338F0D9DCF739E71F8E65347D55A9AC9B09B2168385A9AC6D7EA3A3EFB77FED
          ECFBDD5F8E34DE17589B54D5F648F691C6ACAFD57C8BE3ED0B3870610EA94DB3
          883B7D1F31D5D388FE6086EC0C14753348A8BF8FC48607DF2BEBA6551B7776BE
          FEF3584C4641D386C66EF3E3D3DA6738A77DFABCFCCC4CF09293C95B57D5FAA8
          9652F76369DB3CD2CE7E8DDD145C726A1A52D53D48DEBF87F01377105A3A81A0
          E27104168E4270641C221A8BFEE01E62545326EF34C3869704F38A1B391F76CD
          2F2435CEE268CB13B4F43CFBD3B10FEFF8B3CE33EAF98BF5B4ABCCB3DF208282
          EF6683D4CC405A3985B0923108F207E19FDB07FE3E2378E906F86418C0CF3281
          973B00BF83C390564C22F2F8F8B5BC0BA6D54B82FB8B3EE2D4773E3127357C05
          D1C929145D7C848B5F7E6BBEA49DEFADEA5C2081FB96154751CAA4EF4F21B868
          047EFB6FC23BD308E7041D9C145A38C769C1DD7315F6F22BE046ABE1AED4C233
          AD17BCEC3EEC2A1B83A86868EF2651EB2A8B606E6103E7F4E547E6443A8F9DC7
          293D44FEF987A8FA621E724A5B183DCB54D3082B1D27A17EF0B26EC035490FF7
          643D84F90388281D4164D928224A46107A68001E246627E980738C1AAE893A04
          D0E2C28A869F8514F4719604EBDAE7CC8A9A69888E4D424CBB1193C82ED612AC
          0D2A18864FF60DCBAE5C486CC7C17EC49E9AC49EAA3B0FE4276F57441E1B5746
          948D2550FACE47968FFED337F53AB685B7C239560DB7C42F117CE02602B28C22
          8B60CEA17A4E75CB37E668D55D084B26202ABF8DB0B2DB08652DE1FFDE007824
          C4CB30C27DAFDEB22365CDDD3F904D4D6E98D9E8926858B3783EA2D2D1D722CA
          C7778A8B87BFF3506860B7AB1DDC580D7CE97DFF6C534540AE71359371E034E7
          E4E7B3E6C88A3BD85E3406E1D1718450D5B1964DA13715823715042B263B31F6
          9342353922CAE9B5639828CB995823BC74AC2020B3F75F0E11ED70D8DD01AFBD
          3AF8ED33B608F6F7BDC224E7D5714ACE3F308BD9DD1CBA852012155079FBE692
          587AAF05173A8BE8CA09C4544CF4EDC8315ACEE2BF11983FE01098637AE814D9
          4EBB6CB39C2B3FBDA79376B9965166D7700E374D9B4547C6E0FBDE10FCF387C1
          A7EAF24EED8117559A175937E53584E4F7437E7C6C5E9C6FE25B13598E6DD4F5
          750159A65B5C692BB6892FC13D5E0BEF14FDC7BCB4DE354C6C663527AFFEAE59
          787898CAF8267CA88F3C53F4F04AE9812755A267B20E1E493A38446B20C83142
          527AEBCFC2AC9E006B428B38C987D6F3D3F5A38E92666C0D6DA636B9CAB64A8E
          73D495558C34AD8A93593D69161C1CA0DE3158C43C93AFC393F2EE41A9F4A02A
          73A394B0ABB4DFDD05FFCC1E880B079F07A65FF7B326C6C24B1B74F1DADBBD60
          27FE14DB44B4C3846B3F394575597E108C2445C549554D2CF0330DFF69620AEC
          428DECACE8B6541837B61B4ED4CC4ED4D44EF22E6C096F8377D23504E51AFFC8
          4FB9CAFBB9180B3FE366869BE2F20F9B779C8193EC32DCE234BD3EA9FA75AC8F
          098E57D9C49FB8F577F1E1416CCF36607B8EC96203F619E09FA1875FBA1E7CEA
          2B1F4A2D2BE495A0856BCC15F2F540906BFA912BFF2266B998BDF0F65AAF649D
          CE5EFC31B60ACFC255D1F583A3ACC5F2A9B408BA4BEAD68BF27ACEC59D18E996
          970C6B64478734D223431A49D1A06657E180465CD0AF16E5F76B420FF66982F3
          6E6882724D1A41B641CD4FD1A903F6F5DE7092757CBA45F49B571703BA2975F1
          5C79F33FB68634801B45CD1FD57A8C616C9616B474F3F2FDFF8E57FAEFD77315
          136BD97BAEB4CDD625A6E5A963E439384A2F90E0C57AFAE5BCD4AF2FBDFCE25A
          43BC4ABC41D810BF243611EF12BF7A61D9E78D048760E7FDC27647F526D7B8CB
          FDAE7B5A611F71F6B963E467D9CB632FD75845AC25DE24DE26E82BC2B813FE44
          082121A2897822F185659F2308D6CFCE7B67936756B85D78C313074953E36661
          8DA7353196C58B155D4DB0C2EB890DC45B04BB005B620BB18DB027D8056D257E
          4DB07E76DEEB360EB2B7DEF12D61FDAF58135AC4EAE04A62757025B13AB87280
          F93769EA44BE12D9F12F0000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnEstornarClick
      end
      object btnCopiar: TJvXPButton
        Left = 337
        Top = 7
        Width = 112
        Height = 36
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Pedido - Copiar'
        TabOrder = 9
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
          000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
          206348524D00007A26000080840000FA00000080E8000075300000EA6000003A
          98000017709CBA513C000000097048597300000B0C00000B0C013F4022C80000
          02E349444154484BDD93EB4B537118C7FD0F8CDE84627999ECE23C69EA34D396
          351C4EBB78499DA129D84D2812A33741582ADED1AD2825AC8410217B13248916
          A964604A19286E32873A746C424604822FFAF67B7EEE9833B699BEF3075FCEE5
          39E7F9FCBEDFE71CBFBDBB0E5C8AC66EE56AF5EFA262C9941217BEC890FF391C
          B9A3129CFF2441F6C750640D8770E5B073BAA71F93A2684281529380B2B938DC
          7226E1EEAA0646E4788650A1F0AB0279A3E1C81991F086E7064370F643304EBF
          3BB421BACE1A0E43EE48380AC6E5289E1470CDAA42B92319D548F701988870B3
          FB3FBAB19888CA352D3F77B5745F5428FAA6640EA47C779E5CD0B9E882DCD23B
          1453B92311777E9DF20EA019D0D197D601217C16BAFE505CB11CE1BAFD5DCDEB
          AE96EE8B0A255302CF553F2AE32E6897A283AD2E68D8A48271C906A0820DDB2B
          A0D42CF041EBC765DC3E35E0310D31C06030CEBC3FC825024500C544809BF6A3
          DE01C5EC4171F7D94361C8A44603C1C8E80B82EE6D10D27A0391FA26804BF33A
          6003A01F93334824AEDB547F01FB75DDD8A7ED82BFE615FCD31FED48BAFE400E
          B83829E3FF448533611D40C5940E07E28D73886BB522AA711E8AAA79482BAD6E
          A27B428D0DAAC6251C372C23ADED07F23A5771B5E7372A07C021D470B3F8EEA9
          A06E5B84AA7916310D33385C6746648D098AEA69C8ABA621BB3FC545D7429D09
          B18D161C33CC41F3781199CF9C28EE5E4145EF1A07F0865B17154EB62FB9D9DD
          AED29FD891DFB90D80863D98D8CA226AB2209AB9106ACD50BA5C880E4811D526
          08F516C4365B916C9C476ABB9DBB287BF9D337808EDE4400699D95C566461483
          C71897A136CC40D76E43618F0F07DAA70EBEA38496599E71743D73C1F2DE3C07
          492D1B3603900840DA36208DD93CF16081C744C3DE1C1301E42C9AD07BE69D03
          329E3B91F270817F1DF12D56EE42FC9A28F7758069E780ECAE15683BECFC6B4A
          62A0041617FF27981BA1C102258B4CDA64F308B86C78E119408B8ABB95ABD59E
          5B7E7E7F00E6C25DE0DF24B2F70000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCopiarClick
      end
      object btnExportar: TJvXPButton
        Left = 231
        Top = 7
        Width = 100
        Height = 36
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Exportar'
        TabOrder = 10
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D494844520000001A
          0000001A0806000000A94A4CCE0000000467414D410000B18F0BFC6105000000
          097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
          72650041646F62652046697265776F726B734FB31F4E000004BD49444154484B
          ADD65F485B571C07F0CCBFB45A8DD7AAA57D101F0A655BC7EC431F4A5B28BA27
          59BB17A543C67C2CEC4110FA2083518A630ACA66E6C45A9B34E686A6775A35C6
          AC2E9BEDB46631DA6451E3BFA8F967FCFF67FED76CF0DBF7DC6A8831EB14267C
          CEBDB9F79EF3BDBF937354091149161717994F96969626969797ED6005DBBFF8
          03AC6B6B6B7697CB355A575757289148DE61E3BC8DD82024019D152B2B2B7454
          5B5B5BE4F57AA9B8B8D82B954AF37272722242070F2636A824191A818E6A7D7D
          9D161616A8A4A484B2B2B256F3F2F23E7F5B6562838E52D0040FF45F30758499
          A0AAAA2ACACDCDA5FCFCFC8DECECEC02844585863062830E1C08ACE351ED4FA1
          C160A0D2D2522A2F2FA7B2B2B28DFAFAFA7C8C79A832B1C1147020B0A9382A16
          C62A5B5D5D0D54393F3F4F4EA7B3D1E7F3C5860D9A9B9BE340003A8ED9D959B1
          AA9D9D1DD1F6F6366D6C6C3C9E9898081F840E1C08ACE371CDCCCC102A104D4F
          4FB3CF75A8383A6C106E7220B04EFF0339C4840DC2DB7020ECBFD9714C4D4D91
          0FFB49F4E69ADC3735153EC8E3F170D87C02DB80C7817EE4C5C2F06E6E921781
          1E978B1DE5DED9D9F041F855C281E076BB291CDC3B0C216E5430AED79383E7C9
          8345E1C64A748D8F3F725BADE183B04A381080C2996450C12406DEE7C4AA73A1
          121B36ECAF274F92ADB0905C78C6B5BB5BE7233AB469C5C6E1707020001D3036
          460EA7931CA8604810685026A3C1EA6A91BDA68686954A32DFB9434D9191D402
          A6DBB76944A16858EAEC94860D1A1D1DE540000A3662B7D338DE7C0C41EDD7AF
          53634404359F3A45CD0909A22676E4386A3A7B961AD3D248888B237D7A3A19B3
          B3BF9F2C2ACA381464B7DB391080820DDA6CE4C0921D4665CDD7AE91FAC409D2
          9C3E4D9A9494039E22E4E99933A4C1914778C3B97364B87CB9DF74F3E6A7C65B
          B7E20341FDFDFD1C0840C16C160B0D63DE074646E8192A7A8C2015825418FC90
          BDEB3CC21408534AA5F4ECC2057A7EE5CAC78120ABD5CA810014EC756F2F0D60
          D5D906064873F52A3D8C8D25797232C93168B03A4CDFA3BDEBE239026BA5D2CD
          9AF878F993F4F4F703417D7D7D1C0840C1CC2613F5E3FBB1A0BA87E7CF53051E
          FF2E842C3A9A1E20A01601327C8795B8F64362A2BD3635F53336F63EB1E9E9E9
          E140000A66321AE9F5D010F522487EE30655E0AD2B5353DFC01431329CCBB040
          BEC1501508ADCDCC343EB878F1C3E09040507777B7149E001DF0EA95783422F4
          854E473F63391BB0390D6A3519341A7AA1D5125F50407731CCD74949A4ABA820
          CBFC7C65680823365D5D5D29A0073A00415D9D9DA29EC1413263F599B1EC995E
          6C620B5664C3FDFB547EE9123D57A9C8825F43BD9393AADF783EFC9F09BFDF1F
          65369BBF35E13B81BFE12FF063FAFCE2D164DA35B173B339A007D0C7DF6530EC
          1A3B3AFC56049BB180CCDDDD5F85863012954A15C9F3FC07CDCDCDF7DADADA06
          6144A7D38DB5B6B67A6006BC30A7D56A57E0CF035A5A56DADADBE7DA5FBEF4E8
          F4FAA556AD76A6A1A14181F18AD46AF517900F99102541130D59B8F925422B40
          8E7301F438677EC1F9EF38F68430A978DE24DEE3F90E7CFE095A31D68FC07EAA
          E11E7C04312C8889C143710A85229E512A9549F89C867F345271CC80F7F6BC1B
          42BC8EE732D0477C1E6325412224401C1B5BAD564BFE01CF17E196A12F7C6A00
          00000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportarClick
      end
      object cmbData: TcxImageComboBox
        Left = 491
        Top = 55
        EditValue = '0'
        Properties.Images = ImageList2
        Properties.Items = <
          item
            Description = 'Data Emiss'#227'o'
            ImageIndex = 5
            Value = 0
          end
          item
            Description = 'Data Integra'#231#227'o'
            ImageIndex = 6
            Value = 1
          end
          item
            Description = 'Data Follow-Up'
            ImageIndex = 12
            Value = 2
          end
          item
            Description = 'Data Fechamento'
            ImageIndex = 1
            Value = 3
          end
          item
            Description = 'Todos'
            ImageIndex = 11
            Value = 4
          end>
        Properties.OnChange = cmbDataPropertiesChange
        TabOrder = 11
        Width = 141
      end
      object deDataInicial: TJvDateEdit
        Left = 697
        Top = 55
        Width = 121
        Height = 21
        ShowNullDate = False
        TabOrder = 12
      end
      object deDataFinal: TJvDateEdit
        Left = 880
        Top = 55
        Width = 121
        Height = 21
        ShowNullDate = False
        TabOrder = 13
      end
      object cmbfiltro3: TcxImageComboBox
        Left = 793
        Top = 15
        EditValue = '0'
        Properties.Images = ImageList2
        Properties.Items = <
          item
            Description = 'Aguardando'
            ImageIndex = 3
            Value = 1
          end
          item
            Description = 'Executando'
            ImageIndex = 1
            Value = 2
          end
          item
            Description = 'Ag.Aprova'#231#227'o Cliente'
            ImageIndex = 4
            Value = 3
          end
          item
            Description = 'Conclu'#237'do'
            ImageIndex = 0
            Value = 4
          end
          item
            Description = 'Programa'#231#227'o'
            ImageIndex = 15
            Value = 5
          end
          item
            Description = 'Pausa'
            ImageIndex = 17
            Value = 6
          end
          item
            Description = 'Dobra'
            ImageIndex = 18
            Value = 7
          end
          item
            Description = 'Todos'
            ImageIndex = 6
            Value = 0
          end>
        TabOrder = 14
        OnClick = cmbfiltro3Click
        Width = 149
      end
      object CheckBox1: TCheckBox
        Left = 361
        Top = 64
        Width = 113
        Height = 17
        Caption = 'Mostrar Itens'
        TabOrder = 15
        OnClick = CheckBox1Click
      end
    end
    object FileListBox1: TFileListBox
      Left = 104
      Top = 448
      Width = 145
      Height = 97
      ItemHeight = 13
      MultiSelect = True
      TabOrder = 2
      Visible = False
    end
    object Panel5: TPanel
      Left = 0
      Top = 84
      Width = 998
      Height = 29
      Align = alTop
      ParentBackground = False
      ParentColor = True
      TabOrder = 3
      object JvLabel4: TJvLabel
        Left = 1
        Top = 1
        Width = 13
        Height = 27
        Align = alLeft
        Caption = 'GRID'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -8
        Font.Name = 'Verdana'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = True
        Angle = 90
        HotTrackFont.Charset = ANSI_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -8
        HotTrackFont.Name = 'Verdana'
        HotTrackFont.Style = []
        ExplicitHeight = 24
      end
      object JvXPButton6: TJvXPButton
        Left = 42
        Top = 3
        Width = 20
        Hint = 'CRMi|Salvar configura'#231#227'o atual do grid|0'
        CustomHint = dmPrincipal.BalloonHint1
        TabOrder = 0
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
          206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
          980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
          014649444154384FD5D3BD4AC3500086E1DE41EC62965E80603B7414A786166D
          9A16743093E0E4EC24E8A0A0223AB54108E2208837D082166909A1050B36C125
          1EF24312A283823790F13327A06049A8E8E4F066FACEC321703200FE54FC999B
          DFDF8C42188653A33BBA9F0420D494C40393D11DDDA702AAAAA6F623605AFFE0
          06D34A051616AFB1BED1C1D1F1084D49434BD2D16CE93839D5A21E209D699065
          3D1D585E5251A9DC41107A1045056B621F8D4617D5EA0D565695E8601F1C770B
          9E5793019E1FA2546AC3F7DFE1796F204F1E8861C236091CCBC4FD700C96DD43
          B178990E705C1BAEFB0A7676278E1804CFBE85C0A3C0080CB3857C5E4E066A11
          502E7760DB2F5F8063D91160C3B50D0C9401B2D96D140AE7C940BD3E8EFE4137
          BEFA2710042E7CC784491EA1F414303314B84804E2C7443B3CB84A2D97DB8D37
          74FF0DF87DC87C009109E1A4CC0C074A0000000049454E44AE426082}
        Layout = blGlyphTop
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSalvarGridClick
      end
      object JvXPButton7: TJvXPButton
        Left = 66
        Top = 3
        Width = 20
        Hint = 'CRMi|Carregar configura'#231#227'o salva do grid|0'
        CustomHint = dmPrincipal.BalloonHint1
        TabOrder = 1
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000001
          BC49444154384F8D924F6F125114C59FAB622B60EA9F2E544C0CA94697FD1426
          EADE8549E51B688D2616D19A94EE6DC5B6EE9584046146D0A049F503405CF0C7
          BA01752434A550CB024D498EF74C87612C5239995F66DEBD774EDE3B79CA134A
          6B138FDFE2E4DC9BFFC239CE9F5D78A7BA28169F7F6A603957C7EA01B0CF39CE
          FBC20E83638FD2887FDE817F318F0B4F0BB814E9E7A230B9544072BD85E3B293
          33E14CCFC01B4AE1C3D75FB816FD86EB7103D3C92A029AA0F7B829EB1B892A72
          B58E69707A3EA3BABB50A3C114BA0AC4B23812D4E07DA0C31BD271D4826B4F50
          875B187F98C209471ECA35FBDAFC79A3FC05EAAE8648B68E67D94D2C0B2B3907
          5C9BB5BFF3B00DDA5B3531482256FC89734FF272E63CCEFF03D6D9676ECC4FB9
          EEEF19E0770B6A2681F7E5362EBFA8E0CACB0AAE46FB619DFDB54A5B8E99823A
          6CED8052B7E2D6D770627EBC48D6520C6EBF32DFA56211C5526920EC533CBE72
          DF897EF48AC998B81DBAA7990DC330F0DDF83110F629D340E417A6C88895C776
          B38146B33910F629E667DFA8537239EC3C3ABBF2087CEF47EAEC539CB70D78BB
          9C790C23CEDB063E8179B048671E6710EC738EF3CCC0293B8FE150FE3F21E4B4
          833D51EDD80000000049454E44AE426082}
        Layout = blGlyphTop
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCarregarGridClick
      end
      object JvXPButton8: TJvXPButton
        Left = 90
        Top = 3
        Width = 20
        Hint = 'CRMi|Carregar configura'#231#227'o padr'#227'o do grid|0'
        CustomHint = dmPrincipal.BalloonHint1
        TabOrder = 2
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
          206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
          980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
          023C49444154384F6D93E14B1A611CC7FD13FC13F6B61791BD880A842446311A
          380846395F88364BD791EC86A5E1A64E0A9CB06A5039186DAC318C8D2C74494C
          84231848DC21DBD81CB281C2608A182A080A7EF73CA79E5EF5851FC7DDF37C3E
          BFDF03F72800287A3334A457AAD5F3879393CE045D23EF20552275A3BD459E5E
          410B360B4EC717783CBF118F032BCBFFC0305FA944D3DE26CF25C19E6BF50C81
          404E12783DC0C2BC00B57A894EE16E6FEDA623A0B0DD1EC5EE6E5E126C6EFE05
          CB66313B13C5F0B0098383D374128194528468DAE7DC73B962D8DFBF900996ED
          3F61349C6264C444402DB45A23FAFBA7A8E40F299524D0E9FC08876B5704566B
          02A3A32D98E7BFA1D96CC2EBDD405FDF4D2AA147D2888281016D8961DEC904AE
          D5EF049E93C18D4603E57299343B814A758BACE9200A9EFAD630363683890916
          7EFF0FACAFFFC2F8387B05AE542AC8E7F3C866B3482438C2DC162441A9740187
          E39968D56816C5313B702E57C0CB5731385CAFC19DF148A7D348A552B8A7D777
          27E8241C3E85CFB7459E31A93385A7EEB8C53A8E70229C4C26AF17F486C2D56A
          153BC1A824F870F85984398E930B789E6F51EDD0EE142E140A78B17D2409DE87
          3E89709CFC659280E689DB83F3F3AE84762F168BE4FC396C6C7D94046FDE1EE1
          2416433018940B68A8E438121105F57A5D8433990C02CF0FA09D7E8CBBB32B60
          1F3971DF6C168CA63983C16854CA043454120A1DA056AB411004327208F4DB22
          C30816EB03DB82C522BF9597053414E894ED216B5BB2D9AEBFCA0A85E23FF3A9
          43CDCF71BE430000000049454E44AE426082}
        Layout = blGlyphTop
        ParentShowHint = False
        ShowHint = True
        OnClick = btnGridPadraoClick
      end
      object JvXPButton9: TJvXPButton
        Left = 18
        Top = 3
        Width = 20
        Hint = 'CRMi|Configurar Colunas|0'
        CustomHint = dmPrincipal.BalloonHint1
        TabOrder = 3
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
          E449444154384FCD923F0AC23018C5BF511DD4C13F17E80D1CD4833955947A0B
          059D9D455B570F20B8B551BC408D4A05E7CFEFA5DAB12D997CF04802EF1792BC
          5073EA6FBAB33DB7BD805B9E2F63BED34CC060C0524726ABD393E7476DBC28F0
          2F07062C4EC0FEF5CDFDE58507E261819141160C58AA8D776C2BB05475D30DCE
          51C82A8A5829956FC9200B81CD4EF0D2374EB4E6E45E60C9200B9913E01EB632
          6F803A6C6B84090BDB1AC1FE418D15776B162A0C39928ACA1859086CF60F1E71
          CCBAA49185CC3FA84FEC6B044B8DD1FA804955EE831DCD98E76F060C581239E2
          9E9DC9F900D899FECFC51A3EA30000000049454E44AE426082}
        Layout = blGlyphTop
        ParentShowHint = False
        ShowHint = True
        OnClick = btnColunasClick
      end
      object Panel6: TPanel
        Left = 872
        Top = 1
        Width = 125
        Height = 27
        Align = alRight
        Alignment = taRightJustify
        BevelOuter = bvNone
        TabOrder = 4
        object Panel8: TPanel
          Left = 0
          Top = -2
          Width = 125
          Height = 29
          Align = alBottom
          ParentBackground = False
          ParentColor = True
          TabOrder = 0
          VerticalAlignment = taAlignBottom
          object JvLabel5: TJvLabel
            Left = 1
            Top = 1
            Width = 13
            Height = 27
            Align = alLeft
            Alignment = taCenter
            Caption = 'REGS '
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -8
            Font.Name = 'Verdana'
            Font.Style = [fsBold, fsUnderline]
            ParentFont = False
            Transparent = True
            Angle = 90
            HotTrackFont.Charset = ANSI_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -8
            HotTrackFont.Name = 'Verdana'
            HotTrackFont.Style = []
            ExplicitHeight = 24
          end
          object JvXPButton10: TJvXPButton
            Left = 18
            Top = 4
            Width = 20
            Hint = 'CRMi|Primeiro Registro|0'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C000001D049444154384FA552DB2B837118F63720A70B7F813B37146A21B5
              5C885C905C38158B8808A5C9D0C8F1C26436CCB9218799244CAD257208AD0DDB
              E76366CE920B571EEF6F179BAF7CE570F1D4FB7BBEF77DDEDFF3FCBE0000FFC2
              B7E46F2038C8F577606898F6A066C2BDF9F51B434687BD354D697FFBCA091AE4
              7A0F0CFBAFD06D3DA17CF8522090AAB4B54A95F68F64858D8E7EDE5730D056CC
              EFBE40B3F1804235EF1390365B3B8B351CBA0D3788AD3F224A4480B642BFFD8C
              BED53BE4F4725E811485555B34C0A16BF9061D8B6E44551D102D22405B316E7E
              4497C183F476FBA6447E3256A072A07BD94DB95CA279D68548D91EB58A08D056
              684DF7E85FBB45A2C2FA5EA9E3D1B9E446ED240FD9A0030D533C22F2B6A95544
              80B67A87D910797D28D53AD132E742C508873CD519AA4739846559A855448025
              DC63A4271CE399575364F1EE4C52E331EA262F90AF3A45F99013A1E9266A1511
              6009B72D5CA354E3645EBD2186679BA7E36B0E5136E44089FA1C21D275A24504
              58C24D335728A4EB9257DF33D2902E46B6E3BD45B0648D28110196703D0595DB
              63635E053F5270827138BAC082A0B8153AFA795FC1C0120ECFB1202CD3CCBC0A
              041802A317D581B1462AFD9CA0E12FF896FC3910F0091873DF5B55DF65950000
              000049454E44AE426082}
            Layout = blGlyphTop
            ParentShowHint = False
            ShowHint = True
            OnClick = btnPrimeiroClick
          end
          object JvXPButton11: TJvXPButton
            Left = 42
            Top = 4
            Width = 20
            Hint = 'CRMi|Registro Anterior|0'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C0000015149444154384FA58BBF4B02611C871DFA07CA7E20FD018153D110
              06414D8553D4540886601107924208E250441D1186CB51E75169882015450A25
              71D0208144D41082E9A59718D6DCDCA7F702C1F37B43D2F0C0FB7D9ECF6B02F0
              2F0C653B18CA563849E5DDA2FA65D48868C52D9679D79EFA3D1756D8493B11CD
              2C08CA6E20514344FE849D2F3045374434980F170F57E35588371F1032758C06
              9F99A63B2234664385B8375AF9FDBC755E43E8F21D56DF234B744BC4F476E18D
              3BA840B8AE63FDA40A5FAC8C8DB32AFADD3996F55B0D2226D6F229A750C24EAA
              067FBC82A5480981840A8BE38E65FD568308EBCA7DC780E7E1746A338F6052C5
              E27E11DED82BFA666E59D66F3588686071649363FE27788E142C4B25F44CCA4C
              D31D11CDF4DAE5E3112E0797F082EEF10C537443442B665B3A3AE4CCC26CBB62
              27ED4418D1397821750DA7D9933622DAC550FE1D987E00D08AE7FEADCF4F3600
              00000049454E44AE426082}
            Layout = blGlyphTop
            ParentShowHint = False
            ShowHint = True
            OnClick = btnAnteriorClick
          end
          object JvXPButton12: TJvXPButton
            Left = 66
            Top = 4
            Width = 20
            Hint = 'CRMi|Pr'#243'ximo Registro|0'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C0000014249444154384FA5D1BF4B027118C77187FE8434736D6D6DAA8810
              090A227072ABFB038444398CB00B04A34122088920FC45F9A3A8883822048BB0
              8224297009F1BC93BAA41F4B739F7408E4794E501ADECBEBF9DC773913807F65
              88BDC440CAEADF81B41EA2DE290652B681E5B4FEE38DAB5D3DC2C0BFFF82C3DB
              2F848E75CC6F55C2F44E63E08EAA48DD7C2271F5015F52C354B0BC4B37ED3110
              2235C42EDFB129EBD8BE78C342A482614F3149777F3170869F9B1F36206534AC
              6635AC9FD431B356864D28A874DB8A813D58C6C6D92BBC09056252693EA2C2BE
              F2844157E1946E5B3118111F113AAAC313AB36FF460D134B25589DF903B343EE
              A3DB560C86DC45045235F8F7148C8B250CCCE5D274D31E039B70075FA28A31EF
              032CD3B938BDD318585DD7185DBC87D9711EA537A3185866F3E89F9477A877CA
              107BC910BB0FA65FECE8EBBF1B9896190000000049454E44AE426082}
            Layout = blGlyphTop
            ParentShowHint = False
            ShowHint = True
            OnClick = btnProximoClick
          end
          object JvXPButton13: TJvXPButton
            Left = 90
            Top = 4
            Width = 20
            Hint = 'CRMi|'#218'ltimo Registro|0'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 3
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C000001CE49444154384FA590DD2B836118C6FD0DC8D7813F40FE0192221C
              500E485A49220A2521CACAF7CC2C62D1B08C8631433ECAF2F9AC68ED44F29146
              78D9BBCD6BBE4E1C3872B99F03B695B77C1C5CF5BCBFFB7EAFEB79AE3000FFD2
              B7F0370AF968B34AAF2D16491DCCB8CA0DB7AC64588062E00A79DA73428159C8
              221940392BBDD799DC2126453A8169D7EE30B6ED4766978B5060F675E06A32FB
              B0E87C41CFB28452BDD0FFC92995752D7930649390A43C262463503BE986950C
              CC7BCF68367B91AB711939A754A69C13D1B7EA4362C3212119037A2B66F69FA0
              DFF4C3B8EB47E5B8408947D394CAEA4D37502D7A105F7D40AB3206F45618ED0F
              502FFBA059F1414757AE219384BAC3B776AB1B2D73B7882B75D2AA8C016F7864
              EB1EADF3223AAC22B4AB5E548C5EF1D4C78629018DA418858356650C78C383EB
              125A2D22DDC0831CF519E2CA9C0B946A2FD69DA376E21AD179765A9531E00DF7
              AE78D14D8D67A9E8E7128785734A6585DA3354192E1195BD4348C68037DCB920
              22A3FD04B1450ED327A75496AF3A4599FE0291695B84640C78C3E9FC67C5FE64
              30A75496DB768CE2211722526C8402B3AF03176F38A6C06E08665C94CA225337
              10916C4378D23AA1C02C64F12FFA16FE5C08FB00F0ABDEB7D3BDC70C00000000
              49454E44AE426082}
            Layout = blGlyphTop
            ParentShowHint = False
            ShowHint = True
            OnClick = btnUltimoClick
          end
        end
      end
    end
    object pnlItem: TPanel
      Left = 0
      Top = 392
      Width = 998
      Height = 235
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 4
      Visible = False
      object Panel4: TPanel
        Left = 0
        Top = 206
        Width = 998
        Height = 29
        Align = alBottom
        ParentBackground = False
        ParentColor = True
        TabOrder = 0
        object JvLabel3: TJvLabel
          Left = 1
          Top = 1
          Width = 13
          Height = 27
          Align = alLeft
          Caption = 'GRID'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Verdana'
          Font.Style = [fsBold, fsUnderline]
          ParentFont = False
          Transparent = True
          Angle = 90
          HotTrackFont.Charset = ANSI_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -8
          HotTrackFont.Name = 'Verdana'
          HotTrackFont.Style = []
          ExplicitHeight = 24
        end
        object JvXPButton2: TJvXPButton
          Left = 42
          Top = 3
          Width = 20
          Hint = 'CRMi|Salvar configura'#231#227'o atual do grid|0'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 0
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
            206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
            980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
            014649444154384FD5D3BD4AC3500086E1DE41EC62965E80603B7414A786166D
            9A16743093E0E4EC24E8A0A0223AB54108E2208837D082166909A1050B36C125
            1EF24312A283823790F13327A06049A8E8E4F066FACEC321703200FE54FC999B
            DFDF8C42188653A33BBA9F0420D494C40393D11DDDA702AAAAA6F623605AFFE0
            06D34A051616AFB1BED1C1D1F1084D49434BD2D16CE93839D5A21E209D699065
            3D1D585E5251A9DC41107A1045056B621F8D4617D5EA0D565695E8601F1C770B
            9E5793019E1FA2546AC3F7DFE1796F204F1E8861C236091CCBC4FD700C96DD43
            B178990E705C1BAEFB0A7676278E1804CFBE85C0A3C0080CB3857C5E4E066A11
            502E7760DB2F5F8063D91160C3B50D0C9401B2D96D140AE7C940BD3E8EFE4137
            BEFA2710042E7CC784491EA1F414303314B84804E2C7443B3CB84A2D97DB8D37
            74FF0DF87DC87C009109E1A4CC0C074A0000000049454E44AE426082}
          Layout = blGlyphTop
          ParentShowHint = False
          ShowHint = True
          OnClick = JvXPButton2Click
        end
        object JvXPButton3: TJvXPButton
          Left = 66
          Top = 3
          Width = 20
          Hint = 'CRMi|Carregar configura'#231#227'o salva do grid|0'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 1
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000001
            BC49444154384F8D924F6F125114C59FAB622B60EA9F2E544C0CA94697FD1426
            EADE8549E51B688D2616D19A94EE6DC5B6EE9584046146D0A049F503405CF0C7
            BA01752434A550CB024D498EF74C87612C5239995F66DEBD774EDE3B79CA134A
            6B138FDFE2E4DC9BFFC239CE9F5D78A7BA28169F7F6A603957C7EA01B0CF39CE
            FBC20E83638FD2887FDE817F318F0B4F0BB814E9E7A230B9544072BD85E3B293
            33E14CCFC01B4AE1C3D75FB816FD86EB7103D3C92A029AA0F7B829EB1B892A72
            B58E69707A3EA3BABB50A3C114BA0AC4B23812D4E07DA0C31BD271D4826B4F50
            875B187F98C209471ECA35FBDAFC79A3FC05EAAE8648B68E67D94D2C0B2B3907
            5C9BB5BFF3B00DDA5B3531482256FC89734FF272E63CCEFF03D6D9676ECC4FB9
            EEEF19E0770B6A2681F7E5362EBFA8E0CACB0AAE46FB619DFDB54A5B8E99823A
            6CED8052B7E2D6D770627EBC48D6520C6EBF32DFA56211C5526920EC533CBE72
            DF897EF48AC998B81DBAA7990DC330F0DDF83110F629D340E417A6C88895C776
            B38146B33910F629E667DFA8537239EC3C3ABBF2087CEF47EAEC539CB70D78BB
            9C790C23CEDB063E8179B048671E6710EC738EF3CCC0293B8FE150FE3F21E4B4
            833D51EDD80000000049454E44AE426082}
          Layout = blGlyphTop
          ParentShowHint = False
          ShowHint = True
          OnClick = JvXPButton3Click
        end
        object JvXPButton4: TJvXPButton
          Left = 90
          Top = 3
          Width = 20
          Hint = 'CRMi|Carregar configura'#231#227'o padr'#227'o do grid|0'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 2
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
            206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
            980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
            023C49444154384F6D93E14B1A611CC7FD13FC13F6B61791BD880A842446311A
            380846395F88364BD791EC86A5E1A64E0A9CB06A5039186DAC318C8D2C74494C
            84231848DC21DBD81CB281C2608A182A080A7EF73CA79E5EF5851FC7DDF37C3E
            BFDF03F72800287A3334A457AAD5F3879393CE045D23EF20552275A3BD459E5E
            410B360B4EC717783CBF118F032BCBFFC0305FA944D3DE26CF25C19E6BF50C81
            404E12783DC0C2BC00B57A894EE16E6FEDA623A0B0DD1EC5EE6E5E126C6EFE05
            CB66313B13C5F0B0098383D374128194528468DAE7DC73B962D8DFBF900996ED
            3F61349C6264C444402DB45A23FAFBA7A8E40F299524D0E9FC08876B5704566B
            02A3A32D98E7BFA1D96CC2EBDD405FDF4D2AA147D2888281016D8961DEC904AE
            D5EF049E93C18D4603E57299343B814A758BACE9200A9EFAD630363683890916
            7EFF0FACAFFFC2F8387B05AE542AC8E7F3C866B3482438C2DC162441A9740187
            E39968D56816C5313B702E57C0CB5731385CAFC19DF148A7D348A552B8A7D777
            27E8241C3E85CFB7459E31A93385A7EEB8C53A8E70229C4C26AF17F486C2D56A
            153BC1A824F870F85984398E930B789E6F51EDD0EE142E140A78B17D2409DE87
            3E89709CFC659280E689DB83F3F3AE84762F168BE4FC396C6C7D94046FDE1EE1
            2416433018940B68A8E438121105F57A5D8433990C02CF0FA09D7E8CBBB32B60
            1F3971DF6C168CA63983C16854CA043454120A1DA056AB411004327208F4DB22
            C30816EB03DB82C522BF9597053414E894ED216B5BB2D9AEBFCA0A85E23FF3A9
            43CDCF71BE430000000049454E44AE426082}
          Layout = blGlyphTop
          ParentShowHint = False
          ShowHint = True
          OnClick = JvXPButton4Click
        end
        object JvXPButton5: TJvXPButton
          Left = 18
          Top = 3
          Width = 20
          Hint = 'CRMi|Configurar Colunas|0'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 3
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            E449444154384FCD923F0AC23018C5BF511DD4C13F17E80D1CD4833955947A0B
            059D9D455B570F20B8B551BC408D4A05E7CFEFA5DAB12D997CF04802EF1792BC
            5073EA6FBAB33DB7BD805B9E2F63BED34CC060C0524726ABD393E7476DBC28F0
            2F07062C4EC0FEF5CDFDE58507E261819141160C58AA8D776C2BB05475D30DCE
            51C82A8A5829956FC9200B81CD4EF0D2374EB4E6E45E60C9200B9913E01EB632
            6F803A6C6B84090BDB1AC1FE418D15776B162A0C39928ACA1859086CF60F1E71
            CCBAA49185CC3FA84FEC6B044B8DD1FA804955EE831DCD98E76F060C581239E2
            9E9DC9F900D899FECFC51A3EA30000000049454E44AE426082}
          Layout = blGlyphTop
          ParentShowHint = False
          ShowHint = True
          OnClick = JvXPButton5Click
        end
        object Panel7: TPanel
          Left = 432
          Top = 1
          Width = 565
          Height = 27
          Align = alRight
          Alignment = taRightJustify
          BevelOuter = bvNone
          TabOrder = 4
          object Panel9: TPanel
            Left = 440
            Top = 0
            Width = 125
            Height = 27
            Align = alRight
            Alignment = taRightJustify
            BevelOuter = bvNone
            TabOrder = 0
          end
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 998
        Height = 206
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object cxGridDBTableView1: TcxGridDBTableView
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
          DataController.DataSource = dmPedido.dtsItemPedido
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
          OptionsSelection.MultiSelect = True
          OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
          OptionsView.Indicator = True
          object cxGridDBColumn1: TcxGridDBColumn
            DataBinding.FieldName = 'CODCOLIGADA'
          end
          object cxGridDBColumn2: TcxGridDBColumn
            DataBinding.FieldName = 'IDMOV'
            Width = 78
          end
          object cxGrid1DBTableView1NSEQITEM: TcxGridDBColumn
            DataBinding.FieldName = 'NSEQITEM'
          end
          object cxGrid1DBTableView1IDPRD: TcxGridDBColumn
            DataBinding.FieldName = 'IDPRD'
          end
          object cxGrid1DBTableView1CODUND: TcxGridDBColumn
            DataBinding.FieldName = 'CODUND'
          end
          object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAO'
            Width = 199
          end
          object cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn
            DataBinding.FieldName = 'QUANTIDADE'
          end
          object cxGrid1DBTableView1SELECAOPRECO: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'SELECAOPRECO'
          end
          object cxGrid1DBTableView1VALORUNITARIO: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'VALORUNITARIO'
          end
          object cxGrid1DBTableView1VALORTOTAL: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'VALORTOTAL'
          end
          object cxGridDBColumn3: TcxGridDBColumn
            DataBinding.FieldName = 'DATAENTREGA'
          end
          object cxGrid1DBTableView1PERCENTUALDESCONTO: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'PERCENTUALDESCONTO'
          end
          object cxGrid1DBTableView1VALORDESCONTO: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'VALORDESCONTO'
          end
          object cxGrid1DBTableView1DESENHO: TcxGridDBColumn
            DataBinding.FieldName = 'DESENHO'
          end
          object cxGridDBColumn4: TcxGridDBColumn
            DataBinding.FieldName = 'HISTORICO'
          end
          object cxGrid1DBTableView1BASEICMS: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'BASEICMS'
          end
          object cxGrid1DBTableView1ALIQUOTAICMS: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'ALIQUOTAICMS'
          end
          object cxGrid1DBTableView1VALORICMS: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'VALORICMS'
          end
          object cxGrid1DBTableView1BASEIPI: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'BASEIPI'
          end
          object cxGrid1DBTableView1ALIQUOTAIPI: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'ALIQUOTAIPI'
          end
          object cxGridDBColumn5: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'VALORIPI'
          end
          object cxGrid1DBTableView1BASEST: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'BASEST'
          end
          object cxGrid1DBTableView1ALIQUOTAST: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'ALIQUOTAST'
          end
          object cxGridDBColumn6: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'VALORST'
          end
          object cxGrid1DBTableView1CODGRUPO: TcxGridDBColumn
            DataBinding.FieldName = 'CODGRUPO'
          end
          object cxGrid1DBTableView1CODSUBGRUPO: TcxGridDBColumn
            DataBinding.FieldName = 'CODSUBGRUPO'
          end
          object cxGrid1DBTableView1VALORQUILO: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'VALORQUILO'
          end
          object cxGrid1DBTableView1VALORUNITORIGINAL: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'VALORUNITORIGINAL'
          end
          object cxGrid1DBTableView1MEDIDAS: TcxGridDBColumn
            DataBinding.FieldName = 'MEDIDAS'
          end
          object cxGrid1DBTableView1valormanual: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'valormanual'
          end
          object cxGrid1DBTableView1obsOPC: TcxGridDBColumn
            DataBinding.FieldName = 'obsOPC'
          end
          object cxGrid1DBTableView1obsDigitada: TcxGridDBColumn
            DataBinding.FieldName = 'obsDigitada'
          end
          object cxGridDBColumn7: TcxGridDBColumn
            Tag = 1
            DataBinding.FieldName = 'PESOLIQUIDO'
          end
          object cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn
            DataBinding.FieldName = 'CODIGOPRD'
          end
          object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
            DataBinding.FieldName = 'NOMEFANTASIA'
          end
          object cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn
            DataBinding.FieldName = 'CODIGOAUXILIAR'
          end
          object cxGrid1DBTableView1DESCRICAOGRUPO: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAOGRUPO'
          end
          object cxGrid1DBTableView1DESCRICAOSUBGRUPO: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAOSUBGRUPO'
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
  end
  object pImprimeGrid: TPopupMenu
    OnChange = pImprimeGridChange
    Left = 56
    Top = 200
    object MarcarTodos1: TMenuItem
      Caption = 'Marcar Todos'
      ShortCut = 16461
      OnClick = MarcarTodos1Click
    end
    object DesmarcarTodos1: TMenuItem
      Caption = 'Desmarcar Todos'
      ShortCut = 16453
      OnClick = DesmarcarTodos1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object BloquearPedido1: TMenuItem
      Caption = 'Bloquear Pedido'
      Enabled = False
      Visible = False
      OnClick = BloquearPedido1Click
    end
    object Desbloquearpedido1: TMenuItem
      Caption = 'Desbloquear Pedido'
      Enabled = False
      Visible = False
      OnClick = Desbloquearpedido1Click
    end
    object N2: TMenuItem
      Caption = '-'
      Visible = False
    end
    object VerificarMotivoBloqueio1: TMenuItem
      Caption = 'Verificar Motivo Bloqueio'
      Enabled = False
      ShortCut = 16454
      Visible = False
      OnClick = VerificarMotivoBloqueio1Click
    end
    object VerificarMotivoDesbloqueio1: TMenuItem
      Caption = 'Verificar Motivo Desbloqueio'
      Enabled = False
      ShortCut = 16469
      Visible = False
      OnClick = VerificarMotivoDesbloqueio1Click
    end
    object N3: TMenuItem
      Caption = '-'
      Visible = False
    end
    object Engenharia1: TMenuItem
      Caption = 'Engenharia'
      OnClick = Engenharia1Click
    end
    object Planejamento1: TMenuItem
      Caption = 'Planejamento'
      OnClick = Planejamento1Click
    end
    object mnuSolicitacao: TMenuItem
      Caption = 'Solicita'#231#227'o de Compras'
      OnClick = mnuSolicitacaoClick
    end
    object Montagem1: TMenuItem
      Caption = 'Montagem'
      OnClick = Montagem1Click
    end
    object Expedio1: TMenuItem
      Caption = 'Expedi'#231#227'o'
      OnClick = Expedio1Click
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object Rastreamento1: TMenuItem
      Caption = 'Rastreamento (Engenharia)'
      OnClick = Rastreamento1Click
    end
    object mnuRastrear: TMenuItem
      Caption = 'Rastreamento (RM)'
      OnClick = mnuRastrearClick
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object VisualizarTotalSelecioando1: TMenuItem
      Caption = 'Visualizar Total Selecionado'
      ShortCut = 16462
      OnClick = VisualizarTotalSelecioando1Click
    end
    object N7: TMenuItem
      Caption = '-'
    end
    object FollowUp1: TMenuItem
      Caption = 'Follow-Up'
      ShortCut = 16454
      OnClick = FollowUp1Click
    end
    object GerarReposiodeEstoqueFicha1: TMenuItem
      Caption = 'Gerar Reposi'#231#227'o de Estoque (Ficha Tec.) '
      OnClick = GerarReposiodeEstoqueFicha1Click
    end
    object EmpenharEstoque1: TMenuItem
      Caption = 'Empenhar Estoque'
      OnClick = EmpenharEstoque1Click
    end
  end
  object JvSaveDialog1: TJvSaveDialog
    Height = 0
    Width = 0
    Left = 64
    Top = 384
  end
  object pmRelatorios: TPopupMenu
    OnChange = pmRelatoriosChange
    Left = 32
    Top = 352
    object TMenuItem
    end
    object PedidoCompleto1: TMenuItem
      Caption = 'Pedido Completo'
      OnClick = PedidoCompleto1Click
    end
    object PedidoCompletoCAcessrios1: TMenuItem
      Caption = 'Pedido Completo (C/ Acess'#243'rios)'
      OnClick = PedidoCompletoCAcessrios1Click
    end
    object ValidaoTcnica1: TMenuItem
      Caption = 'Valida'#231#227'o T'#233'cnica'
      OnClick = ValidaoTcnica1Click
    end
    object PedidoProduo1: TMenuItem
      Caption = 'Pedido Produ'#231#227'o'
      OnClick = PedidoProduo1Click
    end
    object OrdemdeCorteeDobra1: TMenuItem
      Caption = 'Ordem de Corte e Dobra'
      OnClick = OrdemdeCorteeDobra1Click
    end
    object OrdemdeFabricaoPintura1: TMenuItem
      Caption = 'Ordem de Fabrica'#231#227'o Pintura'
      OnClick = OrdemdeFabricaoPintura1Click
    end
    object OrdemdeFabricaoSolda1: TMenuItem
      Caption = 'Ordem de Fabrica'#231#227'o Solda'
      OnClick = OrdemdeFabricaoSolda1Click
    end
    object OrdemdePecasGalvanizadas1: TMenuItem
      Caption = 'Ordem de Pe'#231'as Galvanizadas'
      OnClick = OrdemdePecasGalvanizadas1Click
    end
    object OrdemdeProgramao1: TMenuItem
      Caption = 'Ordem de Programa'#231#227'o'
      OnClick = OrdemdeProgramao1Click
    end
    object OrdemdeProgramaoLantek1: TMenuItem
      Caption = 'Ordem de Programa'#231#227'o (Lantek)'
      OnClick = OrdemdeProgramaoLantek1Click
    end
    object OrdemdeMontagemFinal1: TMenuItem
      Caption = 'Ordem de Montagem Final'
      OnClick = OrdemdeMontagemFinal1Click
    end
    object OrdemdeMontagemdeGavetas1: TMenuItem
      Caption = 'Ordem de Montagem de Gavetas'
    end
    object OrdemdeFabricaodeInjeodeBorracha1: TMenuItem
      Caption = 'Ordem de Fabrica'#231#227'o de Inje'#231#227'o de Borracha'
    end
    object EtiquetadeQualidade1: TMenuItem
      Caption = 'Etiqueta de Qualidade'
      OnClick = EtiquetadeQualidade1Click
    end
    object EtiquetadeExpedio1: TMenuItem
      Caption = 'Etiqueta de Expedi'#231#227'o'
      OnClick = EtiquetadeExpedio1Click
    end
    object EtiquetadeExpedio21: TMenuItem
      Caption = 'Etiqueta de Expedi'#231#227'o 2'
      OnClick = EtiquetadeExpedio21Click
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object FollowUp2: TMenuItem
      Caption = 'Follow-Up'
      OnClick = FollowUp2Click
    end
    object PaineldePlanejamento2: TMenuItem
      Caption = 'Painel de Planejamento'
      OnClick = PaineldePlanejamento2Click
    end
    object PaineldeEngenharia2: TMenuItem
      Caption = 'Painel de Engenharia'
      OnClick = PaineldeEngenharia2Click
    end
  end
  object ImageList2: TImageList
    Left = 16
    Top = 281
    Bitmap = {
      494C01011600A802A80710001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000006000000001002000000000000060
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000D092E74110B3AD3110B3AD3110B
      3AD3110B3AD3110B3AD30E0B12E53A2E19D33A2E19D33A2E19D33A2E19D34638
      1EE1473A1F910000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003A81AC003980AB003A81AC00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00130D3FD9442EE4FF442EE4FF442E
      E4FF442EE4FF442EE2FF0D0A13F6CCA057FFE5B562FFE5B562FFE5B562FFD6AC
      5CFF46391EF20000001300000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387FAB006BB2D400397FAB00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00150E47D6442EE4FF442EE4FF442E
      E4FF442EE4FF442EE2FF0A0715F8140F1FF2947449F3E5B562FFE5B562FFD6AC
      5CFF4E4022F10000001400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387FAA0069B0D200387EAA00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00150E47D6442EE4FF442EE4FF442E
      E4FF442EE4FF442EE4FF291C89FF412DDDFF141017F4E4B462FFE5B562FFD6AC
      5CFF4E4022F10000001400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387FAA0069B0D2003A7DA700FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0F000CDCDCD00000000000000
      000000000000DEDEDE00F5F5F500FFFFFF00150E47D6442EE4FF3C2BA3F11C15
      22F14330CEF8442EE2FF090613F7140F1DF19C7B4DF6E5B562FFE5B562FFD6AC
      5CFF4E4022F10000001400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EAA006BAECF003E79A000DFDF
      DF00F2F2F200FFFFFF00FFFFFF00FFFFFF0095C5DB000DB3FE0007B2FF0002B0
      FF0001B0FF0048BAED00A3C6D600E0E0E000150E47D6402CD6FF1B1612F3BB94
      51FF1A141BF1442EE2FF0D0A13F6D6AA5BFFE5B562FFE5B562FFE5B562FFD6AC
      5CFF4E4022F10000001400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EA90066AED00002B3FF0051BE
      EC0098C5D90000000000000000000000000008B2FF0007B2FF0005B1FF0087E7
      FF0076DEFF004ECBFF0022BAFF0055BDEB00110D11E8141013F519140EF7856A
      38FF110D0BF8141013F50B0909F4332816D1372C18DDB58F4EFF44361DE0392D
      18DA332916D00000000B00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EA9006DABCA0000B4FF0027BA
      FF0015B7FF0001B0FF0001B0FF0001B0FF0000AFFF0016B6FF0000ADFF0080E5
      FF006DDBFF0057CEFF008BD8FF0001B0FF0044361DD8D5A95CFFD9AB5CFFE5B5
      62FFD7AA5CFFD3A75CFF271F12D1000000092B2212C4D9AC5DFF312715D70000
      0009000000050000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EA9006DAACA0000B2FF0085D5
      FF004FC7FF0060D2FF0060D4FF005CD5FF0072DFFF0095DDFF0000ABFF007EE4
      FF006BDAFF0052CCFF0098DDFF0000AFFF0048381FD6E5B562FFE5B562FFE5B5
      62FFCFA359F848391FCD1D170CCD000000000D0A0624332916BD17120A3C0000
      0001000000000000000100000002000000010000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EA9006CAACA0000B1FF0092DA
      FF0048C5FF0058CFFF0068D7FF0075E0FF0072DFFF009FE0FF0000AAFF007DE4
      FF006BDAFF0051CCFF00A9E3FF0000AFFF0048381FD6E5B562FFE5B562FFE1B1
      60FF392C18D300000016000000390000000000000000080619A10D092CD10906
      1ECD0000003908061BB90F0A31DA100A31CF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EA9006CAACA0000B1FF00A4E0
      FF0046C5FF0056CFFF0066D6FF0072DFFF006EDDFF00ADE6FF0000AAFF007BE3
      FF0068D9FF004ECBFF00B9E7FF0000AEFF0048381FD6E5B562FFE5B562FFE5B5
      62FF9A7A42E72D2314B11D170CB500000000000000050C0828CA432DE0FF140D
      41D0000000170B0826BF422BD1FF1B1152F10000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EA9006CAACA0000B1FF00B5E6
      FF0043C4FF0056CEFF0065D6FF0071DFFF006DDDFF00BCEAFF0000A9FF00A5ED
      FF0062D8FF0048C9FF00C8EDFF0000AEFF0040321CDAE5B562FFE5B562FFE5B5
      62FFE5B562FFC79D55FF292112CE030208230D092BBF0E092DDA432DE0FF3F2B
      D6F9160E49D13725B8EB432CD5FF1B1152F10000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EA9006CAACA0000B0FF00C5EC
      FF003EC2FF0051CDFF0061D5FF006EDEFF0069DCFF00CBEFFF0000A9FF00D7F3
      FF00E0F6FF00DFF5FF00E9F7FF0000AEFF00352A178B503F22DA503F22DA503F
      22DA503F22DA503F22DA211A0EB80B0722B0422CDCFF3523AFFF442EE4FF442E
      E4FF442EE3FF442EE4FF432CD5FF1B1152F10000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000387EA9006CABCA0000B1FF00F4FB
      FF00A3E2FF0091E0FF007BDCFF0086E4FF0083E2FF00EBF9FF0000ACFF0006B2
      FF0030BEFF003BC2FF00C4ECFF0000AFFF000000000000000020000000200000
      002000000020000000200000000F04030B30120C3BC3110B38DE432DE1FF442E
      E4FF442EE4FF442EE4FF432CD5FF1B1152F10000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000397FAA006EADCD0000B5FF0044C6
      FF007FD7FF00B7EAFF00E2F9FF00E5FCFF00E7FBFF00ABE5FF0000AEFF00FFFF
      FF00CFF0FF00A8E4FF0043C5FF0006B1FF000000000000000000000000000000
      000000000000000000000000000000000000000000110C0828CA432DE0FF442E
      E4FF442EE4FF442EE4FF432CD5FF190F49F30000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000077A7C5003C7DA70077B5D60099E1
      FF0032BFFF0000AEFF0000ADFF0000ADFF0000ADFF0007B1FF007AD5FF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000008061CA8120C3BD3120C
      3BD3120C3BD3120C3BD3170E45E1170E47940000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000140C01295634068E804D0AD094590BEF94590BEF7F4C0ACF5633068D140C
      0127000000000000000000000000000000000000000000000000000002030D0F
      7BCC0404243C000000000000000010139AFF000000000000000003041F330B0E
      6FB7000002030000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CECECE005D5D5D006565
      6500B6B6B6005D5D5D0065656500DFDFDF000000000000000000DFDFDF006565
      65005D5D5D00CECECE0000000000000000000000000000000000020100065935
      06929D5F0DFCA3630FFFA66511FFA86612FFA86612FFA66511FFA3630FFF9D5F
      0DFC5634068E0201000500000000000000000000000000000000000000000405
      2C450E1296EA0405263C000000000F14A3FF00000000030421330E1294E70406
      304B0000000000000000000000000000000000000000FBFCFC004791B9004499
      C6004499C6004499C6004499C6004499C6004499C6004499C6004499C6004499
      C6004499C6004791BA00FBFCFC0000000000000000004A4A4A00717171007B7B
      7B00363636007E7E7E0068686800656565000000000000000000656565006868
      6800717171004A4A4A0000000000000000000000000003020007724408BBA262
      0FFFA86612FFAD6914FFB06C16FFB26D17FFB26D17FFB06C16FFAD6914FFA866
      12FFA2620FFF704308B702010006000000000000000000000000000000000000
      000003052D420B1296DE00010609050845660101080C0B1398E10406354E0000
      00000000000000000000000000000000000000000000000000004F9DC800AFB1
      B200838282009E9D9C00B0B2B30053A7D30053A7D30053A7D30053A7D30053A7
      D30053A7D3004F9EC80000000000000000004555630042546300405261003E51
      60003D505F003B4F5F003A4D5D00384C5C00374B5B00354A5B0045474B005F4B
      3D005F4A3D005E483B005D483B0000000000000000005A360694A2620FFFAA67
      13FFB2701CFFC28840FFC18134FFBC741DFFBC741DFFC08032FFC28840FFB371
      1EFFA96712FFA2620FFF5734068F000000000000000000000000000000000000
      0000000000000001040600000000000000000000000001020F15000000000000
      000000000000000000000000000000000000000000000000000059A3CB00B4B3
      B2005E5D5C008D8C8B00B5B5B4005EACD6005EACD6005EACD6005EACD6005EAC
      D6005EACD60059A3CB000000000000000000447CB10090B9D8008BB6D50088B3
      D30083AFD2007FACD0007BABCF0077A8CD0074A5CC0071A3CC0069707900E1C1
      A600E1C1A600E1C1A6009753230000000000170E012D9E5F0DFDA86612FFB06C
      16FFCE9E63FFFFFFFFFFF2E3D0FFC67B23FFC67B23FFF0DDC6FFFFFFFFFFD1A5
      6EFFB06C16FFA86612FF9D5F0DFC160D01290000000032323296555555FF5555
      55FF555555FF555555FF323232960000000032323296555555FF555555FF5555
      55FF555555FF323232960000000000000000000000000000000064A8CD009FC5
      D900A6C9DC00A6C9DC009FC5D90069B1D80069B1D80069B1D80069B1D80069B1
      D80069B1D80064A8CD0000000000000000004C82B70096BDDB0075AACF006FA6
      CC006BA2CA00659EC800609AC6005A97C4005594C30076A7CD0069707900E1C1
      A600D6B29100E1C1A6009A582700000000005A360694A4630FFFAD6914FFB670
      19FFD2A267FFFFFFFFFFF5E5D3FFD18229FFD08229FFF3DFC9FFFFFFFFFFD5A8
      72FFB67019FFAD6914FFA4630FFF5734068F39393996616161FFD7D7D7FFE4E4
      E4FFE4E4E4FFEBEBEBFF616161FF00000000616161FFEBEBEBFFE4E4E4FFE4E4
      E4FFD7D7D7FF616161FF393939960000000000000000000000006EADD00075B7
      DB0075B7DB0075B7DB0075B7DB0075B7DB0075B7DB0075B7DB0075B7DB0075B7
      DB0075B7DB006FADD00000000000000000005287BC009BC2DD007EAFD20078AC
      D00073A8CE006DA4CB0068A0C900629CC7005D99C5007BABCF0071787F00E1C1
      A600DDBA9A00FFF3EB009F5E2C0000000000844F0AD7A76511FFB06C16FFBA73
      1CFFD6A469FFFFFFFFFFF7E6D4FFDA892EFFDA892EFFF5E1CAFFFFFFFFFFD8AB
      74FFBA731CFFB06C16FFA66511FF814D0AD26F6F6FFFD1D1D1FF6F6F6FFF6F6F
      6FFF6F6F6FFF6F6F6FFF4141419600000000414141966F6F6FFF6F6F6FFF6F6F
      6FFF6F6F6FFFD1D1D1FF6F6F6FFF00000000000000000000000079B2D20080BC
      DD0080BCDD0080BCDD0080BCDD0080BCDD0080BCDD0080BCDD0080BCDD0080BC
      DD0080BCDD0079B3D2000000000000000000598BC100C1B19400BAAB8E00B7A9
      8E00B5A88D00B2A58C00AFA28B00ACA18A00A99E8800AB9F8A0071787F00E1C1
      A600FFEEE100FFF3EC00A4643000000000009A5C0CF8A86612FFB26D17FFBC74
      1DFFD8A66AFFFFFFFFFFF8E7D5FFE28F33FFE28F33FFF6E2CBFFFFFFFFFFDAAC
      75FFBC741DFFB26D17FFA86612FF965A0BF27E7E7EFFDDDDDDFF7E7E7EFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00007E7E7EFFDDDDDDFF7E7E7EFF00000000000000000000000080B5D40087BF
      DF0087BFDF0087BFDF0087BFDF0087BFDF0087BFDF0087BFDF0087BFDF0087BF
      DF0087BFDF0081B6D40000000000000000005F8FC500E5EBEC00E0E8EB00DFE7
      EB00DEE6E900DDE6E900DBE5E800DAE4E800D9E3E800D9E4E8007D818300E1C1
      A600E1C1A600DCB99D00AF754200000000009E6112F8A86612FFB26D17FFBC74
      1DFFD8A66AFFFFFFFFFFF8E7D5FFE39033FFE39033FFF6E2CBFFFFFFFFFFDAAC
      75FFBC741DFFB26D17FFA86612FF9A5E11F38C8C8CFFEFEFEFFF8C8C8CFF8C8C
      8CFF8C8C8CFF8C8C8CFF5252529600000000525252968C8C8CFF8C8C8CFF8C8C
      8CFF8C8C8CFFEFEFEFFF8C8C8CFF00000000000000000000000084B7D5008BC1
      E0008BC1E0008BC1E0007DB5D6006FAACE006FAACE007BB4D5008BC1E0008BC1
      E0008BC1E00084B8D50000000000000000006593C900ACCEE30093BFDB008FBC
      DA008AB8D80086B5D50081B1D3007BADD10075AACF008DB7D6007D818300B77C
      4300B4784000B2763F00DEC5B000000000008D5916D9A76511FFB06C16FFBA73
      1CFFD6A569FFFFFFFFFFF7E6D4FFDA8A2EFFDA8A2EFFF5E1CAFFFFFFFFFFD8AB
      74FFBA731CFFB06C16FFA76511FF8B5816D459595996989898FFF4F4F4FFF1F1
      F1FFF1F1F1FFF4F4F4FF989898FF00000000989898FFF4F4F4FFF1F1F1FFF1F1
      F1FFF4F4F4FF989898FF5959599600000000000000000000000087B9D5008FC3
      E1008FC3E1008FC3E1005F9BC3003581B8003582B9005D9CC6008FC3E1008FC3
      E1008FC3E10087B9D60000000000000000006A97CD00AFD0E500ACCFE400ABCC
      E300A7CAE100A4C8DF00A0C5DE009BC2DD0098BFDB0094BCDA003572A8000000
      00000000000000000000000000000000000064411298A56512FFAD6A14FFB670
      19FFD3A267FFFFFFFFFFF5E5D3FFD18329FFD18329FFF3DFC9FFFFFFFFFFD5A9
      72FFB67019FFAD6A14FFA66613FF613F1293000000005F5F5F96A1A1A1FFA1A1
      A1FFA1A1A1FFA1A1A1FF5F5F5F96000000005F5F5F96A1A1A1FFA1A1A1FFA1A1
      A1FFA1A1A1FF5F5F5F96000000000000000000000000000000008BBBD60092C5
      E20092C5E20092C5E20069A3C9004890C3004890C40069A6CE0092C5E20092C5
      E20092C5E2008BBBD70000000000000000006A97CD006A97CD006795CB006392
      C8005E8FC500598BC1005388BD004E84B9004980B500437BB000729CC3000000
      0000000000000000000000000000000000001B100232B2782CFEA86612FFB06C
      16FFCC9B5FFFFFFFFFFFF1E0CCFFC77C23FFC77C23FFEFDAC2FFFFFFFFFFD0A2
      6AFFB06C16FFA86612FFB2772CFD1910022D0000000000000000000000000000
      00000000000001010A120000000000000000000000000101090F000000000000
      00000000000000000000000000000000000000000000000000008EBCD70096C7
      E30096C7E30096C7E30070A8CC005297C7005398C80070AAD00096C7E30096C7
      E30096C7E3008EBDD70000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000006B47189DAF7122FFAA67
      13FFB16C17FFB97724FFBC7621FFBC751DFFBC751DFFBB7620FFB97724FFB16C
      17FFAA6713FFAF7223FF67451798000000000000000000000000000000000000
      000005062F4E0E1186DE010105090A0B5C990101070C0E118AE405052B480000
      000000000000000000000000000000000000000000000000000099BDD200A1C7
      DD00A1C7DE00A1C7DE007EA9C5006D9FC2006D9FC3007DAAC800A1C7DE00A1C7
      DE00A1C7DD009BBED30000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000403000A8C6127C4B276
      28FFA86612FFAD6A14FFB06C16FFB26D17FFB26D17FFB06C16FFAD6A14FFA866
      12FFB37729FF885E26C004020008000000000000000000000000000000000506
      324E0E1294E703041F30000000000F14A3FF00000000030423360E1296EA0406
      2E48000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000403000A6E4B
      1C9EC08942FEAF7121FFA76511FFA86612FFA86612FFA76511FFAF7222FFC08A
      43FE6B491B9A0403000900000000000000000000000000000000000002030A10
      82C00204203000000000000000000D15ACFF0000000000000000030424360A10
      7FBD000002030000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001D1203346D4B1F9AA7783BDCBD8740FBBD8740FBA6773ADB6D4B1E991D12
      0332000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000050948660000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000658CB20033669900658C
      B200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E1E1E1FFAFAFAFFF929292FF9A9A9AFFC1C1C1FFF5F5F5FF0000
      0000000000000000000000000000000000000000000000000000FCFCFC00F7F7
      F700DCDCDC00C9C9C800C8C7C600C8C7C600CAC9C800CECDCC00D5D4D300ECEC
      EB00F8F8F800FCFCFC0000000000000000000000000000000000000000000000
      000000000000000000008C8B8E004D4C50004D4D5100C7C7C800000000000000
      000000000000E7E6E700605E6300B8B8B90000000000386B9E00CCE5FF003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C8C8
      C8FF737373FFC7C5C3FFF2EFEBFFEBEEF3FFEFEEEDFFCBC8C5FF686868FF7F7F
      7FFFF9F9F9FF0000000000000000000000000000000000000000FCFCFC00B1B0
      AF004E4E4D0037363500383737003A3938003B3A3A003C3B3A00424140007B7A
      7800DFDFDE000000000000000000000000000000000000000000F5F4F500BABA
      BB0000000000FEFEFE0052505500D1D0D10089888B009C9C9E00000000000000
      0000E7E6E70052505500CAC9CB0038383D00000000004174A700C3DFFB003366
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000888888FFDEDC
      DAFFB4CAF6FF0E56E8FF196EF1FF2583F8FF2B8AFEFF248BFFFFBCE1FFFFE7E3
      E1FF515151FFEDEDEDFF00000000000000000000000000000000F0F0EF006261
      5E0035343300323231003232310031313000313130003231310032313100403F
      3E00A8A7A50000000000000000000000000000000000F4F4F400545458004040
      45006B6B6F0046454900302F3300F5F5F600BEBEBF0022212600B5B4B600E7E6
      E70052505500D5D5D600706F7200A1A1A300000000004C7FB100B8D7F6003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008F8F8FFFFAF9F6FF0655
      ECFF0860E7FF126DECFF1C7AF2FF2688F8FF3095FDFF2FA1FFFF2AABFFFF1EA3
      FFFFFBFAFAFF515151FFFAFAFAFF000000000000000000000000DAD9D9005250
      4E0046454400444342004A49470067646B005957580044434200444443004C4B
      490086868300FDFDFD000000000000000000000000008C8C8E0077777A00FCFB
      FC0089888B00A2A2A400F4F4F4000000000000000000E7E7E800E4E2E4005250
      5500D5D5D60070707200A1A1A30000000000000000005689BC00ABCEEF003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E6FFD7D6D3FF045FF8FF0469
      F0FF0760E7FF106BEBFF1A78F1FF2485F6FF2D91FCFF319DFFFF2DA5FFFF29AC
      FFFF209BFFFFE6E3E0FF7E7E7EFF000000000000000000000000BFBEBC00514F
      4D0052504E0052504E006F6C6900897BBC00817991005C5A5600504F4D005654
      5200706F6C00F2F2F100000000000000000000000000F6F6F6004E4E5200D5D5
      D6000000000000000000000000000000000000000000E7E6E70052505500D5D5
      D60070707200A2A2A4000000000000000000000000005F92C500A0C4EA003366
      990000000000000000000000000000000000000000009A9A9A00727272005454
      5400373B3700485A48006F716F009A9B9A007E7E7EFFB2D2FFFF0174FBFF046B
      F2FF0662E9FF0D67E9FF1673EFFF1F7FF4FF288BF9FF3095FDFF319DFFFF2EA2
      FFFF2EA4FFFFBDDCFFFF686868FFF6F6F6FF0000000000000000A3A19E005956
      53005B585500605D5900706A73006652D100695DA20067645E005C5A56005F5C
      590065625F00DEDEDC00000000000000000000000000FBFBFB0035323900BCBB
      BD000000000000000000F6F6F600DADADB00E1E1E20052505500D5D5D6007070
      7200A2A2A400E0E0E1000000000000000000000000006F8AA50098B0C9003366
      990000000000000000000000000000000000000000003F3F3F004A4A4A006262
      62007F7F7F00747774005C5D5C003D3D3D00BDBDBDFF5AA6FFFF0077FDFF036F
      F5FF0566EDFF0961E7FF126DECFF1A78F1FF2282F5FF298BF9FF2E93FCFF3297
      FEFF3299FFFF267EFEFFCAC8C5FFC2C2C2FF00000000F8F8F8008C8A8600625F
      5B0065615D00575552007D6E6D006B52C6007B619900605B5300605D5A006965
      610066625E00C6C5C30000000000000000009D9D9F007272750038383E00FDFD
      FD0000000000EAEAEA005A595D009190930062626500D5D5D60070707200A2A2
      A400E4E4E400242328008A898C00B4B3B5000000000046484700616663003948
      4900C0C3C000D1D2D100DADBDA00C7CDC7008C958C003F413F006B6C6B007174
      71007E817E008B8E8B009395930043454300E6E3E0FF53A8FFFF49A1FFFF0273
      F9FF046AF1FF0662E9FF0C65E9FF136FEDFF1A78F1FF2080F4FF2586F7FF288A
      F9FF298BF9FF237CF7FFEAE7E8FF979797FF00000000F8F8F70099959200716D
      68006F6B66004B494700A4937C00A797B000B1958D00685C4F005C5956007773
      6E0076726D00CBC9C70000000000000000002A292C00BFBFC000E8E8E9000000
      0000EBEBEB004441460038383D00D3D3D400000000009D9D9F00929194000000
      000000000000D2D1D200969698004D4C5000000000004B544B00797C79005053
      5000494C490041444100414441004D504D0061646100797C79006A6D6A007174
      71007E817E008B8E8B009396930054575400ECE9E7FF66B7FFFF45A2FFFF489D
      FEFF2684F7FF0568EFFF0661E8FF0C65E9FF126EECFF1775EFFF1B7AF2FF1E7D
      F3FF1E7EF3FF1C77F3FFE8E7F2FF909090FF0000000000000000E8E7E600C1BE
      BB009A97930067656200C2BFBB00DBDCDA00D7D5D200918D88007B797600B7B4
      B000D1CFCD00F8F8F70000000000000000002A292C00C4C3C500E7E6E7000000
      00005F5E620039383F00CCCCCD008E8E9000C4C4C500BEBEBF00B2B2B3000000
      000000000000D4D4D50099989B004D4C5000000000006A6C6A00949494006A6D
      6A006E716E00797C79007E817E00878A87008F928F00939693005B5E5B007174
      71007E817E008B8E8B0093959300666A6600E6E2DFFF7BC1FFFF41A4FFFF439F
      FFFF469BFCFF4997F8FF3283F1FF0B65E9FF0A62E8FF0E68EAFF126DECFF1470
      EDFF1470EEFF347AEEFFEFECEBFFADADADFF0000000000000000000000000000
      0000F4F4F300CCCAC800F4F3F300FEFDFC00FBFAF900D9D8D600E0DFDD000000
      00000000000000000000000000000000000099989B0067656A0038383D00FDFD
      FD0070707200CCCCCD0000000000FDFDFD0047474C006E6D7000C6C6C7000000
      0000CECECF002423280087878900B0B0B2000000000078787800949494006A6D
      6A006E716E00797C79007E817E00878A87008F928F0093969300505350007174
      71007E817E008B8E8B009395930071717100BBBABAFF76BDFFFF3CA7FFFF3FA2
      FFFF419DFFFF4499FCFF4797F8FF4B93F5FF4E92F1FF5191EFFF5492EEFF5794
      EFFF5A96EFFF76A0F1FFC5C4C3FFE6E6E6FF0000000000000000000000000000
      0000E9ECEE00CCD8E100D6EBF700CCE7F700CDE6F700CCDEEB00D9E0E6000000
      00000000000000000000000000000000000000000000FAFAFA0031313400BBBA
      BC00FAFAFA0000000000FEFEFE008080820022212600ABABAD00000000000000
      000074737600767478000000000000000000000000007A7A7A00949494006A6D
      6A006E716E00797C79007E817E00878A87008F928F0093969300414441007174
      71007E817E008B8E8B009395930059635900808080FFC7E3FCFF95D1FFFF3AA5
      FFFF3DA1FFFF3F9DFFFF429AFDFF4597FAFF4895F7FF4B94F5FF4E94F3FF5094
      F2FF7CAFF5FFC7DAFBFF737373FF000000000000000000000000000000000000
      0000B2D4EB0066BAE8006DC5EF0067C1EE0060B9EC0061B3E90077B7E500ECF4
      FA000000000000000000000000000000000000000000F7F7F70043404600C4C4
      C500000000000000000079797C0023222700ADACAE0000000000000000000000
      000088888A0080808200000000000000000000000000647D6400939693006A6D
      6A006E716E00797C79007E817E00878A87008F928F0093959300363636005E60
      5E005062500061656100797C79003B513B00E3E3E3FFCFCECDFF389EFFFF93D0
      FFFF39A5FFFF3BA1FFFF3D9EFFFF3F9BFFFF4299FDFF4598FBFF4898FAFF7CB4
      FAFF4D8EF8FFDEDBD9FFC6C6C6FF000000000000000000000000000000000000
      0000ADD4F0005FB5EB007DCAF00076C6EE006CBEEC0061B2EA0073BBEA00E9F2
      FA0000000000000000000000000000000000000000008D8D8F0067656A000000
      0000A1A1A300A8A8AA00F5F5F600FAFAFA0000000000E6E6E60091909300C7C7
      C800FBFBFB002A292C00D4D4D50000000000000000005D715D00939693006A6D
      6A006E716E00797C79007E817E00878A87008F928F0093959300393939009192
      910000000000BBBCBB009FA09F007D897D0000000000939393FFF6F5F4FF2F9A
      FFFFA5D8FFFF6EBEFFFF3EA5FFFF3BA0FFFF409FFFFF65B0FFFFA3CFFFFF3E8E
      FFFFF8F6F5FF7D7C7CFF00000000000000000000000000000000000000000000
      0000CBE2F40077BFEC006ABEE90064C0EB0046AAE400389BE10074BCEA00F5F9
      FC000000000000000000000000000000000000000000F2F2F200514F53004D4D
      51006B6B6E004040450035323900F7F7F700C0C0C100232227005C5C5F004D4C
      50004C4B4F008B8A8D000000000000000000000000005A645A006A6C6A006466
      64006A6C6A00797B79007E807E007E817E00797C79006B6C6B005D615D000000
      0000000000000000000000000000000000000000000000000000939393FFCECE
      CDFFC7E4FCFF5EB2FFFF98CFFFFFA1D3FFFF98CDFFFF69B1FFFFC4E0FFFFD6D5
      D2FF939393FF0000000000000000000000000000000000000000000000000000
      0000F2F7FC0081C0EA003FA2E1004AAEE60039A0E10048A5E100BBDCF3000000
      0000000000000000000000000000000000000000000000000000F2F2F200B5B4
      B60000000000FEFEFE00514F5300DDDDDE00939295009393950000000000F6F6
      F600B3B3B40000000000000000000000000000000000C1C5C100A4A4A4008890
      8800737F730066666600606660006A7D6A007D8D7D0095989500AEAFAE000000
      000000000000000000000000000000000000000000000000000000000000E3E2
      E2FF818181FFBBBABAFFE6E2E0FFEEEAE9FFE7E3E0FFBDBCBAFF7D7E7EFFE9E9
      E9FF000000000000000000000000000000000000000000000000000000000000
      000000000000E7F2FA0087C0E90070B8E80079BDE800B5D8F000FCFDFE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000089888B004A484C004A484C00C5C5C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000732DE000732DE000000000000000000000000000000
      000000000000000000001094CE001094CE001094CE001094CE001094CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000FF000000FF000000FF000000FF000000FF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FAF2EF00EED5BE00F1D6B300F5DFBF00F5DFBF00F1D6B300F5DFBF00FAF2
      EF0000000000000000000000000000000000000000000732DE000732DE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000732DE000732DE00000000000000000000000000000000000000
      000042ADBD0042ADBD0042CEEF005ADEFF005ADEFF005ADEFF0042CEEF001094
      CE001094CE000000000000000000000000000000000000000000000000000000
      0000000000000000FF000000FF000000FF000000FF0000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EDCC
      AC00E3A76700F0C99100F9E5BD00FDF2D900FDF2D900F9E5BD00F0CA9300E3A7
      6700EDCCAC00000000000000000000000000000000000732DE000732DE000732
      DE00000000000000000000000000000000000000000000000000000000000000
      00000732DE000732DE00000000000000000000000000000000000000000042AD
      BD0042CEEF009CE7FF009CE7FF009CE7FF00000000005ADEFF005ADEFF005ADE
      FF0042CEEF001094CE0000000000000000000000000000000000000000000000
      0000000000000000FF000000FF000000FF000000FF0000000000000000000000
      0000000000000000000000000000000000000000000000000000EBC49F00E2A3
      5A00F1C57D00F7D68E00FBE1A300FDEDC300FDEDC300FBE3AB00F7D68E00F1C5
      7D00E2A35A00EBC49F000000000000000000000000000732DE000732DD000732
      DE000732DE000000000000000000000000000000000000000000000000000732
      DE000732DE00000000000000000000000000000000000000000042ADBD0042CE
      EF009CE7FF009CE7FF009CE7FF009CE7FF00000000009CE7FF009CE7FF005ADE
      FF005ADEFF0042CEEF001094CE00000000000000000000000000000000000000
      0000000000000000FF000000FF000000FF000000FF000000FF00000000000000
      00000000000000000000000000000000000000000000F5E2D000E2A95F00EAB9
      6C00EDB95E00F1C36A00F5D9A400F8D99400FADE9F00F7D68E00F2C77400EDB9
      5E00EAB96C00E2A95F00F5E2D0000000000000000000000000000534ED000732
      DF000732DE000732DE00000000000000000000000000000000000732DE000732
      DE0000000000000000000000000000000000000000000000000042ADBD00ADF7
      FF009CE7FF009CE7FF009CE7FF009CE7FF00000000009CE7FF009CE7FF009CE7
      FF005ADEFF005ADEFF001094CE00000000000000000000000000000000000000
      0000000000000000FF00000000000000FF000000FF000000FF000000FF000000
      00000000000000000000000000000000000000000000E9BC8C00E2A95F00E3A7
      5200E6AD5300F4E0C50000000000F5DDB400F1C36A00F1C36A00EEBB6400E9B4
      6000E3A75200E2A95F00E9BC8C00000000000000000000000000000000000000
      00000732DE000732DE000732DD00000000000732DD000732DE000732DE000000
      000000000000000000000000000000000000000000000000000042ADBD00ADF7
      FF00ADF7FF009CE7FF009CE7FF000000000000000000000000009CE7FF009CE7
      FF009CE7FF005ADEFF001094CE00000000000000000000800000008000000000
      0000000000000000000000000000000000000000FF000000FF000000FF000000
      FF0000000000000000000000000000000000FAEFE500DFA66800D6914400DD9D
      4900F4E0C500000000000000000000000000F3D7AD00E9B15700E9B46000E5AC
      5900DFA25200DE944A00DFA66800FAEFE5000000000000000000000000000000
      0000000000000732DD000633E6000633E6000633E9000732DC00000000000000
      000000000000000000000000000000000000000000000000000042ADBD00ADF7
      FF00ADF7FF00ADF7FF009CE7FF008484840000000000848484009CE7FF009CE7
      FF009CE7FF005ADEFF001094CE00000000000000000000800000008000000080
      000000000000000000000000000000000000000000000000FF000000FF000000
      FF000000FF00000000000000000000000000F4E0C500D4904900D6914400F5E2
      D0000000000000000000F7E7D0000000000000000000F1D6B300E2A95F00E3AC
      6300E2A35A00D6914400D6934C00F4E0C5000000000000000000000000000000
      000000000000000000000633E3000732E3000534EF0000000000000000000000
      000000000000000000000000000000000000000000000000000042ADBD0042CE
      EF00ADF7FF00ADF7FF00ADF7FF00ADF7FF009CE7FF009CE7FF009CE7FF009CE7
      FF009CE7FF0042CEEF001094CE00000000000000000000800000008000000080
      00000080000000000000000000000000000000000000000000000000FF000000
      FF000000FF000000FF000000000000000000EED5BE00D18B4500D99B5B00FAEF
      E50000000000EAC49600DFA25200F1D6B3000000000000000000EED5BE00DC9D
      5400DB9F5C00D4935400D18B4500EED5BE000000000000000000000000000000
      0000000000000732DD000534ED000533E9000434EF000434F500000000000000
      00000000000000000000000000000000000000000000000000000000000042AD
      BD0042ADBD0042ADBD0042ADBD0042ADBD0042ADBD0042ADBD0042ADBD0042AD
      BD0042ADBD0042ADBD0000000000000000000000000000000000008000000080
      0000008000000080000000000000000000000000000000000000000000000000
      FF000000FF000000FF000000FF0000000000EED5BE00D08C4C00D08C4C00D99B
      5B00E2B48100DC9D5400DEA46200DC9D5400EDCCAC000000000000000000EED5
      BE00D4904900D4904900D08C4C00EED5BE000000000000000000000000000000
      00000434F4000534EF000533EB0000000000000000000434F4000335F8000000
      0000000000000000000000000000000000000000000000000000000000000000
      000042ADBD009CE7FF001094CE0000000000000000000000000042ADBD009CE7
      FF001094CE000000000000000000000000000000000000000000000000000080
      0000008000000080000000800000000000000000000000000000000000000000
      00000000FF000000FF000000FF0000000000FBF6F100D1905300D08C4C00D08C
      4C00D08C4C00D99B5B00D99B5B00D99B5B00D6934C00E9C5A000000000000000
      0000EED5BE00D08C4C00D18E5100FBF6F1000000000000000000000000000335
      FC000534EF000434F800000000000000000000000000000000000335FC000335
      FB00000000000000000000000000000000000000000000000000000000000000
      000042ADBD009CE7FF001094CE0000000000000000000000000042ADBD009CE7
      FF001094CE000000000000000000000000000000000000000000000000000000
      0000008000000080000000800000008000000000000000000000008000000000
      00000000000000000000000000000000000000000000DFB28900CD834100D08C
      4C00D08C4C00D1905300D4935400D4935400D4935400D18B4500E4BB94000000
      000000000000D1905300DEAE85000000000000000000000000000335FB000335
      FB000335FC000000000000000000000000000000000000000000000000000335
      FB000335FB000000000000000000000000000000000000000000000000000000
      000042ADBD0042CEEF0042CEEF001094CE001094CE001094CE0042CEEF0042CE
      EF001094CE000000000000000000000000000000000000000000000000000000
      0000000000000080000000800000008000000080000000800000008000000000
      00000000000000000000000000000000000000000000FAF4F000CA7D3B00CD84
      4700CD844700D08C4C00D08C4C00D08C4C00D08C4C00D08C4C00CC803B00DFB2
      8900D79D6900C7783200FAF4F00000000000000000000335FB000335FB000335
      FB00000000000000000000000000000000000000000000000000000000000000
      0000000000000335FB0000000000000000000000000000000000000000000000
      00000000000042ADBD0042CEEF009CE7FF009CE7FF009CE7FF0042CEEF001094
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000800000008000000080000000800000008000000000
      0000000000000000000000000000000000000000000000000000F3E2D500CA7D
      3B00CA7D3B00CD844700CD844700CD844700CD844700CD844700CD844700C778
      3200C97B3900F3E3D60000000000000000000335FB000335FB000335FB000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000042ADBD0042ADBD0042ADBD0042ADBD001094CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000008000000080000000800000008000000000
      000000000000000000000000000000000000000000000000000000000000FAF2
      EF00DBA77C00CD844700C97B3900C97B3900C97B3900C97B3900CD844700DBA7
      7C00FAF2EF000000000000000000000000000335FB000335FB00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000800000008000000080000000800000008000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F4E4E000DBA77C00CD844700CD844700DBA77C00F4E4E0000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000658CB20033669900658C
      B200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000658CB20033669900658C
      B200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DDDDDD00959595005959590033333300333333005959590095959500DDDD
      DD000000000000000000000000000000000000000000386B9E00CCE5FF003366
      9900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000386B9E00CCE5FF003366
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E9E9F800B4B4E800A5A5E800ACACEC00ACACEC00A5A5E800B4B4E800E9E9
      F80000000000000000000000000000000000000000000000000000000000AFAF
      AF004A4A4A004A4A4A00595959006666660066666600595959004A4A4A004A4A
      4A00AFAFAF00000000000000000000000000000000004174A700C3DFFB003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004174A700C3DFFB003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000A3A3
      DF004C4CCB007373E100A5A5F100C8C8F900C8C8F900A5A5F1007373E1004C4C
      CB00A3A3DF000000000000000000000000000000000000000000AFAFAF004141
      4100595959006666660066666600666666006666660066666600666666005959
      590041414100AFAFAF000000000000000000000000004C7FB100B8D7F6003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004C7FB100B8D7F6003366
      9900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009393DB004242
      C9005151DB005A5AE2008D8DF000ADADF600ADADF6008D8DF0005B5BE4005151
      DB004242C9009393DB00000000000000000000000000DDDDDD00505050005959
      5900595959005959590059595900595959005959590059595900595959005959
      59005959590050505000DDDDDD0000000000000000005689BC00ABCEEF003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005689BC00ABCEEF003366
      9900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CCCCED004242C9003333
      CC004646D5009C9CE9005A5AE2007A7AEC007A7AEC005B5BE4009C9CE9004646
      D5003333CC004242C900CCCCED00000000000000000099999900595959005959
      5900505050004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A005050
      500059595900595959009999990000000000000000005F92C500A0C4EA003366
      99000000000000000000000000000000000000000000ABB6EE006276E0002844
      D4000021CC002844D4006276E000ABB6EE00000000005F92C500A0C4EA003366
      99000000000000000000000000000000000000000000B1D2B1006CAB6C00368B
      360011761100368B36006CAB6C00B1D2B100000000007979D6002E2EC1004242
      C900E9E9F80000000000BCBCEF003D3DDA003D3DDA00BCBCEF0000000000E9E9
      F8004242C9002E2EC1007979D60000000000000000006A6A6A006A6A6A004A4A
      4A003A3A3A003A3A3A003A3A3A003A3A3A003A3A3A003A3A3A003A3A3A003A3A
      3A004A4A4A006A6A6A006A6A6A0000000000000000006699CC0098BEE6003366
      990000000000000000000000000000000000000000000021CC00193BE6003254
      F2005E7BFF005779F2003759E2000021CC00000000006699CC0098BEE6003366
      99000000000000000000000000000000000000000000137913002A902A0049AF
      49006CD36C0060C7600041A7410013791300DFDFF5004848C3001313B200DFDF
      F500000000000000000000000000BCBCEF00BCBCEF0000000000000000000000
      0000DFDFF5001313B2004848C300DFDFF500000000004A4A4A00595959003A3A
      3A00333333003333330033333300333333003333330033333300333333003333
      33003A3A3A00595959004A4A4A0000000000000000002248D2005175DD002654
      AA00DCE1F900F6F8FD00F6F8FD00DCE1F9008495E9000A2BD4003254FF004365
      FF005E7BFF007698FF0087A9FF001436DB00000000002D854800589E7F002A6C
      7200DEEDDE00F7FAF700F7FAF700DEEDDE008BBE8B00187E180054BA54005CC2
      5C006CD36C007DE47D0087EE870021872100BDBDE5002A2AB1001414AE005555
      C900EFEFF600000000000000000000000000000000000000000000000000EFEF
      F6005555C9001414AE002A2AB100BDBDE5000000000050505000595959004A4A
      4A00595959006A6A6A00747474007B7B7B007B7B7B00747474006A6A6A005959
      59004A4A4A00595959005050500000000000000000002345DF006385F3001F41
      E9001A3CE1001436DB001436DB002345DF004365E6006385F3003254FF004365
      FF005E7BFF007698FF0087A9FF002F51DE00000000003096300066CC66003399
      33002A902A0021872100218721003096300049AF490066CC660054BA54005CC2
      5C006CD36C007DE47D0087EE8700389E3800AFAFDF002A2AAC003737B2002E2E
      B7004848C300DFDFF50000000000000000000000000000000000DFDFF5004848
      C3002E2EB7003737B2002A2AAC00AFAFDF0000000000747474007B7B7B008585
      8500858585008585850085858500858585008585850085858500858585008585
      8500858585007B7B7B007474740000000000000000004365E60087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF002547F2004365
      FF005E7BFF007698FF0087A9FF004365E6000000000049AF490087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE870041A741005CC2
      5C006CD36C007DE47D0087EE87004CB24C00B7B7E1003737AE003737AE002A2A
      B1004141BC00DFDFF50000000000000000000000000000000000DFDFF5004141
      BC002A2AB1003737B2003737AE00B7B7E10000000000AFAFAF006A6A6A008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C
      8C008C8C8C006A6A6A00AFAFAF0000000000000000005476F20087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF00193BE6004365
      FF005E7BFF007698FF0087A9FF004365E6000000000059BF590087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE8700339933005CC2
      5C006CD36C007DE47D0087EE87004CB24C00EFEFF6004343AF003030AB005656
      BE00E9E9F800000000000000000000000000000000000000000000000000E9E9
      F8005656BE003030AB004343AF00EFEFF60000000000E6E6E6006A6A6A008585
      8500959595009595950095959500959595009595950095959500959595009595
      9500858585006A6A6A00E6E6E6000000000000000000587AF60087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF000D2ED9004365
      FF005E7BFF007698FF0087A9FF002F51DE00000000005CC25C0087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE8700218721005CC2
      5C006CD36C007DE47D0087EE8700389E3800000000008282C8002929A700BDBD
      E500000000000000000000000000AFAFDF00AFAFDF0000000000000000000000
      0000BDBDE5002929A7008282C800000000000000000000000000C0C0C0006A6A
      6A00858585009595950095959500959595009595950095959500959595008585
      85006A6A6A00C0C0C0000000000000000000000000004F71F70087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF000021CC003658
      F6003658F6004466F6006284FE001436DB000000000053B9530087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE87001176110041A7
      4100389E380049AF490066CC66002187210000000000EFEFF6003131A5003131
      A500B7B7E10000000000A3A3DF002929A7002929A700A3A3DF0000000000B7B7
      E1003131A5003131A500EFEFF60000000000000000000000000000000000C0C0
      C000747474007B7B7B008C8C8C0099999900999999008C8C8C007B7B7B007474
      7400C0C0C000000000000000000000000000000000004466F60087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF000021CC009CAD
      FB0000000000E0E5FE00B3C0FC007A91FA000000000049AF490087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE8700117611009DD0
      9D0000000000DEEDDE00B4DBB4007CC07C000000000000000000D5D5EB003131
      A5003131A5006B6BBE003131A5003A3AA5003A3AA5003131A5006B6BBE003131
      A5003131A500D5D5EB0000000000000000000000000000000000000000000000
      0000E6E6E600AFAFAF0085858500666666006666660085858500AFAFAF00E6E6
      E60000000000000000000000000000000000000000003D5FFE005577FD00385A
      FE003D5FFE004B6DFF005E7BFF006284FE006284FE005577FD003D5FFE000000
      0000000000000000000000000000000000000000000041A7410054BA54004CB2
      4C0054BA540066CC66006CD36C006CD36C0066CC660054BA540041A741000000
      000000000000000000000000000000000000000000000000000000000000EFEF
      F6007D7DC3003A3AA5003A3AA5003A3AA5003A3AA5003A3AA5003A3AA5007D7D
      C300EFEFF6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CDD6FF00A1B2FF007B93
      FF005E7BFF004365FF004365FF005E7BFF007B93FF00A1B2FF00CDD6FF000000
      00000000000000000000000000000000000000000000CDE8CD00A1D4A1007BC3
      7B005EB55E0041A7410041A741005EB55E007BC37B00A1D4A100CDE8CD000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E0E0ED007D7DC3004747AA004747AA007D7DC300E0E0ED000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D8E8D80086B986003F903F0011761100117611003F903F0086B98600D8E8
      D800000000000000000000000000000000000000000000000000000000000000
      0000EEE6DD00CAB09600AC8359009966330099663300AC835900CAB09600EEE6
      DD00000000000000000000000000000000000000000000000000000000000000
      0000D7DCF8007D8EE500314CD6000021CC000021CC00314CD6007D8EE500D7DC
      F800000000000000000000000000000000000000000000000000000000000000
      0000D5E8F1007DB9D3003190BA000076A9000076A9003190BA007DB9D300D5E8
      F10000000000000000000000000000000000000000000000000000000000A3CB
      A3002C922C002F952F0044AA440054BA540054BA540044AA44002F952F002C92
      2C00A3CBA300000000000000000000000000000000000000000000000000D7C3
      AF00A6784A00B17E4B00BF8C5900CC996600CC996600BF8C5900B17E4B00A678
      4A00D7C3AF000000000000000000000000000000000000000000000000009BA8
      EC001D3BD5001739E4002749F3003254FF003254FF002749F3001739E4001D3B
      D5009BA8EC000000000000000000000000000000000000000000000000009ACB
      DF00188AB800009CD00000B7EB0000CCFF0000CCFF0000B7EB00009CD000188A
      B8009ACBDF000000000000000000000000000000000000000000A3CBA3002288
      220044AA440054BA540054BA540054BA540054BA540054BA540054BA540044AA
      440022882200A3CBA30000000000000000000000000000000000D7C3AF00A774
      4100C3905D00CC996600CA966300CA966300CA966300CA966300CA966300C390
      5D00A7744100D7C3AF00000000000000000000000000000000009DAAED001031
      DA00284AF1003557FE003557FE003557FE003557FE003557FE003557FE00284A
      F1001031DA009DAAED00000000000000000000000000000000009ACBDF00028B
      BE0009B8EA000CCCFC000CCCFC000CCCFC000CCCFC000CCCFC000CCCFC0009B8
      EA00028BBE009ACBDF00000000000000000000000000D8E8D8002F952F0049AF
      490051B751004CB24C004CB24C004CB24C004CB24C004CB24C004CB24C0051B7
      510049AF49002F952F00D8E8D8000000000000000000EEE6DD00AD7E5000C390
      5D00CA966300C3905D00C3905D00C3905D00C3905D00C3905D00C3905D00CA96
      6300CA966300AD7E5000EEE6DD000000000000000000D7DCF8002644DC003254
      F600395BF9003254F6003254F6003254F6003254F6003254F6003254F600395B
      F9003254F6002644DC00D7DCF8000000000000000000D5E8F1001A90BE0013BA
      EA0016CAF70013C5F40013C3F20013C3F20013C3F20013C3F20013C3F20016CA
      F70013BAEA001A90BE00D5E8F10000000000000000008CC08C003BA13B0051B7
      510049AF490044AA440044AA440044AA440044AA440044AA440044AA440044AA
      440051B751003BA13B008CC08C000000000000000000D2B89E00BC895600CA96
      6300BF8C5900BA875400BA875400BA875400BA875400BA875400BA875400BF8C
      5900CA966300BC895600D2B89E0000000000000000008697EC00284AEA00395B
      F9003254F6003254F6003254F6003254F6003254F6003254F6003254F6003254
      F600395BF900284AEA008697EC0000000000000000007DC0DA0015A8D70020C9
      F40016BEED0013BAEA0013BAEA0013BAEA0013BAEA0013BAEA0013BAEA0016BE
      ED0020C9F40015A8D7007DC0DA0000000000000000004C9F4C0054BA540044AA
      44003BA13B003BA13B003BA13B003BA13B003BA13B003BA13B003BA13B003BA1
      3B0044AA440054BA54004C9F4C000000000000000000BA916800D09C6900BC89
      5600B17E4B00B17E4B00B17E4B00B17E4B00B17E4B00B17E4B00B17E4B00B17E
      4B00BC895600D09C6900BA9168000000000000000000445FE4004163F7003254
      F600284AF100284AF100284AF100284AF100284AF100284AF100284AF100284A
      F1003254F6004163F700445FE4000000000000000000319FC80037CAEF001BBD
      EA000BB1E2000BB1E2000BB1E2000BB1E2000BB1E2000BB1E2000BB1E2000BB1
      E2001BBDEA0037CAEF00319FC8000000000000000000278D27004CB24C00389E
      3800339933003399330033993300339933003399330033993300339933003399
      3300389E38004CB24C00278D27000000000000000000AF7C4900C3905D00AF7C
      4900A7744100A7744100A7744100A7744100A7744100A7744100A7744100A774
      4100AF7C4900C3905D00AF7C490000000000000000001E40E300395BF900284A
      F1002143EE002143EE002143EE002143EE002143EE002143EE002143EE002143
      EE00284AF100395BF9001E40E3000000000000000000028BBE0030C5EE000BAF
      E10000A9DD0000A9DD0000A9DD0000A9DD0000A9DD0000A9DD0000A9DD0000A9
      DD000BAFE10030C5EE00028BBE0000000000000000002C922C0051B7510044AA
      440051B751005DC35D0066CC66006DD46D006DD46D0066CC66005DC35D0051B7
      510044AA440051B751002C922C000000000000000000B4814E00CA966300BC89
      5600C8946100D5A16E00E1AD7A00E6B27F00E6B27F00E1AD7A00D5A16E00C894
      6100BC895600CA966300B4814E0000000000000000002446E8004163F7003254
      F6004163F7004E70F700587AFD005E80FE005E80FE00587AFD004E70F7004163
      F7003254F6004163F7002446E80000000000000000000092C5003BC8EE0028BD
      E8003BC8EE0054D5F40068DFFA0075E6FE0075E6FE0068DFFA0054D5F4003BC8
      EE0028BDE8003BC8EE000092C500000000000000000059AB590066CC660074DB
      740074DB740074DB740074DB740074DB740074DB740074DB740074DB740074DB
      740074DB740066CC660059AB59000000000000000000C69D7400E1AD7A00ECB8
      8500EEBA8700EEBA8700EEBA8700EEBA8700EEBA8700EEBA8700EEBA8700EEBA
      8700EEBA8700E1AD7A00C69D74000000000000000000546FF0005E80FE006B8D
      FF006B8DFF006B8DFF006B8DFF006B8DFF006B8DFF006B8DFF006B8DFF006B8D
      FF006B8DFF005E80FE00546FF000000000000000000031ABD50071DAF3008FEC
      FE0093EEFF0093EEFF0093EEFF0093EEFF0093EEFF0093EEFF0093EEFF0093EE
      FF0093EEFF0071DAF30031ABD500000000000000000099CC990054BA54007BE2
      7B007BE27B007BE27B007BE27B007BE27B007BE27B007BE27B007BE27B007BE2
      7B007BE27B0054BA540099CC99000000000000000000DDC3A900D5A16E00F3BF
      8C00F3BF8C00F3BF8C00F3BF8C00F3BF8C00F3BF8C00F3BF8C00F3BF8C00F3BF
      8C00F3BF8C00D5A16E00DDC3A900000000000000000096A7F8004E70F7007496
      FF007496FF007496FF007496FF007496FF007496FF007496FF007496FF007496
      FF007496FF004E70F70096A7F80000000000000000007DCCE7004AC1E400AAF3
      FF00AAF3FF00AAF3FF00AAF3FF00AAF3FF00AAF3FF00AAF3FF00AAF3FF00AAF3
      FF00AAF3FF004AC1E4007DCCE7000000000000000000DFEFDF0051AD51006DD4
      6D0080E7800080E7800080E7800080E7800080E7800080E7800080E7800080E7
      80006DD46D0051AD5100DFEFDF000000000000000000F7EEE600D09C6900EAB6
      8300F8C49100F8C49100F8C49100F8C49100F8C49100F8C49100F8C49100F8C4
      9100EAB68300D09C6900F7EEE6000000000000000000E0E6FF004E70F7006B8D
      FF007C9EFF007C9EFF007C9EFF007C9EFF007C9EFF007C9EFF007C9EFF007C9E
      FF006B8DFF004E70F700E0E6FF000000000000000000D5EFF80024AEDB008AE0
      F300BEF8FF00BEF8FF00BEF8FF00BEF8FF00BEF8FF00BEF8FF00BEF8FF00BEF8
      FF008AE0F30024AEDB00D5EFF800000000000000000000000000B4DCB40049AF
      490071D8710084EB840084EB840084EB840084EB840084EB840084EB840071D8
      710049AF4900B4DCB40000000000000000000000000000000000E8D4C000D09C
      6900EEBA8700FCC99500FCC99500FCC99500FCC99500FCC99500FCC99500EEBA
      8700D09C6900E8D4C00000000000000000000000000000000000B2BFFD00496B
      FA006B94FF0082A4FF0082A4FF0082A4FF0082A4FF0082A4FF0082A4FF006B94
      FF00496BFA00B2BFFD00000000000000000000000000000000009ADCF10026B4
      DF0097E4F400CCFFFF00CCFFFF00CCFFFF00CCFFFF00CCFFFF00CCFFFF0097E4
      F40026B4DF009ADCF1000000000000000000000000000000000000000000B4DC
      B40057B4570060C7600074DB740084EB840084EB840074DB740060C7600057B4
      5700B4DCB400000000000000000000000000000000000000000000000000E8D4
      C000D3A47500E1AD7A00F3BF8C00FFCC9900FFCC9900F3BF8C00E1AD7A00D3A4
      7500E8D4C000000000000000000000000000000000000000000000000000B2BF
      FD005775FD005F81FE007496FF0084ADFF0084ADFF007496FF005F81FE005775
      FD00B2BFFD000000000000000000000000000000000000000000000000009ADC
      F10026B4DF0060CEEB00A8EBF700DDFFFF00DDFFFF00A8EBF70060CEEB0026B4
      DF009ADCF1000000000000000000000000000000000000000000000000000000
      0000DFEFDF009FD39F0067BA670044AA440044AA440067BA67009FD39F00DFEF
      DF00000000000000000000000000000000000000000000000000000000000000
      0000F7EEE600E5CAB000D6AC8300CC996600CC996600D6AC8300E5CAB000F7EE
      E600000000000000000000000000000000000000000000000000000000000000
      0000E0E6FF009FB0FF006783FF004365FF004365FF006783FF009FB0FF00E0E6
      FF00000000000000000000000000000000000000000000000000000000000000
      0000D5EFF8007DD3EE0031BAE40000A9DD0000A9DD0031BAE4007DD3EE00D5EF
      F800000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000600000000100010000000000000300000000000000000000
      000000000000000000000000FFFFFF00E0000000000000000000000000000000
      0000000000000000000000000000000000380000000000000000000000000000
      0700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFF00FC6C7FFFF80C3C003E28F8001
      80C38001F01FC00300018001FBBFC003000100008103C003000100000101C003
      000100000101C003000100001FF1C003000100000101C003000100000101C003
      001F00008103C003001F0000FBBFC003FFFF8001F01FC003FFFF8001E28FFFFF
      FFFFC003C6C7FFFFFFFFF00FFEFFFFFF8FFFF81FC003FC388FFFE007C007C830
      8FFFC003C00780008FFF8001C00381818FFF0001C0038F838F800000C0038C03
      8F80000080030800800000008003109880000000C003101880000000F01F0210
      80000000F01F843380000001F00F8C7380000001F00F908180088003F00F8003
      801FC007F01FC827801FE00FF81FFC3FFFFFFFFCFC1FF83FF00F9FF9F007F87F
      E0078FF3E003F87FC00387E7C001F83F8001C3CFC001FA1F8201F11FC0019F0F
      0700F83FC0018F870D80FC7FC00187C308C0F83FE003C3E10060F19FF1C7E1F1
      0030E3CFF1C7F0DF8019C7E7F007F81F80018FFBF80FFC1FC0031FFFFC1FFE1F
      E0073FFFFFFFFC1FF81FFFFFFFFFFFFFFFFF8FFF8FFFFFFFF00F8FFF8FFFF00F
      E0078FFF8FFFE007C0038FFF8FFFC00380018FFF8FFF800180018F808F808421
      80018F808F800E7080018000800007E080018000800003C080018000800003C0
      80018000800007E08001800080008E71C003800080008421E00780088008C003
      F00F801F801FE007FFFF801F801FF81FFFFFFFFFFFFFFFFFF00FF00FF00FF00F
      E007E007E007E007C003C003C003C00380018001800180018001800180018001
      8001800180018001800180018001800180018001800180018001800180018001
      80018001800180018001800180018001C003C003C003C003E007E007E007E007
      F00FF00FF00FF00FFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    Left = 240
    Top = 152
  end
  object sp_VERIFICA_EXPEDICAO: TSQLStoredProc
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Precision = 10
        Name = '@RETURN_VALUE'
        ParamType = ptResult
        Size = 10
      end
      item
        DataType = ftSmallint
        Precision = 5
        Name = '@CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Precision = 10
        Name = '@IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Precision = 35
        Name = '@NUMEROMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    StoredProcName = 'dbo.VERIFICA_EXPEDICAO'
    Left = 80
    Top = 472
  end
  object sp_VERIFICA_EXPEDICAO_EMISSAO: TSQLStoredProc
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Precision = 10
        Name = '@RETURN_VALUE'
        ParamType = ptResult
        Size = 10
      end
      item
        DataType = ftSmallint
        Precision = 5
        Name = '@CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Precision = 35
        Name = '@NUMEROMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    StoredProcName = 'dbo.VERIFICA_EXPEDICAO_EMISSAO'
    Left = 136
    Top = 528
  end
end
