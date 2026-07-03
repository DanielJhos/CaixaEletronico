unit uFormCaixaEletronico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids, Vcl.ExtCtrls, System.Generics.Collections,
  Models.Conta, Models.Inventario, Service.CaixaEletronico, Service.Notificador;

type
  TfrmCaixaEletronico = class(TForm)
    grpConta: TGroupBox;
    btnEntrar: TButton;
    edtConta: TEdit;
    lblConta: TLabel;
    lblSaldo: TLabel;
    grpInventario: TGroupBox;
    btnCarregar: TButton;
    btnDescarregar: TButton;
    grpSaque: TGroupBox;
    btnSacar: TButton;
    edtValor: TEdit;
    lblValor: TLabel;
    rgEstrategia: TRadioGroup;
    pnlCaixaEletronico: TPanel;
    cbbCedula: TComboBox;
    edtQuantidade: TEdit;
    grpLog: TGroupBox;
    mmLog: TMemo;
    stgEstoque: TStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure btnEntrarClick(Sender: TObject);
    procedure btnCarregarClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnDescarregarClick(Sender: TObject);
    procedure btnSacarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    FContas: TObjectList<TConta>;
    FContaAtual: TConta;
    FInventario: TInventario;
    FCaixa: TCaixaEletronico;
    FNotificador: TNotificador;

    procedure AtualizarInventario;
  end;

var
  frmCaixaEletronico: TfrmCaixaEletronico;

implementation

uses
  Intf.EstrategiaSaque,
  Intf.Notificacao,
  Models.Cedula,
  Service.LogArquivo,
  Strategy.EstrategiaPreservarCedulasGrandes,
  Strategy.EstrategiaMenorQuantidade,
  System.IOUtils;

{$R *.dfm}

procedure TfrmCaixaEletronico.AtualizarInventario;
var
  Cedula: TCedula;
  Linha: Integer;
begin
  stgEstoque.ColCount := 3;
  stgEstoque.RowCount := FInventario.Cedulas.Count + 1;
  stgEstoque.Cells[0, 0] := 'Valor';
  stgEstoque.Cells[1, 0] := 'Quant.';
  stgEstoque.Cells[2, 0] := 'Total';
  Linha := 1;

  for Cedula in FInventario.Cedulas do
  begin
    stgEstoque.Cells[0,Linha] := FormatFloat('R$ #,##0', Cedula.Valor);
    stgEstoque.Cells[1,Linha] := Cedula.Quantidade.ToString;
    stgEstoque.Cells[2,Linha] := FormatFloat('R$ #,##0', Cedula.Valor * Cedula.Quantidade);
    Inc(Linha);
  end;
end;

procedure TfrmCaixaEletronico.btnCarregarClick(Sender: TObject);
begin
  if (StrToIntDef(edtQuantidade.Text, 0) = 0) then
    raise Exception.Create('Informe uma quantidade de cédulas.');

  FInventario.Carregar(StrToCurr(cbbCedula.Text), StrToInt(edtQuantidade.Text));
  AtualizarInventario;
end;

procedure TfrmCaixaEletronico.btnDescarregarClick(Sender: TObject);
begin
  if (StrToIntDef(edtQuantidade.Text, 0) > 0) then
  begin
    FInventario.Descarregar(StrToCurr(cbbCedula.Text), StrToInt(edtQuantidade.Text));
    AtualizarInventario;
  end;
end;

procedure TfrmCaixaEletronico.btnEntrarClick(Sender: TObject);
var
  Conta: TConta;
begin
  FContaAtual := nil;

  for Conta in FContas do
  begin
    if Conta.id = StrToInt(edtConta.Text) then
    begin
      FContaAtual := Conta;
      Break;
    end;
  end;

  if Assigned(FContaAtual) then
    lblSaldo.Caption := FormatCurr('R$ #,##0.00', FContaAtual.saldo)
  else
    ShowMessage('Conta não encontrada.');
end;

procedure TfrmCaixaEletronico.btnSacarClick(Sender: TObject);
var
  Estrategia: IEstrategiaSaque;
  Cedulas: TObjectList<TCedula>;
  Cedula: TCedula;
begin
  if Trim(edtValor.Text).IsEmpty then
    raise Exception.Create('Informe um valor para sacar.');

  try
    if rgEstrategia.ItemIndex = 0 then
      Estrategia := TEstrategiaMenorQuantidade.Create
    else
      Estrategia := TEstrategiaPreservarCedulasGrandes.Create;

    if not Assigned(FContaAtual) then
      raise Exception.Create('Nenhuma conta selecionada.');

    Cedulas := FCaixa.Sacar(FContaAtual, StrToCurr(edtValor.Text), Estrategia);
    try
      mmLog.Lines.Add('Saque realizado com sucesso.');

      for Cedula in Cedulas do
        mmLog.Lines.Add(Format('%d x R$ %.2f', [Cedula.Quantidade, Cedula.Valor]));

      lblSaldo.Caption := FormatCurr('R$ #,##0.00', FContaAtual.Saldo);

      AtualizarInventario;
    finally
      Cedulas.Free;
    end;
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

procedure TfrmCaixaEletronico.FormCreate(Sender: TObject);
var
  Conta: TConta;
  NotificacaoArquivo: INotificacao;
  Diretorio: string;
begin
  FContas := TObjectList<TConta>.Create(True);

  Conta := TConta.Create;
  Conta.id := 1;
  Conta.saldo := 1000;
  FContas.Add(Conta);

  Conta := TConta.Create;
  Conta.id := 2;
  Conta.saldo := 500;
  FContas.Add(Conta);

  Conta := TConta.Create;
  Conta.id := 3;
  Conta.saldo := 2500;
  FContas.Add(Conta);
  cbbCedula.ItemIndex := 0;

  FInventario := TInventario.Create;
  FNotificador := TNotificador.Create;

  Diretorio := TPath.Combine(ExtractFilePath(ParamStr(0)), 'LogNotificacao\log.txt');
  NotificacaoArquivo := TLogArquivoNotificacao.Create(Diretorio);
  FNotificador.Registrar(NotificacaoArquivo);

  FCaixa := TCaixaEletronico.Create(FInventario, FNotificador);
end;

procedure TfrmCaixaEletronico.FormDestroy(Sender: TObject);
begin
  FContas.Free;
  FCaixa.Free;
end;

procedure TfrmCaixaEletronico.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    Close;
end;

end.
