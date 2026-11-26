package d7;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

/* JADX INFO: loaded from: classes.dex */
public final class d0 implements b {
    @Override // d7.b
    public final long a() {
        return SystemClock.uptimeMillis();
    }

    @Override // d7.b
    public final e0 b(Looper looper, Handler.Callback callback) {
        return new e0(new Handler(looper, callback));
    }

    @Override // d7.b
    public final long c() {
        return SystemClock.elapsedRealtime();
    }
}
