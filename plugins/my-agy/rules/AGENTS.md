`my-principles` を使用する

`GIT_CONFIG_GLOBAL=/dev/null` は禁止
.git を書き換えるコマンドは最初から BypassSandbox: true で実行する
承認コマンドの設定上、別ディレクトリで実行するときは `git -C` を使わず `cd <dir> && git ...` を使う
トークン効率のため、コマンドは `squeez wrap '<cmd>'` で実行する
