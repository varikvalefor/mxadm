module CmaluOp where

import JicmuTypes (
  Notci,
  MXID,
  NotciId,
  KumfaId,
  ErrorCode,
  TkrState,
  kumfaId,
  kumfa
  );

data CmaluOpP = CmaluOpP {
  sqlId :: Maybe String,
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
  SetVlipa |
  Jostolcru |
  ToheJostolcru |
  Invite;

-- | ni'o sa'u la'oi .KOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a na mapti tu'a lo steci be lo prenu
data KOp =
  GetPowerLevels |
  SetPowerLevels;

-- | ni'o la'oi .KumfaPF. mapti lo fancu be lo'i cmene be lo tavla kumfa
-- pe'a be'o bei lo'i me'oi .boolean.
type KumfaPF = KumfaId -> TkrState -> Bool;
-- \^ TODO: .i la .varik. cu djica tu'a la'oi .Show... jenai ku'i cu
-- jinvi le du'u le fancu co'e cu mapti tu'a la'oi .Show.  .i xu
-- mapti sampu fa lo su'u ciksi lo se ctaipe pe lo su'u jetnu kei
-- fancu ge'u ku joi lo fancu be ri bei lo su'u jetnu kei fancu

kumfaPF :: KumfaPF -> (KumfaId -> TkrState -> Bool);
kumfaPF = _

data CmaluOp =
  Benji Notci KumfaId [MXID] |
  WKpn KPNOp KumfaId MXID Integer |
  WKp KPOp KumfaId MXID |
  WPNKumfaMap KPNOp KumfaPF MXID Integer |
  KPKumfaMap KPOp KumfaPF MXID;

exec :: TkrState -> CmaluOpP -> IO (Maybe ErrorCode);
exec t co = case sqlId co of {
  Nothing -> cninoSqlId t co >>= exec t;
  Just sqlId' -> case op co of {
    Benji n k ms -> _;
    WKp kpop k m -> _;
    WKpn kpop k m n -> _;
    WPNKumfaMap kpnop kf m n -> _;
    KPKumfaMap kpop kf m ->
      let recurse = (\k -> exec t $ CmaluOpP {op = WKp kpop k m}) in
      _ $ mapM recurse $ mKumfa kf;
  } where {
    mKumfa = \kf -> filter (flip (kumfaPF kf) t) kids
      where {
        kids = map kumfaId $ kumfa t;
    };
  };
};

cninoSqlId :: TkrState -> CmaluOpP -> IO CmaluOpP;
cninoSqlId t c = fmap c'f _ >>= \c' -> jSql c' >>= recurse' c'
  where {
    recurse' :: CmaluOpP -> Bool -> IO CmaluOpP;
    recurse' _ False = cninoSqlId t c;
    recurse' c True = return c;

    jSql :: CmaluOpP -> IO Bool;
    jSql = _;

    c'f :: String -> CmaluOpP;
    c'f s = c {sqlId = Just s};
};
