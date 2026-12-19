module TkrState where
import JicmuTypes (Kumfa, KumfaId, Ticket);

-- | ni'o sa'u la'oi .@TkrState@. ctaipe lo me'oi .state. pe
-- la'oi .MXADM.
data TkrState = TkrState {
  runId :: String,
  tickets :: [Ticket],
  -- \^ TODO: .i xu mapti fa lo nu muvgau pe'a fi lo me'oi .database.
  kumfa :: [Kumfa],
  -- \^ TODO: .i xu mapti fa lo nu muvgau pe'a fi lo me'oi .database.
  kumfaTreeRoot :: String,
  -- \^ TODO: .i xu mapti fa lo nu muvgau pe'a fi lo me'oi .database.
  kumfaKlesi :: [(KumfaId, KumfaId)]
  -- \^ TODO: .i xu la'oi .Graph. zmadu fi le ka ce'u mapti ba'e le
  -- proga  .i xu banzuka le ka ce'u mapti kei lo nu jmina pe'a fi lo'i
  -- jai sarcu
  --
  -- \^ TODO: .i xu mapti fa lo nu muvgau pe'a fi lo me'oi .database.
} deriving (Show, Eq, Read);
