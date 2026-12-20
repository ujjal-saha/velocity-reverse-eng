# Phase 1 Read-Only Static Triage Report

- **Generated (UTC):** 2026-12-17 10:03:34 UTC
- **Target Root:** `D:\challange`
- **Total Files Scanned:** 201
- **PE Binaries (.exe/.dll/.bin):** 14
- **Non-WebView2 Files:** 23
- **WebView2 User Data Files:** 178
- **PE Parser Used:** pefile 2024.8.26

## 1. Installed Static Analysis & Decompiler Tools

| Tool | Installed | Version / Status | Path |
|---|---|---|---|
| `python` | Yes | Python 3.14.7 | `C:\ProgramData\miniconda3\python.EXE` |
| `pefile` | Yes | 2024.8.26 | `C:\Users\ujjal\AppData\Roaming\Python\Python314\site-packages\pefile.py` |
| `dotnet` | Yes | 10.0.400 | `C:\Program Files\dotnet\dotnet.EXE` |
| `ilspycmd` | No | - | `NOT FOUND` |
| `ghidra` | No | - | `NOT FOUND` |
| `diec` | No | - | `NOT FOUND` |
| `objdump` | No | - | `NOT FOUND` |
| `strings` | No | - | `NOT FOUND` |

## 2. Complete File Inventory (All Files)

