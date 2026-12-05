module CmaluOp where

import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode, TkrState);

data CmaluOpP = CmaluOpP {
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
  | WPNKumfaMap KPNOp (KumfaId -> TkrState -> Bool) MXID Integer
  | KPKumfaMap KPOp (KumfaId -> TkrState -> Bool) MXID;
    -- \^ TODO: .i la .varik. cu djica tu'a la'oi .Show... jenai ku'i cu
    -- jinvi le du'u le fancu co'e cu mapti tu'a la'oi .Show.  .i xu
    -- mapti sampu fa lo su'u ciksi lo se ctaipe pe lo su'u jetnu kei
    -- fancu ge'u ku joi lo fancu be ri bei lo su'u jetnu kei fancu

exec :: TkrState -> CmaluOp -> IO (Maybe ErrorCode);
exec = _;
