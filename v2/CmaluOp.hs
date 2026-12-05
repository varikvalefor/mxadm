module CmaluOp where

import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode, TkrState);

data CmaluOpP = CmaluOpP {
  cmene :: String,
  op :: CmaluOp
};

-- | ni'o sa'u la'oi .KOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a mapti tu'a lo steci be lo prenu... je
-- poi lo su'o namcu cu co'e ja jai sarcu tu'a ke'a
data KPNOp =
  SetPowerLevel;

-- | ni'o sa'u la'oi .KOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a mapti tu'a lo steci be lo prenu
data KPOp =
  Jostolcru |
  ToheJostolcru |
  Invite;

-- | ni'o sa'u la'oi .KOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a na mapti tu'a lo steci be lo prenu
data KOp =
  GetPowerLevels |
  SetPowerLevels;

data CmaluOp
  = Benji Notci KumfaId [MXID]
  | WKp KPOp KumfaId MXID
  | KPKumfaMap KPOp (KumfaId -> TkrState -> Bool) MXID;

exec :: TkrState -> CmaluOp -> IO (Maybe ErrorCode);
exec = _;