| Path | Size (bytes) | Type | Max Entropy | Packed (>7.0) | SHA-256 |
|---|---:|---|---:|---|---|
| `Velocity.7z` | 20,613,294 | 7z Archive | 7.9997 | YES | `f27865ff8f60776ebd4febc0d8528aa3530396d4e4534ebe2b4f765e047b05aa` |
| `Velocity/Microsoft.Web.WebView2.Core.dll` | 649,800 | .NET (x86) | 5.4074 | No | `2b999d1775004e98b32f281f4518f3952df650970748527ef5b54fa9979d6c9c` |
| `Velocity/Microsoft.Web.WebView2.Core.xml` | 579,713 | Text (xml) | 4.7394 | No | `d2e44139c2e8e30fecb99112516964143be130c58960a2c65cabc6a2a7c35ca0` |
| `Velocity/Microsoft.Web.WebView2.WinForms.dll` | 39,536 | .NET (x86) | 6.2773 | No | `08c7014d311979c3e37ea56ae8233f3bdf363013498b11b1c7ee2bcfb29cf08a` |
| `Velocity/Microsoft.Web.WebView2.WinForms.xml` | 41,870 | Text (xml) | 4.6924 | No | `96e468637ee3322db9851e38c0a3d7c32f0d11f60566b47ace2c91ec66179ac8` |
| `Velocity/Microsoft.Web.WebView2.Wpf.dll` | 83,016 | .NET (x86) | 6.2648 | No | `b6a200f3dfcf2cb6c3b6e6179da0590e01525b111e8f85b94c6060456102972f` |
| `Velocity/Microsoft.Web.WebView2.Wpf.xml` | 142,442 | Text (xml) | 4.7088 | No | `8932fe759bb7afd1e0de73682a9577d782048a68b252408e127cf767fc348be4` |
| `Velocity/Microsoft.Windows.SDK.NET.dll` | 24,877,600 | .NET (x86) | 6.2247 | No | `0ec371d93798852e36461c8adddbeadce0f963a04752f0b64e54fe19c1c834a7` |
| `Velocity/VelocityApi.dll` | 22,016 | .NET (x86) | 5.5093 | No | `9945bf0b137c9f60e4fdd18e8d77b1e7c874936d6993d9e29b70820ba39a607c` |
| `Velocity/VelocityApi.pdb` | 16,080 | PDB Symbols | 6.2822 | No | `66b9a07080e7024268a2139c4d97a683f54d9cad4935cecb8edaa22f58305b70` |
| `Velocity/VelocityLite.deps.json` | 4,383 | Text (json) | 4.7246 | No | `e28716662c6aa158eecf9dcb2171990abe0fb62e847c8949d11b181e0c9a3dd3` |
| `Velocity/VelocityLite.dll` | 19,463,168 | .NET (x86) | 7.8596 | YES | `3867a2b72d32cf68210086edf0c94305578c3dbadbeb3f2bdabb3f79888bd9f7` |
| `Velocity/VelocityLite.exe` | 238,080 | Native PE (x64) | 6.3655 | No | `c4c0b8e1593bc5481521cecfce00b953e3ee6d7323b98e7ddf2e8c90a78ce545` |
| `Velocity/VelocityLite.pdb` | 53,380 | PDB Symbols | 5.5161 | No | `3b46654c9ca149d72163936380c307a6e2a1790abf3a930706228bc2ec1b61f7` |
| `Velocity/VelocityLite.runtimeconfig.json` | 519 | Text (json) | 4.8062 | No | `96bc2946dff8790400d652ec7f8de7bb043e954980d59470c112788b68a1fbd3` |
| `Velocity/WinRT.Runtime.dll` | 528,944 | .NET (x86) | 6.0090 | No | `bcf3a14e8712a90837fc5c0d8c8a24696af2bd7f74e9767597ec81ededfb23db` |
| `Velocity/XamlAnimatedGif.dll` | 100,352 | .NET (x86) | 6.1059 | No | `557f3e03f38beeae6e2c6c554afe6c7a763843f3571e7ba4afce75dc70a182a9` |
| `Velocity/Bin/Decompiler.exe` | 11,264 | Native PE (x64) | 5.4563 | No | `8424366adc15ddc7556b69cde78b32961eb37add186db364623c368fd0ec3202` |
| `Velocity/Bin/current_version.txt` | 5 | Text (txt) | 1.9219 | No | `b4767a7b3482b4c3053c2543d24af0e9cf2443c21f235eeaf63a220b55006176` |
| `Velocity/Bin/erto3e4rortoergn.exe` | 11,442,704 | Native PE (x64) | 7.9788 | YES | `156aaadca19127d47ace5b91d8e852205254e4a91e3657f66f8e90d47752ecff` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Breadcrumbs` | 1,185 | Text | 4.9312 | No | `ca916cd6ea1b808e45412bb6cf434abdd8075e3929511c1bb6bffe910fee93bf` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/CrashpadMetrics-active.pma` | 16,384 | Binary (pma) | 0.3829 | No | `1ca7e909fecc7307f09d87b49097519755a61b3bec7bf5263bde1186cd905316` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Last Version` | 13 | Text | 2.6612 | No | `914453d6cc0381b316b93279a67b94d22ff021b2d96e4bf223e215440149e2e1` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Local State` | 12,608 | Text | 5.9580 | No | `264eaa5349d759482f4f06134b26d6afd707efdbb6044725964772eee7bb4a55` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Variations` | 85 | Text | 4.3488 | No | `b26da4f8c7e283aa74386da0229d66af14a37986b8ca828e054fc932f68dd557` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/VariationsRuntimeSeedV2` | 329 | Binary (noext) | 7.2554 | YES | `0c8364a956b65f6cd3020405033be49b1609679b3331bf2c822bad4b006e5f7f` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/VariationsSafeSeedV2` | 11 | Binary (noext) | 3.0272 | No | `b4cc4174735c28360b9081be3c3d0552d8a4b3cdb54431ac00ed0d622bab6296` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/VariationsSeedV2` | 1,383 | Binary (noext) | 7.8407 | YES | `8b929f7621eeeae6a7df52d02784902c493a7f1095eeb043b2c1bc7fbd477d7b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/BrowserMetrics/BrowserMetrics-6B23B0BA-3DB0.pma` | 1,310,720 | Binary (pma) | 2.0299 | No | `95017bf7310a079937c67616a64d03d245aa4f1292db25e0f149958a6cf35d26` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Crashpad/metadata` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Crashpad/settings.dat` | 288 | Binary (dat) | 3.3316 | No | `4fc0c0be0587f1c5e70438368bb2dd32de8da2c1daa4c0aad15bff4dc3b21612` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Crashpad/throttle_store.dat` | 20 | Text | 3.6219 | No | `41c91a9c93d76295746a149dce7ebb3b9ee2cb551d84365fff108e59a61cc304` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/BookmarkMergedSurfaceOrdering` | 6 | Text | 1.9183 | No | `4489f9e3e454748b3521eb214e0a5694d562cff3d9ff511cb456953c8f534c00` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DIPS` | 28,672 | SQLite DB | 0.3711 | No | `6f02d37484f170fdbacf40dc973a8825b23396dbc1ddbe22268e6576fb56abc3` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/ExtensionActivityEdge` | 32,768 | SQLite DB | 0.3829 | No | `5a15cf72e85214dd2c5b5a116a2249bab43002685e07a8ca2b6feba041d1fdf4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/ExtensionActivityEdge-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Favicons` | 20,480 | SQLite DB | 0.7131 | No | `9317a4120de3d7fbb1c3692a784ac61cd046d78351706f38b98b4966a721e8ad` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Favicons-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/History` | 258,048 | SQLite DB | 0.5661 | No | `1957ab6ea00224372acc1c8bd073c67a9b40dbb11c6b9250c00ba7d8ae9e3d3f` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/History-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Login Data` | 43,008 | SQLite DB | 0.9213 | No | `d90af34561f765a9dda40b764d6fa85f554e984851beee1da9c3440e7c4d5fbb` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Login Data For Account` | 43,008 | SQLite DB | 0.9213 | No | `d90af34561f765a9dda40b764d6fa85f554e984851beee1da9c3440e7c4d5fbb` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Login Data For Account-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Login Data-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network Action Predictor` | 53,248 | SQLite DB | 0.3934 | No | `45512641ac2f33b477eeb31ad86175dc3e125dec88f1db831764e35d5fa8af9b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network Action Predictor-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Preferences` | 4,746 | Text | 5.0775 | No | `9f2724f8c62d3530d2d244485610b7b3521a207e6b09f7c6739e5088f9a7b34b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Preferences.bak` | 4,746 | Text | 5.0775 | No | `9f2724f8c62d3530d2d244485610b7b3521a207e6b09f7c6739e5088f9a7b34b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/README` | 182 | Text | 4.2629 | No | `a0c9abae18599f0a65fc654ad36251f6330794bea66b718a09d8b297f3e38e87` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Secure Preferences` | 11,511 | Text | 5.8024 | No | `a7e5e619a7de56f611ed989067462c2d79f616467a4900127d2b57ac2283c038` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/ServerCertificate` | 20,480 | SQLite DB | 0.3250 | No | `bc9f245118d71ee193fb657cdfada3462ab90750761fc45101a0de13fec604a2` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/ServerCertificate-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Top Sites` | 20,480 | SQLite DB | 0.3528 | No | `3e61db2369a2522514bd4b51d38c1a663671ee61093f56bd8a288d0112cc102a` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Top Sites-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Vpn Tokens` | 28,672 | SQLite DB | 0.3105 | No | `419f07eb62b3a34e7afc9ff6c87f731fa382fc7e1abc6b7d296d4f36e6e1b07a` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Vpn Tokens-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Web Data` | 227,328 | SQLite DB | 0.8888 | No | `45fb01b9b37c7e6255f47e90c0c9e6443a1dc26efd509e236b65c56e097266ae` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Web Data-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/declarative_performance_observer.db` | 32,768 | SQLite DB | 0.4322 | No | `5acd4d739143fee3e37c87af22f0a06d720f93a1432fc9f131b6da59f9d10a36` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/declarative_performance_observer.db-journal` | 0 | Binary (db-journal) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/favorites_diagnostic.log` | 861 | Text (log) | 5.3533 | No | `01c0556ec07e9961206c298cecc89806b5a7bdd1c6b120b056d64dd5044768e4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/settings_diagnostic.log` | 17,910 | Text (log) | 5.0706 | No | `75499911eadc9ec9826e974f14c1d5b0f8daf09a4b19a9764964a479956eee0e` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/AutofillAiModelCache/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/AutofillAiModelCache/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/AutofillStrikeDatabase/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/AutofillStrikeDatabase/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/BudgetDatabase/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/BudgetDatabase/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/Cache_Data/data_0` | 45,056 | Binary (noext) | 0.0281 | No | `baa3c5e27d52bdb997d8196b1a866ef6b668491fc246e9a6e9a4385cc45e2dbf` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/Cache_Data/data_1` | 270,336 | Binary (noext) | 0.0236 | No | `916ad98ae85f5e0a1e4873a0385391f4f057d62bfd8337048e5631d433f11a47` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/Cache_Data/data_2` | 1,056,768 | Binary (noext) | 0.0518 | No | `96c475b4c294c88e703e10ae674d1b0fb0f42debdd65484a6d5c282b13d1aca9` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/Cache_Data/data_3` | 4,202,496 | Binary (noext) | 0.0796 | No | `ceef3bdc08d3289b4a2c23db8bb3b469a9d9a4dc32c5d63050460487b5eba972` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/Cache_Data/f_000001` | 30,875 | Binary (noext) | 7.9905 | YES | `f4a93cf3834c5f3bbbab2ba619425fb1415050a847f5bc12cd6b0bab5e68074e` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/Cache_Data/f_000002` | 272,813 | Binary (noext) | 7.9975 | YES | `551547bb904eb5b07e4ec5e703959dc369ab0e3b84b805046ac60ba577a5f308` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/Cache_Data/index` | 524,656 | Binary (noext) | 0.0012 | No | `a0eba9d761094f47ca86b0cafbf4178888c6a6c2241560d447eef218460e1610` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/No_Vary_Search/journal.baj` | 4 | Binary (baj) | 2.0000 | No | `9c169428d852e25bd59b27652ed533d2a1f09f96e4c329fa5e06f47e16731543` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Cache/No_Vary_Search/snapshot.baf` | 20 | Binary (baf) | 1.9166 | No | `0c2dd377ed0cc66161e9db8f89f7d8bcb3ad8c06c4a054bdcba214ab05f58c9a` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/ClientCertificates/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/ClientCertificates/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Code Cache/js/index` | 24 | Binary (noext) | 2.1432 | No | `fbcfe23a2ecb82b7100c50811691dde0a33aa3da8d176be9882a9db485dc0f2d` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Code Cache/js/index-dir/the-real-index` | 48 | Binary (noext) | 2.9972 | No | `0b0c14406d5915e1c0cd8c38043d73b2467468639179f187ddff9f57c4c2905b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Code Cache/wasm/index` | 24 | Binary (noext) | 2.1432 | No | `fbcfe23a2ecb82b7100c50811691dde0a33aa3da8d176be9882a9db485dc0f2d` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Code Cache/wasm/index-dir/the-real-index` | 48 | Binary (noext) | 2.9556 | No | `53b93a45dcdc26d303e42dfb14b616b72e82da5834b3b0831a04019766e2d052` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnGraphiteCache/data_0` | 8,192 | Binary (noext) | 0.0106 | No | `d6a5fe39cd672781b256e0e3102f7022635f1d4bb7cfcc90a80fffe4d0f3877e` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnGraphiteCache/data_1` | 270,336 | Binary (noext) | 0.0012 | No | `b1e963d702392fb7224786e7d56d43973e9b9efd1b89c17814d7c558ffc0cdec` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnGraphiteCache/data_2` | 8,192 | Binary (noext) | 0.0119 | No | `ec1702806f4cc7c42a82fc2b38e89835fde7c64bb32060e0823c9077ca92efb7` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnGraphiteCache/data_3` | 8,192 | Binary (noext) | 0.0123 | No | `e09f42c398d688dce168570291f1f92d079987deda3099a34adb9e8c0522b30c` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnGraphiteCache/index` | 262,512 | Binary (noext) | 0.0012 | No | `928b3097f83d56f792195fab331650196cba1ec7d4d0d9a3ca4ba334d8aaa581` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnWebGPUCache/data_0` | 8,192 | Binary (noext) | 0.0106 | No | `d6a5fe39cd672781b256e0e3102f7022635f1d4bb7cfcc90a80fffe4d0f3877e` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnWebGPUCache/data_1` | 270,336 | Binary (noext) | 0.0012 | No | `b1e963d702392fb7224786e7d56d43973e9b9efd1b89c17814d7c558ffc0cdec` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnWebGPUCache/data_2` | 8,192 | Binary (noext) | 0.0119 | No | `ec1702806f4cc7c42a82fc2b38e89835fde7c64bb32060e0823c9077ca92efb7` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnWebGPUCache/data_3` | 8,192 | Binary (noext) | 0.0123 | No | `e09f42c398d688dce168570291f1f92d079987deda3099a34adb9e8c0522b30c` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/DawnWebGPUCache/index` | 262,512 | Binary (noext) | 0.0011 | No | `fc66d9b729079517bfaf962bc8bd3755eb95f46274287af483c8127730a18887` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/EdgeSessions/SessionRestoreLog` | 333 | Text | 4.9495 | No | `a912154275e21ee881ccf76493161796f051420919aeff1bdf033c472f3dbfb1` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Rules/000003.log` | 38 | Text (log) | 1.8785 | No | `1c43a1bda1e458863c46dfae7fb43bfb3e27802169f37320399b1dd799a819ac` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Rules/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Rules/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Rules/LOG` | 289 | Text | 5.1767 | No | `3eda8287083ada8d71eb653c82f6f9e7fa79f7ff4791e29b567bf3bb2e307e2e` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Rules/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Scripts/000003.log` | 38 | Text (log) | 1.8785 | No | `1c43a1bda1e458863c46dfae7fb43bfb3e27802169f37320399b1dd799a819ac` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Scripts/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Scripts/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Scripts/LOG` | 293 | Text | 5.2214 | No | `b8b620ed22ca01643c5c6de8d4e73169a6bd52eb3f622d8b0f6353bbc75e3188` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension Scripts/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension State/000003.log` | 76 | Text (log) | 1.8785 | No | `cc5dacf370f324b77b50dddf5d995fd3c7b7a587cb2f55ac9f24c929d0cd531a` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension State/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension State/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension State/LOG` | 287 | Text | 5.1673 | No | `40705caecf806203629b566fc79bdec51c2fa12b1088b9cb74b9cb80aae27a1b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Extension State/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Feature Engagement Tracker/AvailabilityDB/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Feature Engagement Tracker/AvailabilityDB/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Feature Engagement Tracker/EventDB/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Feature Engagement Tracker/EventDB/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/GPUCache/data_0` | 8,192 | Binary (noext) | 0.0106 | No | `d6a5fe39cd672781b256e0e3102f7022635f1d4bb7cfcc90a80fffe4d0f3877e` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/GPUCache/data_1` | 270,336 | Binary (noext) | 0.0012 | No | `b1e963d702392fb7224786e7d56d43973e9b9efd1b89c17814d7c558ffc0cdec` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/GPUCache/data_2` | 8,192 | Binary (noext) | 0.0119 | No | `ec1702806f4cc7c42a82fc2b38e89835fde7c64bb32060e0823c9077ca92efb7` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/GPUCache/data_3` | 8,192 | Binary (noext) | 0.0123 | No | `e09f42c398d688dce168570291f1f92d079987deda3099a34adb9e8c0522b30c` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/GPUCache/index` | 262,512 | Binary (noext) | 0.0012 | No | `a3776158612156aff00d82d7dbed76c44411e2781ef8b8b2bd618f2cf0e8ea73` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Local Storage/leveldb/000003.log` | 30 | Text (log) | 3.2514 | No | `8bd2ea70a0b70c91de138a5b87c7936c6a6fa7c4275c54b97f4ef0ccc5b79bb4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Local Storage/leveldb/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Local Storage/leveldb/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Local Storage/leveldb/LOG` | 301 | Text | 5.2189 | No | `12149b4a8282fb97134cafc95e1e62cb22c680c84031ac0f12e2d08c01129300` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Local Storage/leveldb/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Cookies` | 20,480 | SQLite DB | 0.7139 | No | `21830f4f90010d9a5b8915feb641d2300d870443432f00f861a7290a127e9e8c` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Cookies-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Device Bound Sessions` | 20,480 | SQLite DB | 0.3116 | No | `674c46b6a8d7e500aece0ea9cffd76702e96b2626a98af493be09bed195122df` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Device Bound Sessions-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Network Persistent State` | 572 | Text | 5.0883 | No | `0c217f275c611904ffeb813b0a2e0f3e3a9c9e2737c8f729b304ca0225aa9060` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/NetworkDataMigrated` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Reporting and NEL` | 36,864 | SQLite DB | 0.5560 | No | `7e9ee7e0199599881e86d65c2721bb76e1e1843b4908df45e84eaa8af9fc602d` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Reporting and NEL-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/SCT Auditing Pending Reports` | 2 | Text | 1.0000 | No | `4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Sdch Dictionaries` | 40 | Text | 4.1276 | No | `6028bd681dbf11a0a58dde8a0cd884115c04caa59d080ba51bde1b086ce0079d` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/TransportSecurity` | 354 | Text | 5.4578 | No | `750034d59be06ce661fb28d86bca42c13e859588f367439083a008bf9c046f56` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Trust Tokens` | 36,864 | SQLite DB | 0.3653 | No | `e0c184149738cf7275ab0bf33005719f786fbe0b9585a5b261b801c468f1cfb4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Network/Trust Tokens-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/PersistentOriginTrials/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/PersistentOriginTrials/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Session Storage/000003.log` | 30 | Text (log) | 3.2514 | No | `ace9875fef7e1426d3590993377bc2e4af93c1c323a00266cdca240e91c0c82a` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Session Storage/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Session Storage/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Session Storage/LOG` | 289 | Text | 5.1990 | No | `b0d22563d45a75b765ae61eb48ffd7e30382c80f4a2b8f2da284dd26c63caba4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Session Storage/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Shared Dictionary/db` | 45,056 | SQLite DB | 0.4294 | No | `b70cde273375df155f9a80446b4c3d98898f9957a1264d3b3ce2726037a5ed06` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Shared Dictionary/db-journal` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Shared Dictionary/cache/index` | 24 | Binary (noext) | 2.1432 | No | `fbcfe23a2ecb82b7100c50811691dde0a33aa3da8d176be9882a9db485dc0f2d` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Shared Dictionary/cache/index-dir/the-real-index` | 48 | Binary (noext) | 2.9972 | No | `1e20cc39cbee8951d1198bccef36ebc56911d4a4a4491aa209871b62efa0b5b3` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Site Characteristics Database/000003.log` | 40 | Text (log) | 3.4737 | No | `f096bc366a931fba656bdcd77b24af15a5f29fc53281a727c79f82c608ecfab8` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Site Characteristics Database/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Site Characteristics Database/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Site Characteristics Database/LOG` | 317 | Text | 5.1524 | No | `2185b4d8dfc2fe4af40cb49dc6818c993697e626de2354bb0deefb7230177ea8` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Site Characteristics Database/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Sync Data/LevelDB/000003.log` | 103 | Text (log) | 3.3895 | No | `58ed9383357a5e68d310b348c7445cb816eea2654f0380d464821f7e42b76694` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Sync Data/LevelDB/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Sync Data/LevelDB/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Sync Data/LevelDB/LOG` | 293 | Text | 5.2050 | No | `a8a017b71295edfd60a5c85dbe8c66a2629c2dc1269966677ebbca18e7fc0f8d` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/Sync Data/LevelDB/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/commerce_subscription_db/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/commerce_subscription_db/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/discount_infos_db/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/discount_infos_db/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/discounts_db/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/discounts_db/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/optimization_guide_hint_cache_store/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/optimization_guide_hint_cache_store/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/parcel_tracking_db/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/parcel_tracking_db/LOG` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/000003.log` | 5,908 | Text (log) | 5.3959 | No | `14921c901ffdc6090cbd28768b1a9daeb1e04a1433ac7033eafd981021f37299` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/LOG` | 289 | Text | 5.2745 | No | `b118bd89c37783865575fdc6fea9db4d471caa2acc183bf445ea4246fd433b76` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/metadata/000003.log` | 818 | Text (log) | 3.9976 | No | `254c5c414469510319e66f71ef4d5231947500a4ef741f438b0e06ea31d87e9b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/metadata/CURRENT` | 16 | Text | 3.2744 | No | `0f1bad70c7bd1e0a69562853ec529355462fcd0423263a3d39d6d0d70b780443` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/metadata/LOCK` | 0 | Binary (noext) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/metadata/LOG` | 307 | Text | 5.2492 | No | `d74472c0862fbe039ecedda48b2804be912bdbed47ceba59cb70e8c6d20a07cd` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/Default/shared_proto_db/metadata/MANIFEST-000001` | 41 | Binary (noext) | 4.7050 | No | `f9d31b278e215eb0d0e9cd709edfa037e828f36214ab7906f612160fead4b2b4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GPUPersistentCache/DawnGraphiteCache/PKM2JGGGV2EYZOLY3KK23VB7V5RD7YCD/cache.db` | 0 | Binary (db) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GPUPersistentCache/DawnGraphiteCache/PKM2JGGGV2EYZOLY3KK23VB7V5RD7YCD/cache.db-wal` | 0 | Binary (db-wal) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GPUPersistentCache/DawnGraphiteCache/PKM2JGGGV2EYZOLY3KK23VB7V5RD7YCD/cache.journal` | 0 | Binary (journal) | 0.0000 | No | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GrShaderCache/data_0` | 45,056 | Binary (noext) | 0.0819 | No | `fad5dccd1db9ce8b36fa23b41e5a98c3e62ec0b2a3b1729674181f0f84cf82b8` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GrShaderCache/data_1` | 270,336 | Binary (noext) | 0.1363 | No | `63a21fc09c1c134b1eee79405bd4dd8c0b9260fc79d859376706db3ddbe7e2d5` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GrShaderCache/data_2` | 8,192 | Binary (noext) | 0.0119 | No | `ec1702806f4cc7c42a82fc2b38e89835fde7c64bb32060e0823c9077ca92efb7` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GrShaderCache/data_3` | 4,202,496 | Binary (noext) | 0.1400 | No | `3743d6d3b0efc0c4d21189128b7f0afa196109a3ad18f8925f579bde8d5f9018` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GrShaderCache/f_000001` | 17,768 | Binary (noext) | 4.6183 | No | `fe1323b5b0968c8e993fc8e7bae0f5ae5f27cdab2a904dc657c29316581e72c6` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/GrShaderCache/index` | 262,512 | Binary (noext) | 0.0036 | No | `33260343190a38fbd5e486355d17d06774f8a24c5b9ba25ffff27a32ec90bb2a` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/ShaderCache/data_0` | 8,192 | Binary (noext) | 0.0106 | No | `d6a5fe39cd672781b256e0e3102f7022635f1d4bb7cfcc90a80fffe4d0f3877e` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/ShaderCache/data_1` | 270,336 | Binary (noext) | 0.0012 | No | `b1e963d702392fb7224786e7d56d43973e9b9efd1b89c17814d7c558ffc0cdec` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/ShaderCache/data_2` | 8,192 | Binary (noext) | 0.0119 | No | `ec1702806f4cc7c42a82fc2b38e89835fde7c64bb32060e0823c9077ca92efb7` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/ShaderCache/data_3` | 8,192 | Binary (noext) | 0.0123 | No | `e09f42c398d688dce168570291f1f92d079987deda3099a34adb9e8c0522b30c` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/ShaderCache/index` | 262,512 | Binary (noext) | 0.0012 | No | `60829a28cf168e242c1d9ae6281409c18072b751b91eb49bf87bd8abb9935cc9` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/SmartScreen/RemoteData/customSettings` | 47 | Text | 4.3818 | No | `d8d672f953e823063955bd9981532fc3453800c2e74c0cc3653d091088abd3b3` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/SmartScreen/RemoteData/customSettings_F95BA787499AB4FA9EFFF472CE383A14` | 35 | Text | 4.0144 | No | `2bae8302f9bd2d87ae26acf692663df1639b8e2068157451da4773bd8bd30a2b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/SmartScreen/RemoteData/edgeSettings` | 18 | Text | 3.5724 | No | `42ccb5159b168dbe5d5ddf026e5f7ed3dbf50873cfe47c7c3ef0677bb07b90d4` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/SmartScreen/RemoteData/edgeSettings_2.0-0` | 3,552 | Text | 4.4674 | No | `e6beb5ac43dfa3e05ca3c40c4e5de7d763e2e0580203ad9034c6f0527ac0e45b` |
| `Velocity/VelocityLite.exe.WebView2/EBWebView/component_crx_cache/metadata.json` | 13 | Text (json) | 2.9312 | No | `2771d13c637c267132afff9db67537bef95708534b79ae8d954254c4e64e4e0f` |
| `Velocity/runtimes/win-arm64/native/WebView2Loader.dll` | 145,984 | Native PE (ARM64) | 6.3851 | No | `df5816669f5123595c475d97929240d7d0e04f0bdc7dbe18af1dda42348b73a6` |
| `Velocity/runtimes/win-x64/native/WebView2Loader.dll` | 160,320 | Native PE (x64) | 6.4785 | No | `8427b1fc58ec707813e5c0a51eb5d69397bb333250a7b891be4d3b123f1e0f1c` |
| `Velocity/runtimes/win-x86/native/WebView2Loader.dll` | 120,904 | Native PE (x86) | 6.6241 | No | `44ab92c2246ebfb5f98aa5726626fb44beb61543f2ef1803338af9fd295e63f0` |

## 3. Non-Binary Config, Script, and Text Files

### `Velocity/Microsoft.Web.WebView2.Core.xml` (579,713 bytes)
- **SHA-256:** `d2e44139c2e8e30fecb99112516964143be130c58960a2c65cabc6a2a7c35ca0`
- **URLs found (104):** `http://*.example.com:80`, `http://appassets.example/grill.png`, `http://appassets.example/run.css`, `http://appassets.example/winrt_test.txt`, `http://appassets.example/wv2.png`, `https://*.example.com`, `https://aka.ms/DevToolsProtocolDocs`, `https://aka.ms/RunChromiumWithFlags`, `https://appassets.example/index.html`, `https://appassets.example/my-local-file.html`, `https://chromedevtools.github.io/devtools-protocol/tot/Target`, `https://contoso.com/a/b/c`, `https://contoso.com/example`, `https://contoso.com/path/?example`, `https://contoso.com/path/?query#example`, `https://datatracker.ietf.org/doc/html/rfc5646`, `https://dev.w3.org/html5/spec-LC/urls.html`, `https://developer.microsoft.com/fluentui#/`, `https://developer.mozilla.org/docs/Glossary/Origin`, `https://developer.mozilla.org/docs/Mozilla/Add-ons/WebExtensions`, `https://developer.mozilla.org/docs/Mozilla/Add-ons/WebExtensions/API/runtime/id`, `https://developer.mozilla.org/docs/Mozilla/Add-ons/WebExtensions/manifest.json/name`, `https://developer.mozilla.org/docs/Web/API/File`, `https://developer.mozilla.org/docs/Web/API/FileSystemDirectoryHandle`, `https://developer.mozilla.org/docs/Web/API/FileSystemDirectoryHandle#instance_methods`
- *(Large text/XML documentation file: 579,713 bytes — full dump omitted; URLs scanned above.)*

