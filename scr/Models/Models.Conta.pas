unit Models.Conta;

interface

type
  TConta = class
  private
    Fid: Integer;
    Fsaldo: Currency;
  public
    property id: Integer read Fid write Fid;
    property saldo: Currency read Fsaldo write Fsaldo;
  end;

implementation

end.
