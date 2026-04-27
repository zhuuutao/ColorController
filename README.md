ColorController概要 / OverviewJP: 

本プロジェクトは、SwiftUIで構築された極小設計のmacOS用色彩操作ツールです。
起動すると画面全体が指定色（#FF8C00）で満たされ、キーボード操作のみで直感的に明度と彩度を調整できます。
UI要素を一切排除した、没入型のツールです。

A minimalist macOS utility built with SwiftUI for real-time color manipulation. 
Upon launch, the app displays a solid fill of #FF8C00. 
It allows users to intuitively adjust brightness and saturation via hardware keyboard inputs, 
featuring a completely UI-free interface.

操作方法 / Controls

キー (Key)機能 (Function)
↑ (Up)明度を上げる / Increase Brightness
↓ (Down)明度を下げる / Decrease Brightness
← (Left)彩度を下げる / Decrease Saturation
→ (Right)彩度を上げる / Increase Saturation
Space初期状態にリセット / Reset to Default (#FF8C00)

技術仕様 / Technical Specifications
Language: Swift 5.x
Framework: SwiftUI / AppKit
Color Model: HSB (Hue, Saturation, Brightness)
Platform: macOS 12.0+セットアップ / SetupJP:Xcodeで .xcodeproj 
ファイルを開きます。