### `Velocity/Microsoft.Web.WebView2.WinForms.xml` (41,870 bytes)
- **SHA-256:** `96e468637ee3322db9851e38c0a3d7c32f0d11f60566b47ace2c91ec66179ac8`
- **URLs found (1):** `https://aka.ms/webview2`
- *(Large text/XML documentation file: 41,870 bytes — full dump omitted; URLs scanned above.)*

### `Velocity/Microsoft.Web.WebView2.Wpf.xml` (142,442 bytes)
- **SHA-256:** `8932fe759bb7afd1e0de73682a9577d782048a68b252408e127cf767fc348be4`
- **URLs found (3):** `https://aka.ms/webview2`, `https://learn.microsoft.com/en-us/dotnet/api/system.windows.frameworkelement.defaultstylekey?view=netframework-4.8.1`, `https://stackoverflow.com/q/4230698`
- *(Large text/XML documentation file: 142,442 bytes — full dump omitted; URLs scanned above.)*

### `Velocity/VelocityLite.deps.json` (4,383 bytes)
- **SHA-256:** `e28716662c6aa158eecf9dcb2171990abe0fb62e847c8949d11b181e0c9a3dd3`
```json
{
  "runtimeTarget": {
    "name": ".NETCoreApp,Version=v10.0",
    "signature": ""
  },
  "compilationOptions": {},
  "targets": {
    ".NETCoreApp,Version=v10.0": {
      "VelocityLite/1.0.0": {
        "dependencies": {
          "Microsoft.Web.WebView2": "1.0.3650.58",
          "XamlAnimatedGif": "2.3.1",
          "Microsoft.Web.WebView2.Core": "1.0.3650.58",
          "Microsoft.Web.WebView2.WinForms": "1.0.3650.58",
          "Microsoft.Web.WebView2.Wpf": "1.0.3650.58",
          "VelocityApi": "1.0.0.0",
          "runtimepack.Microsoft.Windows.SDK.NET.Ref": "10.0.19041.57"
        },
        "runtime": {
          "VelocityLite.dll": {}
        }
      },
      "runtimepack.Microsoft.Windows.SDK.NET.Ref/10.0.19041.57": {
        "runtime": {
          "Microsoft.Windows.SDK.NET.dll": {
            "assemblyVersion": "10.0.19041.38",
            "fileVersion": "10.0.19041.55"
          },
          "WinRT.Runtime.dll": {
            "assemblyVersion": "2.2.0.0",
            "fileVersion": "2.2.0.48161"
          }
        }
      },
      "Microsoft.Web.WebView2/1.0.3650.58": {
        "runtimeTargets": {
          "runtimes/win-arm64/native/WebView2Loader.dll": {
            "rid": "win-arm64",
            "assetType": "native",
            "fileVersion": "1.0.3650.58"
          },
          "runtimes/win-x64/native/WebView2Loader.dll": {
            "rid": "win-x64",
            "assetType": "native",
            "fileVersion": "1.0.3650.58"
          },
          "runtimes/win-x86/native/WebView2Loader.dll": {
            "rid": "win-x86",
            "assetType": "native",
            "fileVersion": "1.0.3650.58"
          }
        }
      },
      "XamlAnimatedGif/2.3.1": {
        "runtime": {
          "lib/net5.0-windows7.0/XamlAnimatedGif.dll": {
            "assemblyVersion": "2.0.0.0",
            "fileVersion": "2.3.1.0"
          }
        }
      },
      "Microsoft.Web.WebView2.Core/1.0.3650.58": {
        "runtime": {
          "Microsoft.Web.WebView2.Core.dll": {
            "assemblyVersion": "1.0.3650.58",
            "fileVersion": "1.0.3650.58"
          }
        }
      },
      "Microsoft.Web.WebView2.WinForms/1.0.3650.58": {
        "runtime": {
          "Microsoft.Web.WebView2.WinForms.dll": {
            "assemblyVersion": "1.0.3650.58",
            "fileVersion": "1.0.3650.58"
          }
        }
      },
      "Microsoft.Web.WebView2.Wpf/1.0.3650.58": {
        "runtime": {
          "Microsoft.Web.WebView2.Wpf.dll": {
            "assemblyVersion": "1.0.3650.58",
            "fileVersion": "1.0.3650.58"
          }
        }
      },
      "VelocityApi/1.0.0.0": {
        "runtime": {
          "VelocityApi.dll": {
            "assemblyVersion": "1.0.0.0",
            "fileVersion": "1.0.0.0"
          }
        }
      }
    }
  },
  "libraries": {
    "VelocityLite/1.0.0": {
      "type": "project",
      "serviceable": false,
      "sha512": ""
    },
    "runtimepack.Microsoft.Windows.SDK.NET.Ref/10.0.19041.57": {
      "type": "runtimepack",
      "serviceable": false,
      "sha512": ""
    },
    "Microsoft.Web.WebView2/1.0.3650.58": {
      "type": "package",
      "serviceable": true,
      "sha512": "sha512-BrfpVqOuWtW8yA/it365aB6K6H6EYCXjqJkX730UiO7weVsSYjUyKPFVY5WGa+IfRHqknh619uXHMYTOR4WFRw==",
      "path": "microsoft.web.webview2/1.0.3650.58",
      "hashPath": "microsoft.web.webview2.1.0.3650.58.nupkg.sha512"
    },
    "XamlAnimatedGif/2.3.1": {
      "type": "package",
      "serviceable": true,
      "sha512": "sha512-LthlwWKP3fGGZBp3xnBzMOygUihFX0gj1vAEyCgt1lrq6d1fPxtpEmrzpwzQiX+AJ/TnZn+7a2FjRXQL/K0h6w==",
      "path": "xamlanimatedgif/2.3.1",
      "hashPath": "xamlanimatedgif.2.3.1.nupkg.sha512"
    },
    "Microsoft.Web.WebView2.Core/1.0.3650.58": {
      "type": "reference",
      "serviceable": false,
      "sha512": ""
    },
    "Microsoft.Web.WebView2.WinForms/1.0.3650.58": {
      "type": "reference",
      "serviceable": false,
      "sha512": ""
    },
    "Microsoft.Web.WebView2.Wpf/1.0.3650.58": {
      "type": "reference",
      "serviceable": false,
      "sha512": ""
    },
    "VelocityApi/1.0.0.0": {
      "type": "reference",
      "serviceable": false,
      "sha512": ""
    }
  }
}
```

