{-# LANGUAGE OverloadedStrings #-}

module CmaluOp where

import Data.Bool (
  bool
  );
import JicmuTypes (
  Notci,
  MXID,
  NotciId,
  KumfaId,
  ErrorCode,
  TkrState,
  kumfaId,
  kumfa,
  kumfaKlesi,
  cnita
  );
import Data.Maybe (
  fromJust
  );
import Control.Monad (
  replicateM
  );
import System.Random (
  randomRIO
  );
import Data.Time.Clock (
  nominalDiffTimeToSeconds,
  getCurrentTime
  );
import Control.Concurrent (
  threadDelay
  );
import Data.Time.Clock.POSIX (
  utcTimeToPOSIXSeconds
  );
import qualified Database.SQLite.Simple
  as SQL;
import qualified Database.SQLite.Simple.FromRow
  as SQL;

data CmaluOpP = CmaluOpP {
  -- | ni'o ga jonai ga je ko'a goi la'o zoi. @sqlId x@ .zoi. du la'oi
  -- .'Nothing'. gi mapti fa lo nu zbasu lo cnino je ke cmene be lo se
  -- sinxa be la'o zoi. @op x@ .zoi. gi ga je ko'a du
  -- la'o zoi. @'Just' c@ .zoi. gi la'oi .@c@. me'oi .database. cmene lo
  -- se sinxa be la'o zoi. @op x@ .zoi.
  --
  -- .i la .varik. cu jinvi le du'u lo cmene cu jai filri'a lo nu mapti
  -- ke na'e ke temci porsi ke'e zukte pe'a tu'a lo se ke co'e ja cpedu
  sqlId :: Maybe String,
  op :: CmaluOp
} deriving (Show, Eq, Read);

-- | ni'o sa'u la'oi .KOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a mapti tu'a lo steci be lo prenu... je
-- poi lo su'o namcu cu co'e ja jai sarcu tu'a ke'a
data KPNOp =
  -- | ni'o la'oi .@SetPowerLevel@. jai rinka lo nu bixygau pe'a lo se
  -- me'oi .MXID. zo'e poi lo namcu cu ni ke'a vlipa tu'a lo tavla kumfa
  -- pe'a je ke se judri
  SetPowerLevel
  deriving (Show, Eq, Read);

-- | ni'o sa'u la'oi .KOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a mapti tu'a lo steci be lo prenu
data KPOp =
  -- | ni'o la'oi .'Jostolcru'. sinxa lo su'u troci pe'a lo nu jostolcru
  -- lo se me'oi .MXID. lo tavla kumfa pe'a je ke jai se .indika
  Jostolcru |
  -- | ni'o la'oi .'ToheJostolcru'. sinxa lo su'u troci pe'a lo nu xruti
  -- fo lo ka co'e ja curmi lo nu lo se me'oi .MXID. cu zukte tu'a lo
  -- tavla kumfa pe'a je ke jai se .indika
  ToheJostolcru |
  -- | ni'o la'oi .'Invite'. sinxa lo su'u troci pe'a lo nu benji lo
  -- vi'ecpe notci... no'u lo notci poi ke'a jai filri'a lo nu ko'a goi
  -- lo se me'oi .MXID. cu pagzu'e pe'a lo tavla kumfa pe'a... ku'o ko'a
  Invite
  deriving (Show, Eq, Read);

-- | ni'o sa'u la'oi .KOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a na mapti tu'a lo steci be lo prenu
data KOp =
  -- | ni'o la'oi .@Benji@. sinxa lo su'u troci pe'a lo nu benji lo
  -- notci je ke jai se .indika
  Benji Notci
  deriving (Show, Eq, Read);

-- | ni'o la'oi .KumfaPF. mapti lo fancu be lo'i cmene be lo tavla kumfa
-- pe'a be'o bei lo'i me'oi .boolean.
data KumfaPF =
  -- | ni'o ro da zo'u ga jo da mapti tu'a la'o zoi. @KpfKlesi b@ .zoi.
  -- gi ga je co'e gi ga je lo cmene be da cu cmima pe'a lo
  -- me'oi .TkrState. co'e gi su'o de poi ke'a cmima lo'i tavla kumfa
  -- klesi pe lo me'oi .TkrState. zo'u .indika lo du'u da cmima de
  KpfKlesi [String]
  deriving (Read, Show, Eq);
-- \^ TODO: .i ma drata je cu mapti

-- | ni'o sa'u la'o zoi. @kumfaPF x@ .zoi. fancu je cu co'e ja se sinxa
-- la'oi .@x@.
kumfaPF :: KumfaPF -> (KumfaId -> TkrState -> Bool);
kumfaPF (KpfKlesi m) k = elem k . cnita m . kumfaKlesi;

-- | ni'o sa'u la'oi .@CmaluOp@. se ctaipe lo co'e ja cmalu je ke jai
-- .indika be lo co'e poi la'oi .MXADM. zu'edji pe'a tu'a ke'a
--
-- .i la'oi .@CmaluOp@. frica la'o zoi. 'BardaOp.BardaOp'. .zoi. ni'i
-- joi le su'u vo'a zmadu ko'a le ka ce'u mapti lo su'u skicu fi
-- lo me'oi .database. fe tu'a lo porsi be lo da'i fasnu... kei kei je
-- le ka ce'u mapti lo su'u pluja fa lo se ctaipe be ce'u
data CmaluOp =
  -- | ni'o la .varik. cu zu'edji tu'a lo su'u la'oi .@WKOp@. mapti
  -- vrici  .i ku'i la .varik. cu jinvi le du'u la'oi .@WKOp@. jai
  -- filri'a lo nu zukte lo me'oi .'KOp'. kei je ke jai steci be lo
  -- tavla kumfa pe'a
  --
  -- .i la .varik. cu jinvi le du'u lo velski be lo me'oi .'KOp'. cu
  -- jai filri'a lo nu jimpe
  WK KOp |
  -- | ni'o la .varik. cu zu'edji tu'a lo su'u la'oi .@WKmn@. mapti
  -- vrici  .i ku'i la .varik. cu jinvi le du'u la'oi .@WKmn@. jai
  -- filri'a lo nu zukte lo me'oi .'KPNOp'. kei je ke jai steci be lo
  -- se me'oi .MXID. joi lo tavla kumfa pe'a joi lo namcu
  --
  -- .i la .varik. cu jinvi le du'u lo velski be lo me'oi .'KPNOp'. cu
  -- jai filri'a lo nu jimpe
  --
  -- .i la .varik. cu jinvi le du'u la'oi .WKmn. joi zo'e cu jai filri'a
  -- lo smimlu be tu'a la'oi .'map'.
  WKmn KPNOp KumfaId MXID Integer |
  -- | ni'o la .varik. cu zu'edji tu'a lo su'u la'oi .@WKm@. mapti
  -- vrici  .i ku'i la .varik. cu jinvi le du'u la'oi .@WKmn@. jai
  -- filri'a lo nu zukte lo me'oi .'KPNOp'. kei je ke jai steci be lo
  -- se me'oi .MXID. joi lo tavla kumfa pe'a
  --
  -- .i la .varik. cu jinvi le du'u lo velski be lo me'oi .'KPOp'. cu
  -- jai filri'a lo nu jimpe
  --
  -- .i la .varik. cu jinvi le du'u la'oi .WKm. joi zo'e cu jai filri'a
  -- lo smimlu be tu'a la'oi .'map'.
  WKm KPOp KumfaId MXID |
  -- | ni'o la .varik. cu zu'edji tu'a lo su'u la'oi .'WMNKumfaMap'.
  -- mapti vrici  .i ku'i la .varik. cu jinvi le du'u
  -- la'oi .'WMNKumfaMap'. jai filri'a lo nu zukte lo me'oi .'KPNOp'.
  -- kei je ke jai steci be lo se me'oi .MXID. joi lo namcu... joi lo
  -- su'o pa tavla kumfa pe'a... je ke mapti be tu'a lo
  -- me'oi .'KumfaPF'.
  --
  -- .i la .varik. cu jinvi le du'u lo velski be lo me'oi .'KPNOp'. cu
  -- jai filri'a lo nu jimpe
  WMNKumfaMap KPNOp KumfaPF MXID Integer |
  -- | ni'o la .varik. cu zu'edji tu'a lo su'u la'oi .'KPKumfaMap'.
  -- mapti vrici  .i ku'i la .varik. cu jinvi le du'u
  -- la'oi .'KPKumfaMap'. jai filri'a lo nu zukte lo me'oi .'KPOp'. kei
  -- je ke jai steci be lo se me'oi .MXID... joi lo su'o pa tavla kumfa
  -- pe'a... je ke mapti be tu'a lo me'oi .'KumfaPF'.
  --
  -- .i la .varik. cu jinvi le du'u lo velski be lo me'oi .'KPOp'. cu
  -- jai filri'a lo nu jimpe
  WPKumfaMap KPOp KumfaPF MXID
  deriving (Show, Eq, Read);

-- | ni'o sa'u ga ce'o ko'a goi la'o zoi. @exec t c@ .zoi. troci pe'a
-- tu'a lo se sinxa be la'oi .@c@. gi ga jonai ga je .indika lo du'u
-- fliba tu'a la'oi .@c@. gi rapli pe'a fa tu'a ko'a gi tolsti... je cu
-- cusku fi le me'oi .database. fe lo se du'u tolsti
exec :: TkrState -> CmaluOpP -> IO ();
exec t co = case sqlId co of {
  Nothing -> jm >>= \c -> exec t co {sqlId = Just c}
    where {
    jm :: IO String;
    jm = do {
      (detri :: Integer) <- floor . (* 10 ^ 9) . sds <$> getCurrentTime;
      cmene <- replicateM 12 $ randomRIO ('!', '~');
      cn <- SQL.open "mxadm.db";
      SQL.execute cn "INSERT INTO sezuhedji (cmene, velcki, [detri-co-tolsti]) VALUES ((?), (?), (?))" (fromJust $ sqlId co, _ :: String, detri);
      (v :: [[String]]) <- SQL.query cn "SELECT cmene FROM sezuhedji WHERE cmene = (?) AND [detri-co-tolsti] = (?)" (fromJust $ sqlId co, detri);
      if null v then jm else pure cmene;
    } where {
      sds = nominalDiffTimeToSeconds . utcTimeToPOSIXSeconds;
    }
  };
  Just sqlId' -> rapliP =<< case op co of {
    WK kop -> _;
    WKm kmop k m -> _;
    WKmn kmop k m n -> _;
    WMNKumfaMap kmnop kf m n ->
      let recurse k = exec t $ CmaluOpP {op = WKmn kmnop k m n, sqlId = Nothing} in
      mapM_ recurse (mKumfa kf) >> pure True;
    WPKumfaMap kmop kf m ->
      let recurse k = exec t $ CmaluOpP {op = WKm kmop k m, sqlId = Nothing} in
      mapM_ recurse (mKumfa kf) >> pure True;
  } where {
    -- \| ni'o la .varik. cu jinvi le du'u zo'oi .m. cmavlaka'i
    -- zo mapti
    mKumfa :: KumfaPF -> [KumfaId];
    mKumfa kf = filter (flip (kumfaPF kf) t) $ map kumfaId $ kumfa t;

    rapliP :: Bool -> IO ();
    rapliP = bool (pure ()) $ threadDelay (30 * 10 ^ 6) >> exec t co;

    jm :: IO ();
    jm = do {
      (detri :: Integer) <- floor . (* 10 ^ 9) . sds <$> getCurrentTime;
      cn <- SQL.open "mxadm.db";
      SQL.execute cn "INSERT INTO sezuhedji (cmene, velcki, [detri-co-tolsti]) VALUES ((?), (?), (?))" (fromJust $ sqlId co, _ :: String, detri);
      (v :: [[String]]) <- SQL.query cn "SELECT cmene FROM sezuhedji WHERE cmene = (?) AND [detri-co-tolsti] = (?)" (fromJust $ sqlId co, detri);
      if null v then jm else pure ();
    } where {
      sds = nominalDiffTimeToSeconds . utcTimeToPOSIXSeconds;
    };
  };
};

