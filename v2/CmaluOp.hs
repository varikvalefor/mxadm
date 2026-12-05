module CmaluOp where

import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode, TkrState);

data CmaluOpP = CmaluOpP {
  cmene :: String,
  op :: CmaluOp
};

data CmaluOp
  = Benji Notci KumfaId [MXID]
  | Jostolcru KumfaId MXID
  | Invite MXID KumfaId;

exec :: TkrState -> CmaluOp -> IO (Maybe ErrorCode);
exec = _;