### `Velocity/VelocityLite.runtimeconfig.json` (519 bytes)
- **SHA-256:** `96bc2946dff8790400d652ec7f8de7bb043e954980d59470c112788b68a1fbd3`
```json
{
  "runtimeOptions": {
    "tfm": "net10.0",
    "frameworks": [
      {
        "name": "Microsoft.NETCore.App",
        "version": "10.0.0"
      },
      {
        "name": "Microsoft.WindowsDesktop.App",
        "version": "10.0.0"
      }
    ],
    "configProperties": {
      "System.Reflection.Metadata.MetadataUpdater.IsSupported": false,
      "System.Runtime.Serialization.EnableUnsafeBinaryFormatterSerialization": false,
      "CSWINRT_USE_WINDOWS_UI_XAML_PROJECTIONS": false
    }
  }
}
```

### `Velocity/Bin/current_version.txt` (5 bytes)
- **SHA-256:** `b4767a7b3482b4c3053c2543d24af0e9cf2443c21f235eeaf63a220b55006176`
```text
1.7.4
```

### Archive Note: `Velocity.7z`
- **Size:** 20,613,294 bytes | **Whole Entropy:** 7.9997 | **SHA-256:** `f27865ff8f60776ebd4febc0d8528aa3530396d4e4534ebe2b4f765e047b05aa`

