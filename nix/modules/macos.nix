{ ... }:

{
  # sudo実行時にTouch ID認証を使えるようにする
  security.pam.services.sudo_local.touchIdAuth = true;
  security.pam.services.sudo_local.reattach = true;

  system.defaults = {
    NSGlobalDomain = {
      # 拡張子を常に表示
      AppleShowAllExtensions = true;

      # スクロールバーを常に表示
      AppleShowScrollBars = "Always";

      # キーリピートを高速化
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
    };

    finder = {
      # 隠しファイル表示
      AppleShowAllFiles = true;

      # 拡張子表示
      AppleShowAllExtensions = true;

      # パスバー表示
      ShowPathbar = true;

      # ステータスバー表示
      ShowStatusBar = true;
    };

    dock = {
      # Dockを自動的に隠す
      autohide = true;

      # Dockの表示スピードを3秒にする
      autohide-delay = 3.0;

      # Dockを左側に表示
      orientation = "left";
    };

    trackpad = {
      # タップでクリック
      Clicking = true;

      # 3本指でドラッグ
      TrackpadThreeFingerDrag = true;
    };

    screencapture = {
      # スクショ保存先
      location = "~/Pictures/screencaptures";

      # 出力ファイルの形式
      type = "png";

      # 影なし
      disable-shadow = true;
    };

    # 入力ソース切り替え時のカーソル横ポップアップを無効化
    CustomUserPreferences = {
      "kCFPreferencesAnyApplication" = {
        TSMLanguageIndicatorEnabled = 0;
      };
    };
  };
}
