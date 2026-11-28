-- ni'o cipra
-- .i la .varik. na birti

import Control.Concurrent (threadDelay);

type MXID = String;
type NotciId = String;
type KumfaId = String;

data ErrorCode = ErrGeneric String;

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

retrieve :: IO [BardaOpP];
retrieve = _;

exec :: BardaOpP -> IO (Maybe ErrorCode);
exec = _;

main :: IO ();
main = retrieve >>= _ . sequence . mapM_ exec >> threadDelay 30000 >> main;