## 4. Detailed PE Binary Analysis (`.exe`, `.dll`, `.bin`)

### `Velocity/Microsoft.Web.WebView2.Core.dll`
- **Size:** 649,800 bytes
- **SHA-256:** `2b999d1775004e98b32f281f4518f3952df650970748527ef5b54fa9979d6c9c`
- **Architecture:** `x86`
- **.NET Assembly:** `Yes` (markers: COM_DESCRIPTOR, BSJB, mscoree.dll)
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `5.4074` 
- **Max Entropy:** `5.4074` 
- **Overlay:** `10,312` bytes starting at offset `0x9c200`
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x2000` | `0x9b99c` | 637,440 | 5.3625 |  |
| `.rsrc` | `0x9e000` | `0x3e8` | 1,024 | 3.2969 |  |
| `.reloc` | `0xa0000` | `0xc` | 512 | 0.1019 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `mscoree.dll` (1)
- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.

#### Exports
- None

#### High-Signal Strings (from 3,841 extracted ASCII/UTF-16LE strings)
- **URLs (12):**
  - `http://www.microsoft.com/pkiops/crl/MicCodSigPCA2011_2011-07-08.crl0a`
  - `http://www.microsoft.com/pkiops/certs/MicCodSigPCA2011_2011-07-08.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut2011_2011_03_22.crl0^`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut2011_2011_03_22.crt0`
  - `http://www.microsoft.com/pkiops/docs/primarycps.htm0@`
  - `https://www.microsoft.com`
  - `http://www.microsoft.com/pkiops/crl/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/certs/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/Docs/Repository.htm0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
  - `https://learn.microsoft.com/microsoft-edge/webview2/concepts/versioning`
- **Browser/Cookie/Token/AppData Paths (10):**
  - `<GetCookiesAsync>d__9`
  - `COREWEBVIEW2_BROWSING_DATA_KINDS_COOKIES`
  - `GetCookiesAsync`
  - `CoreWebView2CookieSameSiteKind`
  - `DeleteCookiesWithDomainAndPath`
  - `ICoreWebView2GetCookiesCompletedHandler`
  - `DeleteCookies`
  - `DeleteAllCookies`
  - `GetCookies`
  - `KMicrosoft.Web.WebView2.Core.CoreWebView2CookieManager+<GetCookiesAsync>d__9`
- **References to Project Filenames (2):**
  - `WebView2Loader.dll -> WebView2Loader.dll`
  - `WebView2Loader.dll -> Unknown Processor Architecture of WebView2Loader.dll is not supported`

### `Velocity/Microsoft.Web.WebView2.WinForms.dll`
- **Size:** 39,536 bytes
- **SHA-256:** `08c7014d311979c3e37ea56ae8233f3bdf363013498b11b1c7ee2bcfb29cf08a`
- **Architecture:** `x86`
- **.NET Assembly:** `Yes` (markers: COM_DESCRIPTOR, BSJB, mscoree.dll)
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.2773` 
- **Max Entropy:** `6.2773` 
- **Overlay:** `10,352` bytes starting at offset `0x7200`
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x2000` | `0x6660` | 26,624 | 5.8321 |  |
| `.rsrc` | `0xa000` | `0x404` | 1,536 | 2.4360 |  |
| `.reloc` | `0xc000` | `0xc` | 512 | 0.0815 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `mscoree.dll` (1)
- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.

#### Exports
- None

#### High-Signal Strings (from 557 extracted ASCII/UTF-16LE strings)
- **URLs (12):**
  - `http://www.microsoft.com/pkiops/crl/MicCodSigPCA2011_2011-07-08.crl0a`
  - `http://www.microsoft.com/pkiops/certs/MicCodSigPCA2011_2011-07-08.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut2011_2011_03_22.crl0^`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut2011_2011_03_22.crt0`
  - `http://www.microsoft.com/pkiops/docs/primarycps.htm0@`
  - `https://www.microsoft.com`
  - `http://www.microsoft.com/pkiops/crl/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/certs/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/Docs/Repository.htm0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
  - `https://docs.microsoft.com/en-us/dotnet/api/microsoft.web.webview2.core.corewebview2.processfailed`

### `Velocity/Microsoft.Web.WebView2.Wpf.dll`
- **Size:** 83,016 bytes
- **SHA-256:** `b6a200f3dfcf2cb6c3b6e6179da0590e01525b111e8f85b94c6060456102972f`
- **Architecture:** `x86`
- **.NET Assembly:** `Yes` (markers: COM_DESCRIPTOR, BSJB, mscoree.dll)
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.2648` 
- **Max Entropy:** `6.2648` 
- **Overlay:** `10,312` bytes starting at offset `0x11c00`
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x2000` | `0x112d4` | 70,656 | 6.0644 |  |
| `.rsrc` | `0x14000` | `0x3d8` | 1,024 | 3.2336 |  |
| `.reloc` | `0x16000` | `0xc` | 512 | 0.1019 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `mscoree.dll` (1)
- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.

#### Exports
- None

#### High-Signal Strings (from 1,349 extracted ASCII/UTF-16LE strings)
- **URLs (14):**
  - `http://schemas.microsoft.com/winfx/2006/xaml/presentation`
  - `http://schemas.microsoft.com/winfx/2006/xaml`
  - `http://www.microsoft.com/pkiops/crl/MicCodSigPCA2011_2011-07-08.crl0a`
  - `http://www.microsoft.com/pkiops/certs/MicCodSigPCA2011_2011-07-08.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut2011_2011_03_22.crl0^`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut2011_2011_03_22.crt0`
  - `http://www.microsoft.com/pkiops/docs/primarycps.htm0@`
  - `https://www.microsoft.com`
  - `http://www.microsoft.com/pkiops/crl/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/certs/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/Docs/Repository.htm0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
  - `https://docs.microsoft.com/en-us/dotnet/api/microsoft.web.webview2.core.corewebview2.processfailed`
- **IPv4 (2):**
  - `4.0.0.0`
  - `5.0.0.0`

### `Velocity/Microsoft.Windows.SDK.NET.dll`
- **Size:** 24,877,600 bytes
- **SHA-256:** `0ec371d93798852e36461c8adddbeadce0f963a04752f0b64e54fe19c1c834a7`
- **Architecture:** `x86`
- **.NET Assembly:** `Yes` (markers: COM_DESCRIPTOR, BSJB, mscoree.dll)
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.2247` 
- **Max Entropy:** `6.2247` 
- **Overlay:** `10,272` bytes starting at offset `0x17b7200`
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x2000` | `0x17b6738` | 24,864,768 | 6.2241 |  |
| `.rsrc` | `0x17ba000` | `0x498` | 1,536 | 2.7979 |  |
| `.reloc` | `0x17bc000` | `0xc` | 512 | 0.1223 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `mscoree.dll` (1)
- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.

#### Exports
- None

