{-# LANGUAGE OverloadedStrings #-}

module CmaluOp where

import Notci (
  Notci
  );
import Data.Bool (
  bool
  );
import JicmuTypes (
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
  replicateM,
  join
  );
import System.Random (
  randomRIO
  );
import Data.Function (
  (&)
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

-- | ni'o sa'u lo me'oi .@CmaluOpP@. cu vasru pe'a lo me'oi .'CmaluOpP'.
-- je cu zmadu fi le ka ce'u jai filri'a lo nu me'oi .database. morji
-- lo du'u ma kau co'e ja mulno
--
-- .i sa'u nai ru'e ro da poi ke'a ctaipe la'oi .@CmaluOpP@. zo'u ga je
-- lo me'oi .'op'. be da cu co'e ja sinxa lo jai se zu'edji gi ga jonai
-- ko'a goi lo me'oi .'sqlId'. be da cu du la'oi .'Nothing'. gi ga je
-- ko'a me'oi .'Just'. lo me'oi .database. ke co'e ja cmene be lo co'e
-- ja se sinxa be lo me'oi .'op'. be da
data CmaluOpP = CmaluOpP {
  -- | ni'o ga jonai ga je ko'a goi la'o zoi. @sqlId x@ .zoi. du la'oi
  -- .'Nothing'. gi mapti fa lo nu zbasu lo cnino je ke cmene be lo se
  -- sinxa be la'o zoi. @op x@ .zoi. gi ga je ko'a du
  -- la'o zoi. @'Just' (c,d)@ .zoi. gi ga je la'oi .@c@.
  -- me'oi .database. cmene lo se sinxa be la'o zoi. @op x@ .zoi. gi
  -- la'oi .@d@. detri zo'e ja lo nu ciksi tu'a la'oi .@x@. lo
  -- me'oi .database.
  --
  -- .i la .varik. cu jinvi le du'u lo cmene cu jai filri'a lo nu mapti
  -- ke na'e ke temci porsi ke'e zukte pe'a tu'a lo se ke co'e ja cpedu
  sqlId :: Maybe (String, Integer),
  op :: CmaluOp
} deriving (Show, Eq, Read);

-- | ni'o sa'u la'oi .KOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a mapti tu'a lo steci be lo se
-- me'oi .MXID... je poi lo su'o namcu cu co'e ja jai sarcu tu'a ke'a
data KPNOp =
  -- | ni'o la'oi .@SetPowerLevel@. jai rinka lo nu bixygau pe'a lo se
  -- me'oi .MXID. zo'e poi lo namcu cu ni ke'a vlipa tu'a lo tavla kumfa
  -- pe'a je ke se judri
  SetPowerLevel
  deriving (Show, Eq, Read);

-- | ni'o sa'u la'oi .KMOp. se ctaipe lo sinxa be lo rinka be tu'a lo
-- tavla kumfa pe'a be'o poi ke'a mapti tu'a lo steci be lo se
-- me'oi .MXID.
data KMOp =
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
-- .i la'oi .@CmaluOp@. frica la'o zoi. 'BardaOp.BardaOp' .zoi. ni'i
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
  WK KOp KumfaId |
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
  -- .i la .varik. cu jinvi le du'u lo velski be lo me'oi .'KMOp'. cu
  -- jai filri'a lo nu jimpe
  --
  -- .i la .varik. cu jinvi le du'u la'oi .WKm. joi zo'e cu jai filri'a
  -- lo smimlu be tu'a la'oi .'map'.
  WKm KMOp KumfaId MXID |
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
  -- la'oi .'KPKumfaMap'. jai filri'a lo nu zukte lo me'oi .'KMOp'. kei
  -- je ke jai steci be lo se me'oi .MXID... joi lo su'o pa tavla kumfa
  -- pe'a... je ke mapti be tu'a lo me'oi .'KumfaPF'.
  --
  -- .i la .varik. cu jinvi le du'u lo velski be lo me'oi .'KMOp'. cu
  -- jai filri'a lo nu jimpe
  WPKumfaMap KMOp KumfaPF MXID
  deriving (Show, Eq, Read);

-- | ni'o sa'u ga ce'o ko'a goi la'o zoi. @exec t c@ .zoi. troci pe'a
-- tu'a lo se sinxa be la'oi .@c@. tu'a lo jaspu pe la'oi .@t@. gi ga
-- jonai ga je .indika lo du'u fliba tu'a la'oi .@c@. gi rapli pe'a fa
-- tu'a ko'a gi tolsti... je cu cusku fi le me'oi .database. fe lo se
-- du'u tolsti
exec :: TkrState -> CmaluOpP -> IO ();
exec t co = case sqlId co of {
  Nothing -> jmOp (op co) >>= exec t;
  Just sqlId' -> rapliP =<< case op co of {
    WK kop k -> _;
    WKm kmop k m -> _;
    WKmn kmop k m n -> _;
    WMNKumfaMap kmnop kf m n ->
      let recurse k = exec t $ cn $ WKmn kmnop k m n in
      mapM_ recurse (mKumfa kf) >> pure True;
    WPKumfaMap kmop kf m ->
      let recurse k = exec t $ cn $ WKm kmop k m in
      mapM_ recurse (mKumfa kf) >> pure True;
  } where {
    -- \| ni'o la .varik. cu jinvi le du'u zo'oi .m. cmavlaka'i
    -- zo mapti
    mKumfa :: KumfaPF -> [KumfaId];
    mKumfa kf = filter (flip (kumfaPF kf) t) $ map kumfaId $ kumfa t;

    rapliP :: Bool -> IO ();
    rapliP = bool (pure ()) $ threadDelay (30 * 10 ^ 6) >> exec t co;

    cn :: CmaluOp -> CmaluOpP;
    cn x = CmaluOpP {op = x, sqlId = Nothing};
  };
};

-- | ni'o sa'u la'o zoi. @jmOp x@ .zoi. jai rinka ga ce'o lo nu
-- troci pe'a lo nu jmina pe'a lo jai .indika be tu'a la'oi .@x@. lo
-- me'oi .database. gi ga jonai ga je snada gi me'oi .pure. lo cmene be
-- fi lo me'oi .database. gi tu'a la'o zoi. @jmOp x@ .zoi.
jmOp :: CmaluOp -> IO CmaluOpP;
jmOp co = join $ troci <$> temci <*> cninoCmene <*> SQL.open "mxadm.db"
  where {
  temci :: IO Integer;
  temci = floor . (* 10 ^ 9) . sds <$> getCurrentTime
    where {
      sds = nominalDiffTimeToSeconds . utcTimeToPOSIXSeconds;
  };

  cninoCmene :: IO String;
  cninoCmene = replicateM 12 $ randomRIO ('!', '~');

  troci :: Integer -> String -> SQL.Connection -> IO CmaluOpP;
  troci detri cm cn = xuSnadaJmina >>= bool (jmOp co) (pure cnino)
  where {
    cnino = CmaluOpP {op = co, sqlId = Just (cm, detri)};

    xuSnadaJmina :: IO Bool;
    xuSnadaJmina = jmn >> fmap null maptis
      where {
        jmn = SQL.execute cn "INSERT INTO sezuhedji (cmene, velcki, [detri-co-tolsti]) VALUES ((?), (?), (?))" (cm, show co, detri);
        maptis :: IO [[String]];
        maptis = SQL.query cn "SELECT cmene FROM sezuhedji WHERE cmene = (?) AND [detri-co-tolsti] = (?)" (cm, detri);
      };
  };
};
