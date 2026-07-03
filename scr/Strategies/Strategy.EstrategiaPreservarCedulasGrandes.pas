unit Strategy.EstrategiaPreservarCedulasGrandes;

interface

uses
  Models.Cedula,
  Models.Inventario,
  Intf.EstrategiaSaque,
  System.Generics.Collections;

type
  TEstrategiaPreservarCedulasGrandes = class(TInterfacedObject, IEstrategiaSaque)
  private
    function ScoreCedula(const Valor: Currency): Integer;
  public
    function CalcularSaque(const Inventario: TInventario; const Valor: Currency): TObjectList<TCedula>;
  end;

implementation

uses
  System.Generics.Defaults;

function TEstrategiaPreservarCedulasGrandes.CalcularSaque(const Inventario: TInventario;
  const Valor: Currency): TObjectList<TCedula>;
var
  CedulaInventario: TCedula;
  CedulaResultado: TCedula;
  ValorRestante: Currency;
  QuantidadeUtilizada: Integer;
  MelhorOrdem: TList<TCedula>;
begin
  Result := TObjectList<TCedula>.Create(True);
  ValorRestante := Valor;

  MelhorOrdem := TList<TCedula>.Create;
  try
    MelhorOrdem.AddRange(Inventario.Cedulas);
    MelhorOrdem.Sort(
      TComparer<TCedula>.Construct(
        function(const A, B: TCedula): Integer
        begin
          if A.Valor < B.Valor then
            Result := -1
          else if A.Valor > B.Valor then
            Result := 1
          else
            Result := 0;
        end
      )
    );

    for CedulaInventario in MelhorOrdem do
    begin
      QuantidadeUtilizada := 0;

      while (ValorRestante >= CedulaInventario.Valor) and
            (QuantidadeUtilizada < CedulaInventario.Quantidade) do
      begin
        ValorRestante := ValorRestante - CedulaInventario.Valor;
        Inc(QuantidadeUtilizada);
      end;

      if QuantidadeUtilizada > 0 then
      begin
        CedulaResultado := TCedula.Create;
        CedulaResultado.Valor := CedulaInventario.Valor;
        CedulaResultado.Quantidade := QuantidadeUtilizada;
        Result.Add(CedulaResultado);
      end;
    end;

    if ValorRestante <> 0 then
    begin
      Result.Free;
      Exit(nil);
    end;

  finally
    MelhorOrdem.Free;
  end;
end;

function TEstrategiaPreservarCedulasGrandes.ScoreCedula(const Valor: Currency): Integer;
begin
  case Trunc(Valor) of
    100: Result := 1000;
    50:  Result := 500;
    20:  Result := 200;
    10:  Result := 100;
    5:   Result := 50;
  else
    Result := 0;
  end;
end;

end.
