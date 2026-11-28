module BardaOp where

import JicmuTypes (MXID, ErrorCode, Notci, NotciId);
import CmaluOp (CmaluOp);
importt Data.Either (Either);

data TicketKlesi
  = VerifyTik
  | ModeratorTik
  | TestTik;

data BardaOp = Ticket MXID TicketKlesi
             | Ban MXID
             | Verify MXID
             | Help;

data BardaOpP = BardaOpP {
  op :: BardaOp,
  cpedu :: MXID,
  cpeduNotci :: NotciId
};

data OpQueue = [CmaluOp];
data Desync = [CmaluOp];

queue :: BardaOpP -> [Either Desync OpQueue];
queue = _;

exec :: Either Desync BardaOpP -> IO (Maybe ErrorCode);
exec (Either.left d) = map exec d;
exec (Either.right bop) = _;
