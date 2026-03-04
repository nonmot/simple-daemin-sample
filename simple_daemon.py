import signal
import sys
import time
import os
from types import FrameType

running = True # メインループを継続するかのフラグ

def handle_sigterm(signum: int, _frame: FrameType | None) -> None:
    """シグナルハンドラ。シグナルを受け取ったら `running=False` にしてメインループを終了させる。

    Args:
        signum (int): 受信したシグナル番号
        _frame (FrameType): 受信時点でのスタックフレーム

    """
    global running
    print(f"[PID {os.getpid()}] Received signal {signum}. Shutting down...")
    running = False

# シグナルハンドラの登録
signal.signal(signal.SIGTERM, handle_sigterm) # SIGTERM: `systemd stop` や `kill` のデフォルト
signal.signal(signal.SIGINT, handle_sigterm) # SIGINT: `Ctrl+C`など端末からの割り込み

print(f"[PID {os.getpid()}] Starting process")

# メインループ
while running:
    print(f"[PID {os.getpid()}] Working...")
    time.sleep(3)

print(f"[PID {os.getpid()}] Clean exit")
sys.exit(0)
