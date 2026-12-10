module JicmuTypes where

-- | ni'o la'oi .MXID. se ctaipe lo me'oi .MXID. no'u lo judri be lo
-- me'oi .Matrix. jaspu
type MXID = String;

-- | ni'o la'oi .NotciId. se ctaipe lo mu'oi glibau. event_id .glibau.
type NotciId = String;

-- | ni'o la'oi .KumfaId. se ctaipe lo judri be lo me'oi .Matrix. ke
-- tavla kumfa pe'a
type KumfaId = String;

data ErrorCode =
  -- | .i mapti lo su'u to'e banzuka lo ka ce'u me'oi .Matrix. vlipa
  NaCurmi |
  ErrGeneric String;

sequin :: IO [Maybe ErrorCode] -> IO (Maybe ErrorCode)
sequin = _;

-- | ni'o la'oi .Notci. se ctaipe lo notci je ke se benji be fu
-- la'oi .Matrix.
data Notci = Notci {
};

data Kumfa = Kumfa {
  kumfaId :: KumfaId
};

data TkrState = TkrState {
  kumfa :: [Kumfa],
  kumfaKlesi :: [(KumfaId, KumfaId)]
}