#### High-Signal Strings (from 82,669 extracted ASCII/UTF-16LE strings)
- **URLs (11):**
  - `http://www.microsoft.com/pkiops/crl/MicCodSigPCA2011_2011-07-08.crl0a`
  - `http://www.microsoft.com/pkiops/certs/MicCodSigPCA2011_2011-07-08.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut2011_2011_03_22.crl0^`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut2011_2011_03_22.crt0`
  - `http://www.microsoft.com/pkiops/docs/primarycps.htm0@`
  - `http://www.microsoft.com0`
  - `http://www.microsoft.com/pkiops/crl/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/certs/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/Docs/Repository.htm0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
- **IPv4 (2):**
  - `8.0.0.0`
  - `2.2.0.0`
- **Browser/Cookie/Token/AppData Paths (31):**
  - `get_RoamingAppData`
  - `get_LocalAppData`
  - `PushCookiesAsync`
  - `PullCookiesAsync`
  - `get_AppDataVolume`
  - `set_AppDataVolume`
  - `appDataVolume`
  - `WebAccountProviderRetrieveCookiesOperationRcwFactoryAttribute`
  - `AppDataPathsRcwFactoryAttribute`
  - `get__objRef_global__Windows_Security_Authentication_Web_Provider_IWebAccountProviderRetrieveCookiesOperation`
  - `___objRef_global__Windows_Storage_IAppDataPathsStatics`
  - `get__objRef_global__Windows_Storage_IAppDataPathsStatics`
  - `IWebAccountProviderRetrieveCookiesOperationMethods`
  - `IAppDataPathsStaticsMethods`
  - `IAppDataPathsMethods`
  - `get_Cookies`
  - `RetrieveCookies`
  - `NoCookies`
  - `GetCookies`
  - `cookies`
  - `get__objRef_global__Windows_Storage_IAppDataPaths`
  - `get_LocalAppDataLow`
  - `%RegisterPackageWithAppDataVolumeAsync`
  - ` ABI.Windows.Storage.AppDataPaths`
  - `Windows.Storage.IAppDataPaths`
  - `!ABI.Windows.Storage.IAppDataPaths`
  - `(ABI.Windows.Storage.IAppDataPathsStatics`
  - `\ABI.Windows.Security.Authentication.Web.Provider.IWebAccountProviderRetrieveCookiesOperation`
  - `[ABI.Windows.Security.Authentication.Web.Provider.WebAccountProviderRetrieveCookiesOperation`
  - `XWindows.Security.Authentication.Web.Provider.IWebAccountProviderRetrieveCookiesOperation`
  - `Windows.Storage.AppDataPaths`

### `Velocity/VelocityApi.dll`
- **Size:** 22,016 bytes
- **SHA-256:** `9945bf0b137c9f60e4fdd18e8d77b1e7c874936d6993d9e29b70820ba39a607c`
- **Architecture:** `x86`
- **.NET Assembly:** `Yes` (markers: COM_DESCRIPTOR, BSJB, mscoree.dll)
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `5.2739` 
- **Max Entropy:** `5.5093` 
- **Overlay:** None
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x2000` | `0x4d1c` | 19,968 | 5.5093 |  |
| `.rsrc` | `0x8000` | `0x330` | 1,024 | 2.5875 |  |
| `.reloc` | `0xa000` | `0xc` | 512 | 0.0815 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `mscoree.dll` (1)
- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.

#### Exports
- None

#### High-Signal Strings (from 404 extracted ASCII/UTF-16LE strings)
- **URLs (2):**
  - `https://realvelocity.xyz/assets/current_version.txt`
  - `https://realvelocity.xyz/assets/download_links.json`
- **IPv4 (1):**
  - `1.0.0.0`
- **References to Project Filenames (5):**
  - `VelocityApi.pdb -> C:\Users\Ben\Desktop\Velocity C# API\obj\Release\net10.0-windows\VelocityApi.pdb`
  - `current_version.txt -> Bin\current_version.txt`
  - `erto3e4rortoergn.exe -> Bin\erto3e4rortoergn.exe`
  - `Decompiler.exe -> Bin\Decompiler.exe`
  - `current_version.txt -> https://realvelocity.xyz/assets/current_version.txt`

### `Velocity/VelocityLite.dll`
- **Size:** 19,463,168 bytes
- **SHA-256:** `3867a2b72d32cf68210086edf0c94305578c3dbadbeb3f2bdabb3f79888bd9f7`
- **Architecture:** `x86`
- **.NET Assembly:** `Yes` (markers: COM_DESCRIPTOR, BSJB, mscoree.dll)
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `7.8492` **(FLAGGED > 7.0: potentially packed/encrypted)**
- **Max Entropy:** `7.8596` **(FLAGGED > 7.0)**
- **Overlay:** None
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x2000` | `0x127c954` | 19,384,832 | 7.8596 | HIGH (>7.0) |
| `.rsrc` | `0x1280000` | `0x12d7c` | 77,312 | 1.6294 |  |
| `.reloc` | `0x1294000` | `0xc` | 512 | 0.1223 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `mscoree.dll` (1)
- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.

#### Exports
- None

#### High-Signal Strings (from 212,599 extracted ASCII/UTF-16LE strings)
- **URLs (30):**
  - `http://schemas.microsoft.com/winfx/2006/xaml/presentation`
  - `http://schemas.microsoft.com/winfx/2006/xaml`
  - `http://schemas.microsoft.com/expression/blend/2008`
  - `http://schemas.openxmlformats.org/markup-compatibility/2006`
  - `https://www.jetbrains.comLicensed`
  - `http://www.apache.org/licenses/LICENSE-2.0`
  - `http://www.microsoft.com/typography/fonts/Microsoft`
  - `http://crl.microsoft.com/pki/crl/products/MicCodSigPCA_2010-07-06.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicCodSigPCA_2010-07-06.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
  - `http://www.microsoft.com/PKI/docs/CPS/default.htm0@`
  - `http://www.microsoft.com0`
  - `http://crl.microsoft.com/pki/crl/products/MicTimStaPCA_2010-07-01.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicTimStaPCA_2010-07-01.crt0`
  - `https://docs.microsoft.com/windows/win32/fileio/maximum-file-path-limitation`
  - `http://schemas.microsoft.com/SMI/2005/WindowsSettings`
  - `http://schemas.microsoft.com/SMI/2016/WindowsSettings`
  - `https://discord.com/invite/velocityide`
  - `https://realvelocity.xyz`
  - `http://localhost:3000/`
  - `https://realvelocity.xyz/status.json`
  - `wss://realvelocity.xyz/socket/global_announcement`
  - `https://weao.xyz/api/status/exploits/`
  - `https://rdd.weao.gg/?channel=LIVE&binaryType=WindowsPlayer&version=`
  - `https://gist.github.com/Azulezzz/18ff737f2d33c4fd1e448b082ae58549`
  - `https://openfontlicense.orgThis`
  - `https://openfontlicense.orghttps://rsms.me/Rasmus`
  - `https://github.com/rsms/inter`
  - `http://www.apache.org/licenses/LICENSE-2.0JetBrains`
- **IPv4 (6):**
  - `1.0.0.0`
  - `10.0.9.0`
  - `4.0.0.0`
  - `10.0.0.0`
  - `8.8.8.8`
  - `6.0.0.0`
- **PowerShell/CMD (3):**
  - `}/C `
  - `powershell.exe`
  - `-NoProfile -NonInteractive -WindowStyle Hidden -Command "Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force; Import-Module ConfigDefender; $status = Get-MpComputerStatus; $prefs = Get-MpPreference; [PSCustomObject]@{ AMServiceEnabled = $status.AMServiceEnabled; AntispywareEnabled = $status.AntispywareEnabled; RealTimeProtectionEnabled = $status.RealTimeProtectionEnabled; NISEnabled = $status.NISEnabled; ExclusionPath = $prefs.ExclusionPath } | ConvertTo-Json -Depth 3"`
- **Browser/Cookie/Token/AppData Paths (11):**
  - `DiscordRPCToggle`
  - `discordDialog`
  - `DiscordButton_Click`
  - `DiscordButton`
  - `Discord`
  - `/Resource/Sidebar/discord.png`
  - `https://discord.com/invite/velocityide`
  - `Would you like to join the Discord server for support?`
  - `Join Discord`
  - `Resource/Sidebar/Discord.png`
  - `resource/sidebar/discord.png`
- **References to Project Filenames (7):**
  - `WebView2Loader.dll -> webview2loader.dll`
  - `VelocityLite.pdb -> C:\Users\Ben\Desktop\Velocity-User-Interface-main\VelocityLite\obj\Release\net10.0-windows10.0.19041.0\VelocityLite.pdb`
  - `current_version.txt -> current_version.txt`
  - `WebView2Loader.dll -> WebView2Loader.dll`
  - `erto3e4rortoergn.exe -> erto3e4rortoergn.exe`
  - `Decompiler.exe -> Velocity can't access Decompiler.exe.`
  - `Decompiler.exe -> Failed to terminate Decompiler.exe.`

### `Velocity/VelocityLite.exe`
- **Size:** 238,080 bytes
- **SHA-256:** `c4c0b8e1593bc5481521cecfce00b953e3ee6d7323b98e7ddf2e8c90a78ce545`
- **Architecture:** `x64`
- **.NET Assembly:** `No`
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `5.0418` 
- **Max Entropy:** `6.3655` 
- **Overlay:** None
- **TLS Directory / Callbacks:** `Present`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x1000` | `0x183bc` | 99,328 | 6.3655 |  |
| `.rdata` | `0x1a000` | `0xc5fe` | 50,688 | 4.8479 |  |
| `.data` | `0x27000` | `0x1a40` | 3,072 | 2.2314 |  |
| `.pdata` | `0x29000` | `0x14c4` | 5,632 | 4.9072 |  |
| `.reloc` | `0x2b000` | `0x33c` | 1,024 | 4.8065 |  |
| `.rsrc` | `0x2c000` | `0x12d78` | 77,312 | 1.6339 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `SHELL32.dll` (1), `ADVAPI32.dll` (6), `KERNEL32.dll` (58), `USER32.dll` (1), `api-ms-win-crt-runtime-l1-1-0.dll` (21), `api-ms-win-crt-heap-l1-1-0.dll` (5), `api-ms-win-crt-time-l1-1-0.dll` (3), `api-ms-win-crt-stdio-l1-1-0.dll` (10), `api-ms-win-crt-locale-l1-1-0.dll` (10), `api-ms-win-crt-string-l1-1-0.dll` (7), `api-ms-win-crt-convert-l1-1-0.dll` (2), `api-ms-win-crt-math-l1-1-0.dll` (1)
- **Process/Memory Injection:** `KERNEL32.dll!GetProcAddress`, `KERNEL32.dll!LoadLibraryExW`, `KERNEL32.dll!LoadLibraryA`
- **Execution/Persistence:** `SHELL32.dll!ShellExecuteW`, `ADVAPI32.dll!RegOpenKeyExW`, `KERNEL32.dll!GetSystemTimeAsFileTime`
- **Anti-Debug/Anti-VM:** `KERNEL32.dll!OutputDebugStringW`, `KERNEL32.dll!IsDebuggerPresent`, `KERNEL32.dll!SetUnhandledExceptionFilter`, `KERNEL32.dll!UnhandledExceptionFilter`, `KERNEL32.dll!QueryPerformanceCounter`

#### Exports
- None

#### High-Signal Strings (from 1,373 extracted ASCII/UTF-16LE strings)
- **URLs (5):**
  - `https://docs.microsoft.com/windows/win32/fileio/maximum-file-path-limitation`
  - `http://schemas.microsoft.com/SMI/2005/WindowsSettings`
  - `http://schemas.microsoft.com/SMI/2016/WindowsSettings`
  - `https://aka.ms/dotnet/app-launch-failed`
  - `https://aka.ms/dotnet-core-applaunch?`
- **IPv4 (2):**
  - `1.0.0.0`
  - `6.0.0.0`
- **Registry Keys (3):**
  - `HKEY_CURRENT_USER\`
  - `HKCU\`
  - `HKLM\`
- **References to Project Filenames (1):**
  - `VelocityLite.dll -> VelocityLite.dll`

### `Velocity/WinRT.Runtime.dll`
- **Size:** 528,944 bytes
- **SHA-256:** `bcf3a14e8712a90837fc5c0d8c8a24696af2bd7f74e9767597ec81ededfb23db`
- **Architecture:** `x86`
- **.NET Assembly:** `Yes` (markers: COM_DESCRIPTOR, BSJB, mscoree.dll)
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.0090` 
- **Max Entropy:** `6.0090` 
- **Overlay:** `10,288` bytes starting at offset `0x7ea00`
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x2000` | `0x7ded0` | 516,096 | 5.9779 |  |
| `.rsrc` | `0x80000` | `0x4a8` | 1,536 | 2.8135 |  |
| `.reloc` | `0x82000` | `0xc` | 512 | 0.1019 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `mscoree.dll` (1)
- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.

#### Exports
- None

#### High-Signal Strings (from 4,029 extracted ASCII/UTF-16LE strings)
- **URLs (12):**
  - `http://www.microsoft.com/pkiops/crl/MicCodSigPCA2011_2011-07-08.crl0a`
  - `http://www.microsoft.com/pkiops/certs/MicCodSigPCA2011_2011-07-08.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut2011_2011_03_22.crl0^`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut2011_2011_03_22.crt0`
  - `http://www.microsoft.com/pkiops/docs/primarycps.htm0@`
  - `http://www.microsoft.com0`
  - `http://www.microsoft.com/pkiops/crl/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/certs/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/Docs/Repository.htm0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
  - `https://aka.ms/cswinrt/interop#windows-sdk`
- **IPv4 (3):**
  - `8.0.0.0`
  - `4.0.0.0`
  - `2.2.0.0`

### `Velocity/XamlAnimatedGif.dll`
- **Size:** 100,352 bytes
- **SHA-256:** `557f3e03f38beeae6e2c6c554afe6c7a763843f3571e7ba4afce75dc70a182a9`
- **Architecture:** `x86`
- **.NET Assembly:** `Yes` (markers: COM_DESCRIPTOR, BSJB, mscoree.dll)
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.0387` 
- **Max Entropy:** `6.1059` 
- **Overlay:** None
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x2000` | `0x17c28` | 97,792 | 6.1059 |  |
| `.rsrc` | `0x1a000` | `0x44c` | 1,536 | 2.5862 |  |
| `.reloc` | `0x1c000` | `0xc` | 512 | 0.1019 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `mscoree.dll` (1)
- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.

#### Exports
- None

#### High-Signal Strings (from 1,182 extracted ASCII/UTF-16LE strings)
- **URLs (2):**
  - `https://github.com/XamlAnimatedGif/XamlAnimatedGif`
  - `https://github.com/XamlAnimatedGif/XamlAnimatedGif.git`
- **IPv4 (3):**
  - `2.3.1.0`
  - `5.0.0.0`
  - `2.0.0.0`

### `Velocity/Bin/Decompiler.exe`
- **Size:** 11,264 bytes
- **SHA-256:** `8424366adc15ddc7556b69cde78b32961eb37add186db364623c368fd0ec3202`
- **Architecture:** `x64`
- **.NET Assembly:** `No`
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `4.4109` 
- **Max Entropy:** `5.4563` 
- **Overlay:** None
- **TLS Directory / Callbacks:** `None`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x1000` | `0xc78` | 3,584 | 5.4563 |  |
| `.rdata` | `0x2000` | `0xe2e` | 4,096 | 3.7237 |  |
| `.data` | `0x3000` | `0x110` | 512 | 0.5325 |  |
| `.pdata` | `0x4000` | `0x144` | 512 | 2.5429 |  |
| `.rsrc` | `0x5000` | `0x2b0` | 1,024 | 4.0121 |  |
| `.reloc` | `0x6000` | `0x2c` | 512 | 0.6600 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `KERNEL32.dll` (8), `USER32.dll` (1), `MSVCP140.dll` (2), `VCRUNTIME140.dll` (4), `api-ms-win-crt-runtime-l1-1-0.dll` (18), `api-ms-win-crt-math-l1-1-0.dll` (1), `api-ms-win-crt-stdio-l1-1-0.dll` (2), `api-ms-win-crt-locale-l1-1-0.dll` (1), `api-ms-win-crt-heap-l1-1-0.dll` (1)
- **Execution/Persistence:** `KERNEL32.dll!GetSystemTimeAsFileTime`
- **Anti-Debug/Anti-VM:** `KERNEL32.dll!SetUnhandledExceptionFilter`, `KERNEL32.dll!QueryPerformanceCounter`

#### Exports
- None

#### High-Signal Strings (from 118 extracted ASCII/UTF-16LE strings)
- **URLs (1):**
  - `http://schemas.microsoft.com/SMI/2020/WindowsSettings`

### `Velocity/Bin/erto3e4rortoergn.exe`
- **Size:** 11,442,704 bytes
- **SHA-256:** `156aaadca19127d47ace5b91d8e852205254e4a91e3657f66f8e90d47752ecff`
- **Architecture:** `x64`
- **.NET Assembly:** `No`
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.7253` 
- **Max Entropy:** `7.9788` **(FLAGGED > 7.0)**
- **Overlay:** None
- **TLS Directory / Callbacks:** `Present`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** 1 found at 0x1e5f94
- **Packer Section Flags:** Section '.vmp' matches 'vmp'

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `        ` | `0x1000` | `0x3f6fc` | 146,944 | 7.9732 | HIGH (>7.0) |
| `        ` | `0x41000` | `0x321c50` | 1,656,320 | 7.9788 | HIGH (>7.0) |
| `        ` | `0x363000` | `0x3bc4` | 1,024 | 6.3654 |  |
| `        ` | `0x367000` | `0x2ee0` | 7,168 | 7.6008 | HIGH (>7.0) |
| `        ` | `0x36a000` | `0x100` | 512 | 0.1019 |  |
| `        ` | `0x36b000` | `0x1e8` | 512 | 4.7830 |  |
| `        ` | `0x36c000` | `0x990` | 1,536 | 7.4648 | HIGH (>7.0) |
| `.idata` | `0x36d000` | `0x1000` | 1,024 | 2.7904 |  |
| `.tls` | `0x36e000` | `0x1000` | 512 | 0.2846 |  |
| `.rsrc` | `0x36f000` | `0x1000` | 512 | 4.7720 |  |
| `.vmp` | `0x370000` | `0x92e000` | 9,625,600 | 6.3689 |  |
| `.reloc` | `0xc9e000` | `0x1000` | 16 | 2.4746 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `kernel32.dll` (1), `ntdll.dll` (1), `USER32.dll` (1), `GDI32.dll` (1), `ADVAPI32.dll` (1), `SHELL32.dll` (1), `WININET.dll` (1), `IPHLPAPI.DLL` (1), `dwmapi.dll` (1), `VERSION.dll` (1)
- **Networking:** `[DLL] WININET.dll`, `WININET.dll!InternetOpenA`, `[DLL] IPHLPAPI.DLL`
- **Execution/Persistence:** `SHELL32.dll!ShellExecuteA`
- **Anti-Debug/Anti-VM:** `IPHLPAPI.DLL!GetAdaptersInfo`

#### Exports
- None

#### High-Signal Strings (from 62,564 extracted ASCII/UTF-16LE strings)
- **PowerShell/CMD (1):**
  - `APWSH`

### `Velocity/runtimes/win-arm64/native/WebView2Loader.dll`
- **Size:** 145,984 bytes
- **SHA-256:** `df5816669f5123595c475d97929240d7d0e04f0bdc7dbe18af1dda42348b73a6`
- **Architecture:** `ARM64`
- **.NET Assembly:** `No`
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.0563` 
- **Max Entropy:** `6.3851` 
- **Overlay:** `10,304` bytes starting at offset `0x21200`
- **TLS Directory / Callbacks:** `Present`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x1000` | `0x14990` | 84,480 | 6.3851 |  |
| `.rdata` | `0x16000` | `0x975c` | 38,912 | 4.2288 |  |
| `.data` | `0x20000` | `0x1b6c` | 3,072 | 2.1958 |  |
| `.pdata` | `0x22000` | `0xc78` | 3,584 | 4.6435 |  |
| `.fptable` | `0x23000` | `0x100` | 512 | 0.0000 |  |
| `.tls` | `0x24000` | `0x9` | 512 | 0.0204 |  |
| `.rsrc` | `0x25000` | `0x588` | 1,536 | 3.2171 |  |
| `.reloc` | `0x26000` | `0x6b4` | 2,048 | 5.0056 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `KERNEL32.dll` (77)
- **Process/Memory Injection:** `KERNEL32.dll!GetProcAddress`, `KERNEL32.dll!LoadLibraryExA`, `KERNEL32.dll!LoadLibraryExW`, `KERNEL32.dll!LoadLibraryW`, `KERNEL32.dll!VirtualProtect`
- **Execution/Persistence:** `KERNEL32.dll!CreateFileW`, `KERNEL32.dll!GetSystemInfo`, `KERNEL32.dll!GetSystemTimeAsFileTime`, `KERNEL32.dll!WriteFile`
- **Anti-Debug/Anti-VM:** `KERNEL32.dll!GetSystemInfo`, `KERNEL32.dll!OutputDebugStringA`, `KERNEL32.dll!OutputDebugStringW`, `KERNEL32.dll!QueryPerformanceCounter`

#### Exports
- `CompareBrowserVersions`, `CreateCoreWebView2Environment`, `CreateCoreWebView2EnvironmentWithOptions`, `GetAvailableCoreWebView2BrowserVersionString`, `GetAvailableCoreWebView2BrowserVersionStringWithOptions`

#### High-Signal Strings (from 975 extracted ASCII/UTF-16LE strings)
- **URLs (11):**
  - `http://www.microsoft.com/pkiops/crl/MicCodSigPCA2011_2011-07-08.crl0a`
  - `http://www.microsoft.com/pkiops/certs/MicCodSigPCA2011_2011-07-08.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut2011_2011_03_22.crl0^`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut2011_2011_03_22.crt0`
  - `http://www.microsoft.com/pkiops/docs/primarycps.htm0@`
  - `https://www.microsoft.com`
  - `http://www.microsoft.com/pkiops/crl/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/certs/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/Docs/Repository.htm0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
- **Browser/Cookie/Token/AppData Paths (3):**
  - `Software\Microsoft\EdgeUpdate\Clients\{56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}`
  - `Software\Microsoft\EdgeUpdate\ClientState\`
  - `Software\Policies\Microsoft\Edge\WebView2\`

### `Velocity/runtimes/win-x64/native/WebView2Loader.dll`
- **Size:** 160,320 bytes
- **SHA-256:** `8427b1fc58ec707813e5c0a51eb5d69397bb333250a7b891be4d3b123f1e0f1c`
- **Architecture:** `x64`
- **.NET Assembly:** `No`
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.2354` 
- **Max Entropy:** `6.4785` 
- **Overlay:** `10,304` bytes starting at offset `0x24a00`
- **TLS Directory / Callbacks:** `Present`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x1000` | `0x156e3` | 88,064 | 6.4785 |  |
| `.rdata` | `0x17000` | `0xb7f4` | 47,104 | 4.8279 |  |
| `.data` | `0x23000` | `0x1d24` | 3,072 | 2.2065 |  |
| `.pdata` | `0x25000` | `0x14ac` | 5,632 | 4.9171 |  |
| `.fptable` | `0x27000` | `0x100` | 512 | 0.0000 |  |
| `.tls` | `0x28000` | `0x9` | 512 | 0.0204 |  |
| `_RDATA` | `0x29000` | `0x1f4` | 512 | 4.2321 |  |
| `.rsrc` | `0x2a000` | `0x588` | 1,536 | 3.2192 |  |
| `.reloc` | `0x2b000` | `0x6ac` | 2,048 | 5.0254 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `KERNEL32.dll` (86)
- **Process/Memory Injection:** `KERNEL32.dll!GetProcAddress`, `KERNEL32.dll!LoadLibraryExA`, `KERNEL32.dll!LoadLibraryExW`, `KERNEL32.dll!LoadLibraryW`, `KERNEL32.dll!VirtualProtect`
- **Execution/Persistence:** `KERNEL32.dll!CreateFileW`, `KERNEL32.dll!GetSystemInfo`, `KERNEL32.dll!GetSystemTimeAsFileTime`, `KERNEL32.dll!WriteFile`
- **Anti-Debug/Anti-VM:** `KERNEL32.dll!GetSystemInfo`, `KERNEL32.dll!IsDebuggerPresent`, `KERNEL32.dll!OutputDebugStringA`, `KERNEL32.dll!OutputDebugStringW`, `KERNEL32.dll!QueryPerformanceCounter`, `KERNEL32.dll!SetUnhandledExceptionFilter`, `KERNEL32.dll!UnhandledExceptionFilter`

#### Exports
- `CompareBrowserVersions`, `CreateCoreWebView2Environment`, `CreateCoreWebView2EnvironmentWithOptions`, `GetAvailableCoreWebView2BrowserVersionString`, `GetAvailableCoreWebView2BrowserVersionStringWithOptions`

#### High-Signal Strings (from 1,612 extracted ASCII/UTF-16LE strings)
- **URLs (11):**
  - `http://www.microsoft.com/pkiops/crl/MicCodSigPCA2011_2011-07-08.crl0a`
  - `http://www.microsoft.com/pkiops/certs/MicCodSigPCA2011_2011-07-08.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut2011_2011_03_22.crl0^`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut2011_2011_03_22.crt0`
  - `http://www.microsoft.com/pkiops/docs/primarycps.htm0@`
  - `https://www.microsoft.com`
  - `http://www.microsoft.com/pkiops/crl/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/certs/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/Docs/Repository.htm0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
- **Browser/Cookie/Token/AppData Paths (3):**
  - `Software\Microsoft\EdgeUpdate\Clients\{56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}`
  - `Software\Microsoft\EdgeUpdate\ClientState\`
  - `Software\Policies\Microsoft\Edge\WebView2\`

### `Velocity/runtimes/win-x86/native/WebView2Loader.dll`
- **Size:** 120,904 bytes
- **SHA-256:** `44ab92c2246ebfb5f98aa5726626fb44beb61543f2ef1803338af9fd295e63f0`
- **Architecture:** `x86`
- **.NET Assembly:** `No`
- **.NET Single-File Bundle:** `No`
- **Whole-File Entropy:** `6.5028` 
- **Max Entropy:** `6.6241` 
- **Overlay:** `10,312` bytes starting at offset `0x1b000`
- **TLS Directory / Callbacks:** `Present`
- **Embedded PE Headers (`MZ` + `PE\0\0`):** None

#### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x1000` | `0x10b07` | 68,608 | 6.6241 |  |
| `.rdata` | `0x12000` | `0x7794` | 30,720 | 4.9403 |  |
| `.data` | `0x1a000` | `0x13ec` | 2,560 | 2.4166 |  |
| `.fptable` | `0x1c000` | `0x80` | 512 | 0.0000 |  |
| `.tls` | `0x1d000` | `0x9` | 512 | 0.0204 |  |
| `.rsrc` | `0x1e000` | `0x588` | 1,536 | 3.2172 |  |
| `.reloc` | `0x1f000` | `0x1378` | 5,120 | 6.5550 |  |

#### Imported DLLs & Notable Categorized APIs
- **All Imported DLLs:** `KERNEL32.dll` (83)
- **Process/Memory Injection:** `KERNEL32.dll!GetProcAddress`, `KERNEL32.dll!LoadLibraryExA`, `KERNEL32.dll!LoadLibraryExW`, `KERNEL32.dll!LoadLibraryW`, `KERNEL32.dll!VirtualProtect`
- **Execution/Persistence:** `KERNEL32.dll!CreateFileW`, `KERNEL32.dll!GetSystemInfo`, `KERNEL32.dll!GetSystemTimeAsFileTime`, `KERNEL32.dll!WriteFile`
- **Anti-Debug/Anti-VM:** `KERNEL32.dll!GetSystemInfo`, `KERNEL32.dll!IsDebuggerPresent`, `KERNEL32.dll!OutputDebugStringA`, `KERNEL32.dll!OutputDebugStringW`, `KERNEL32.dll!QueryPerformanceCounter`, `KERNEL32.dll!SetUnhandledExceptionFilter`, `KERNEL32.dll!UnhandledExceptionFilter`

#### Exports
- `CompareBrowserVersions`, `CreateCoreWebView2Environment`, `CreateCoreWebView2EnvironmentWithOptions`, `GetAvailableCoreWebView2BrowserVersionString`, `GetAvailableCoreWebView2BrowserVersionStringWithOptions`

#### High-Signal Strings (from 1,198 extracted ASCII/UTF-16LE strings)
- **URLs (11):**
  - `http://www.microsoft.com/pkiops/crl/MicCodSigPCA2011_2011-07-08.crl0a`
  - `http://www.microsoft.com/pkiops/certs/MicCodSigPCA2011_2011-07-08.crt0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut2011_2011_03_22.crl0^`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut2011_2011_03_22.crt0`
  - `http://www.microsoft.com/pkiops/docs/primarycps.htm0@`
  - `https://www.microsoft.com`
  - `http://www.microsoft.com/pkiops/crl/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/certs/Microsoft%20Time-Stamp%20PCA%202010(1`
  - `http://www.microsoft.com/pkiops/Docs/Repository.htm0`
  - `http://crl.microsoft.com/pki/crl/products/MicRooCerAut_2010-06-23.crl0Z`
  - `http://www.microsoft.com/pki/certs/MicRooCerAut_2010-06-23.crt0`
- **Browser/Cookie/Token/AppData Paths (3):**
  - `Software\Microsoft\EdgeUpdate\Clients\{56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}`
  - `Software\Microsoft\EdgeUpdate\ClientState\`
  - `DSoftware\Policies\Microsoft\Edge\WebView2\`
