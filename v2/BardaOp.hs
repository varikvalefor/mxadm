module BardaOp where

import JicmuTypes (MXID, ErrorCode, Notci, NotciId);
import CmaluOp (CmaluOp);
import Data.Either (Either, Right, either);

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

queue :: BardaOpP -> Either Desync OpQueue;
queue = _;

exec' :: Either Desync OpQueue -> IO (Maybe ErrorCode);
exec' = either (map $ exec . Right) _;

exec :: BardaOpP -> IO (Maybe ErrorCode);
exec = exec' . queue;
