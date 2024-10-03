inherited frmTotalPedidoSelecionado: TfrmTotalPedidoSelecionado
  BorderIcons = [biSystemMenu]
  Caption = 'Totalizador'
  ClientHeight = 129
  ClientWidth = 284
  FormStyle = fsNormal
  Visible = False
  ExplicitWidth = 290
  ExplicitHeight = 157
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 110
    Width = 284
    Visible = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 284
    Height = 41
    Align = alTop
    TabOrder = 1
    object btnSair: TJvXPButton
      Left = 8
      Top = 5
      Width = 94
      Height = 32
      CustomHint = dmPrincipal.BalloonHint1
      Caption = '       Sair  '
      TabOrder = 0
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C000001FC494441545847ED974F6A22411487239364023981FFA330E400D6
        056629481046185CB810E2C24110C1030821841C208B2C07B2E8900B642BD905
        66E501C2AC269B241708BE7C156AC072DA7E5A0EB8C9E2A3B1EAFDDEFB2CBBA1
        DD1291AD4DB2D1E1F68B7F08A82730180CBEC1DD8AD496BDAF1205FAFDFE0F78
        05713C704DE2D9D51DAF25D0EBF552700A32C3ABD694DAA1AB0F17E876BB3BF0
        13640E5580FAA1CB8409743A9D7DB805894115203374B9308176BB6D4016A00A
        901BBA6C9840ABD53220F01B6EE6B8D6EE01EA3BF000DFB5DABFFBDE53D06C36
        0D085C2DDB60DD3A4FA0D1681810D88C40BD5E3720102C40F6709553F14EA056
        AB19100816201BC125EC2D23E20954AB550302C1026423D7E317D7B226E10994
        CB650302C1026423D7C3F67981A324094FA0542A19100816201BB91EB68F650A
        E7B01D27E209148B450302B102ACA761A430713D6C9F59C6363F2FE109140A05
        0302B102AC57DCBEAD09E191DCD759094F209FCF1B10881560BDE2F66D4D087F
        C82D16C8E57206046205584FC34861E27AD83EB38C6D3EF127D004B447CAEED3
        239A1B3CE5F319E83761369B352010FC14908D5C0FDBE709125FCFBC7BE03F0B
        DCD3EF403BB5450213C2272BF2C90E732770C1F5B336FC9FFF05994CC68004F2
        3E90EC976506C7BE0F10DE855C20A95506C70A84345837A3FE3159778096FF10
        7803130E1F84927F8BE00000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSairClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 284
    Height = 69
    Align = alClient
    TabOrder = 2
    ExplicitLeft = 192
    ExplicitTop = 160
    ExplicitWidth = 185
    ExplicitHeight = 41
    object Label2: TLabel
      Left = 24
      Top = 12
      Width = 93
      Height = 13
      Caption = 'Total Selecioandos:'
    end
    object Label1: TLabel
      Left = 24
      Top = 37
      Width = 57
      Height = 13
      Caption = 'Total Bruto:'
    end
    object edtTotalSelecionado: TJvValidateEdit
      Left = 126
      Top = 7
      Width = 123
      Height = 21
      Color = cl3DLight
      CriticalPoints.MaxValueIncluded = False
      CriticalPoints.MinValueIncluded = False
      ReadOnly = True
      TabOrder = 0
    end
    object edtTotalBruto: TJvValidateEdit
      Left = 126
      Top = 31
      Width = 123
      Height = 21
      Color = cl3DLight
      CriticalPoints.MaxValueIncluded = False
      CriticalPoints.MinValueIncluded = False
      DisplayFormat = dfFloat
      DecimalPlaces = 2
      ReadOnly = True
      TabOrder = 1
    end
  end
end
