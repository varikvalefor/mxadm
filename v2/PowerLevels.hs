module PowerLevels where
import JicmuTypes (MXID);

data PowerLevels = PowerLevels {
  ban :: Int,
  invite :: Int,
  events_default :: Int,
  -- | ni'o ro da poi ke'a ctaipe la'oi .@PowerLevels@. zo'u ro de poi
  -- ke'a tavla kumfa pe'a je cu se mapti tu'a da zo'u ro cy. poi ke'a
  -- cmima lo me'oi .@mxid@. be da zo'u lo ve .orsi be da cu ni lo se
  -- me'oi .MXID. be lo te .orsi be da cu vlipa tu'a de
  mxid :: [(MXID, Int)]
} deriving (Show, Eq, Read);
