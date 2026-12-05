module CmaluOp where

import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode, TkrState);

data CmaluOpP = CmaluOpP {
  cmene :: String,
  op :: CmaluOp
};

data KPOp =
  Jostolcru |
  ToheJostolcru |
  Invite;

data KOp =
  PowerLevel;

data CmaluOp
  = Benji Notci KumfaId [MXID]
  | WKp KPOp KumfaId MXID;

exec :: TkrState -> CmaluOp -> IO (Maybe ErrorCode);
exec = _;
