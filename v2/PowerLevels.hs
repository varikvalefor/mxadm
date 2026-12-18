module PowerLevels where
import Control.Monad (join);
import JicmuTypes (MXID, KumfaId);
import TkrState (TkrState(..));

-- | ni'o sa'u ro da poi ke'a mapti je cu ctaipe la'oi .@PowerLevels@.
-- zo'u da sinxa lo me zoi zoi. m.room.power_levels .zoi. co'e pe
-- la'oi .Matrix.
data PowerLevels = PowerLevels {
  ban :: Int,
  invite :: Int,
  historical :: Int,
  kick :: Int,
  redact :: Int,
  users_default :: Int,
  events_default :: Int,
  vrici :: [(String, Int)],
  -- | ni'o ro da poi ke'a ctaipe la'oi .@PowerLevels@. zo'u ro de poi
  -- ke'a tavla kumfa pe'a je cu se mapti tu'a da zo'u ro cy. poi ke'a
  -- cmima lo me'oi .@mxid@. be da zo'u lo ve .orsi be da cu ni lo se
  -- me'oi .MXID. be lo te .orsi be da cu vlipa tu'a de
  --
  -- .i la'oi .@mxid@. mapti la'oi .users. pe lo me'oi .state. co'e
  mxid :: [(MXID, Int)]
} deriving (Show, Eq, Read);

-- | ni'o sa'u la'o zoi. @powerLevels_dbm t k@ .zoi. ni vlipa kei datni
-- be lo se judri be la'oi .@k@. be'o poi lo me'oi .database. cu jai
-- .indika tu'a ke'a je ku'i poi curmi lo nu lo proga cu me ko'a ningau
-- pe'a
powerLevels_dbm :: TkrState -> KumfaId -> IO PowerLevels;
powerLevels_dbm t k = uncurry scanPl <$> powerLevels_mx t k <*> plDb k
  where {
    scanPl :: PowerLevels -> Maybe Int -> [PowerLevels] -> PowerLevels;
    scanPl = flip $ foldl . cmbPl;

    plDb :: KumfaId -> IO [PowerLevels];
    plDb k = hierTrace (kumfaTreeRoot t) k >>= mapM plDb'
      where {
        -- \| TODO: .i xu la'oi .Maybe. jai sarcu
        plDb' :: KumfaId -> IO PowerLevels;
        plDb' = _;
    };
};

-- | ni'o sa'u la'o zoi. @cmbPl Nothing k1 k2@ .zoi. versiio pe'a
-- la'oi .@k1@. je cu ckaji le ka ro da poi ke'a me'oi .MXID. co'e pe
-- la'oi .@k1@. zo'u ga jonai ga je la'oi .@k1@. na jai .indika tu'a lo
-- me'oi .MXID. pe da gi zo'e pe da ge'u pe ce'u cu du zo'e pe ce'u ge'u
-- pe la'oi .@k1@. gi zo'e pe da ge'u pe ce'u cu du zo'e pe da ge'u pe
-- la'oi .@k2@.
-- .i sa'u la'o zoi. @cmbPl (Just x) k1 k2@ .zoi. versiio pe'a la'oi
-- .@k1@. je cu ckaji le ka ro da poi ke'a me'oi .MXID. co'e pe
-- la'oi .@k1@. zo'u ga jonai...
--
-- * ga je ga ja...
--
--   * la'oi .@k1@. na jai .indika tu'a lo me'oi .MXID. pe da gi
--   * lo ni vlipa pe da ge'u pe la'oi .@k1@ ja la'oi .@k2@. cu
--     dubjavmau la'oi .@x@. gi
--
-- * zo'e pe da ge'u pe ce'u cu du zo'e pe ce'u ge'u pe la'oi .@k1@. gi
--
-- zo'e pe da ge'u pe ce'u cu du zo'e pe da ge'u pe la'oi .@k2@.
cmbPl :: Maybe Int -> PowerLevels -> PowerLevels -> PowerLevels;
cmbPl pl k j = j {mxid = bv (filter nasebasti $ mxid k) $ mxid j}
  where {
    bv :: Eq a => [(a,b)] -> [(a,b)] -> [(a,b)];
    bv x z = x ++ filter (\i -> not $ fst i `elem` map fst x) z;

    nasebasti i = not (fst i `elem` map fst (mxid j)) || over9000
      where {
        over9000 = fmap (<= snd i) pl == Just True;
    };
};
-- \^ TODO: .i cadga fa lo nu mapti tu'a lo zbasu be lo tavla kumfa pe'a

-- | ni'o la'o zoi. @hierTrace k j@ .zoi. me'oi .'pure'. lo ckaji be ga
-- je xi no le ka ro da poi ke'a cmima ce'u zo'u ro de poi ke'a lamji se
-- lidne da tu'a ce'u zo'u da cmene lo me'oi .space. poi de cmima pe'a
-- ke'a gi xi no le ka ga jonai ga je ce'u kunti gi na'e facki tu'a
-- la'oi .@k@. lu'u ja tu'a la'oi .@k@. gi ga je la'oi .@k@. pa moi lo'i
-- cmima be ce'u gi la'oi .@j@. pa moi lo'i cmima be ce'u
hierTrace :: KumfaId -> KumfaId -> IO [KumfaId];
hierTrace = _;

-- | ni'o la'o zoi. @powerLevels_mx t k@ .zoi. .orsi ko'a xi no goi lo
-- ni vlipa kei co'e lo talvla kumfa pe'a je ke se judri be
-- la'oi .@k@... fi'o .indika tu'a lo te spuda be tu'a la'oi .@t@. bei
-- lo me'oi .Matrix. kibyse'u ge'u lo jai .indika be lo ni vlipa fa lo
-- jaspu pe la'oi .@t@.
powerLevels_mx :: TkrState -> KumfaId -> IO (PowerLevels, Maybe Int);
powerLevels_mx = _;
