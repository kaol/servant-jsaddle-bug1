{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE TypeOperators #-}

module Main where

import Data.Proxy
import Data.Text (Text)
import Language.Javascript.JSaddle
import qualified Language.Javascript.JSaddle.Wasm as Wasm
import Servant.API
import Servant.Client.JSaddle

type API = "asdfasdf.json" :> Get '[JSON] Text

foreign export javascript "hs_start" main :: IO ()

api = client (Proxy :: Proxy API)

-- Adjust as needed
runQuery = do
  runClientM api (mkClientEnv $ BaseUrl Http "localhost" 80 "")

main :: IO ()
main = do
  Wasm.run $ do
    out <- runQuery
    console <- eval ("console" :: Text)
    console # ("log" :: Text) $ [show out]
    pure ()