-- | ni'o sa'u la'o zoi. @wCninoSqlId x@ .zoi. jai rinka lo nu facki
-- ko'a goi lo cnino cmene be lo se sinxa be la'oi .@x@. ce'o cu jmina
-- pe'a lo jai .indika be tu'a la'oi .@x@... lu'u joi tu'a ko'a lo
-- me'oi .database. ce'o cu me'oi .'pure'. lo versiio be la'oi .@x@.
-- be'o poi ke'a jai .indika tu'a ko'a
wCninoSqlId :: TkrState -> CmaluOpP -> IO CmaluOpP;
wCninoSqlId t c = fmap c'f cunsoPe'a >>= \c' -> jSql c' >>= recurse' c'
  where {
    cunsoPe'a :: IO String;
    cunsoPe'a = replicateM 12 $ randomRIO ('!', '~');

    recurse' :: CmaluOpP -> Bool -> IO CmaluOpP;
    recurse' = flip $ bool (wCninoSqlId t) pure;

    -- \| TODO: .i xu sarcu
    jSql :: CmaluOpP -> IO Bool;
    jSql co = SQL.open "mxadm.db" >>= cpeduCmene >>= pure . null
      where {
        cpeduCmene :: SQL.Connection -> IO [[String]];
        cpeduCmene sc = SQL.query sc "SELECT cmene FROM sezuhedji WHERE cmene = (?)" [fromJust $ sqlId co];
    };

    c'f :: String -> CmaluOpP;
    c'f s = c {sqlId = Just s};
};
