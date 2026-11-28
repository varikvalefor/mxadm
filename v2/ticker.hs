-- ni'o cipra
-- .i la .varik. na birti

type MXID = String;
type NotciId = String;
type KumfaId = String;

data TicketKlesi
  = VerifyTik
  | ModeratorTik
  | TestTik;

data Notci = Notci {
};

data BardaOp = Ticket MXID TicketKlesi
             | Ban MXID
             | Verify MXID
             | Help;

data BardaOpP = BardaOpP {
  op :: BardaOp,
  cpedu :: MXID,
  cpeduNotci :: NotciId
};

data CmaluOp = Benji Notci KumfaId [MXID];

main :: IO ();
main = _;
