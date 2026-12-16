module PowerLevels where
import JicmuTypes (MXID);

data PowerLevels = PowerLevels {
  mxid :: [(MXID, Int)]
} deriving (Show, Eq, Read);
