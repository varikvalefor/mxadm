module PowerLevels where
import JicmuTypes (MXID);

data PowerLevels = PowerLevels {
  vlipaPrenu :: [(MXID, Int)]
} deriving (Show, Eq, Read);
