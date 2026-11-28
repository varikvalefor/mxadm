{-# LANGUAGE OverloadedStrings #-}

module Ticker where

import qualified Rooms as R;
import Rooms (Sync, ClientEventNoRoomId);

import Data.List;
import Data.Maybe;
import Control.Monad;
import Network.HTTP.Simple;

import Data.Aeson as A;

import Control.Concurrent;

import qualified Data.Text as T;
import qualified Data.Text.Internal.Lazy as T;

import qualified Data.ByteString.Lazy as BSL;
import qualified Data.ByteString.Lazy.UTF8 as BSL;

import qualified Data.ByteString.Char8 as B8;

import System.Random;



type FlibaC x = Either ErrorCode x;

type HttpDanfu = FlibaC (Response B8.ByteString);

type DanfuFancu a = Cfg a -> Msg -> HttpDanfu -> IO (Maybe (Cfg a));



data TFancu a = TFancu {
  mapti :: Msg -> Bool,
  cpedu :: Cfg a -> Msg -> String -> Request,
  pensiPeha :: Maybe (DanfuFancu a)
};

data ErrorCode = TolmaptiSync
               | NoAuth
               | NaCiksi String
               | HttpErr Integer
               deriving (Show, Eq, Read);

data Msg = Msg {
  evtId :: String,
  benji :: String,
  xbid :: String,
  body :: Maybe String
};

data Cfg a = Cfg {
  rejgauCfg :: Cfg a -> IO (),
  milsniduCoDenpa :: Int,
  homeserverUri :: String,
  accessToken :: String,
  filterId :: Maybe String,
  since :: Maybe String,
  fs :: [TFancu a],
  extra :: a
};



httpBS' :: Request -> IO HttpDanfu;
httpBS' r = print r >> fmap (\r -> f r $ getResponseStatusCode r) (httpBS r)
  where
  {
    f :: Response B8.ByteString -> Int -> HttpDanfu;
    f r c = if c `div` 100 /= 2 then Left $ HttpErr (fromIntegral c) else Right r;
  };

wAuth :: Cfg a -> Request -> Request;
wAuth c = addRequestHeader "Authorization" ckiku
  where
  {
    ckiku = B8.pack $ "Bearer " ++ accessToken c;
  };

httpBSc :: Cfg a -> Request -> IO HttpDanfu;
httpBSc c = httpBS' . wAuth c;

-- mx. endpoint
-- "the destination"
mxEndpoint :: Cfg a
           -> String
           -> B8.ByteString
           -> BSL.ByteString
           -> Query
           -> Maybe Request;
mxEndpoint c u r b k = fmap f $ parseRequest $ homeserverUri c ++ u
  where
  {
    f :: Request -> Request;
    f = wAuth c . setRequestQueryString k . setRequestMethod r . setRequestBodyLBS b;
  };



sGenturfahi :: Cfg a -> String -> FlibaC (Cfg a, [Msg]);
sGenturfahi c = maybe srera (Right . selbehi) . d
  where
  {
    d = A.decode . BSL.fromString;
  
    srera = Left TolmaptiSync;
  
    --selbehi :: Sync -> (Cfg a, [Msg]);
    selbehi s = (c' , concatMap (\(k,x) -> map (f k) $ e x) $ j s)
      where
      {
        j = R.join . R.rooms;
  
        e = R.events . R.timeline;
  
        f :: String -> ClientEventNoRoomId -> Msg;
        f k x = Msg {
          evtId = R.xxevent_id x,
          benji = R.xxsender x,
          xbid = k,
          body = R.body $ R.xxcontent x
        };
  
        c' = c {filterId = Just $ R.next_batch s};
      };
  };

sync :: Cfg a -> IO (FlibaC (Cfg a, [Msg]));
sync c = either Left (sGenturfahi c) <$> syncHttp
  where
  {
    syncHttp :: IO (FlibaC String);
    syncHttp = (maybe
                 (pure $ Left $ HttpErr 0)
                 (fmap (fmap $ B8.unpack . getResponseBody) . httpBS')
                 r)
      where
      {
        r :: Maybe Request;
        r = (mxEndpoint
              c
              ("_matrix/client/v3/sync")
              "GET"
              ""
              (catMaybes
                (let ksf k f = (k,) . Just . B8.pack <$> f c in
                 [ksf "since" since,
                 ksf "filter" filterId])));
      };
  };



doit :: Cfg a -> Msg -> IO (Maybe (Cfg a));
doit c m = case find (flip mapti m) $ fs c of
  Nothing -> pure Nothing
  Just x -> cunso >>= \xc -> httpBS' (cpedu x c m xc) >>= ef' (pensiPeha x) c
  where
  {
    cunso :: IO String;
    cunso = fmap (map $ f . pred) $ replicateM 32 $ randomRIO (1,26*2)
      where {
        f :: Int -> Char;
        f x = (!! x) $ ['A'..'Z'] ++ ['a'..'z'];
      };

    ef' :: Maybe (DanfuFancu a) -> Cfg a -> HttpDanfu -> IO (Maybe (Cfg a));
    ef' ef c = fromMaybe d ef c m
      where {
        d _ _ = either (\x -> print x >> pure Nothing) $ \_ -> pure Nothing;
      };
  };



ticker :: Cfg a -> IO ();
ticker c = sync c >>= either (\x -> print x >> ticker c) (uncurry lp)
  where
  {
    lp :: Cfg a -> [Msg] -> IO ();
    lp c' (x:xs) = doit c x >>= maybe (lp c' xs) (flip lp xs);
    lp c' [] = rejgauCfg c' c' >>
               threadDelay (milsniduCoDenpa c') >>
               ticker c';
  };
