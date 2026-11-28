module BardaOp where

import JicmuTypes (MXID, ErrorCode, Notci, NotciId, TkrState);
import CmaluOp (CmaluOp);
import Data.Either (Either, Right, either);

data TicketKlesi
  = VerifyTik
  | ModeratorTik
  | TestTik;

data BardaOp = Ticket MXID TicketKlesi
             | Ban MXID String -- krinu
             | Kick MXID String -- krinu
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

exec' :: TkrState -> Either Desync OpQueue -> IO (Maybe ErrorCode);
exec' t = either (map $ exec . Right) _;

exec :: TkrState -> BardaOpP -> IO (Maybe ErrorCode);
exec t = exec' t . queue;
