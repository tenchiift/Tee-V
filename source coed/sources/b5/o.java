package b5;

import android.os.HandlerThread;
import android.os.Process;

/* JADX INFO: loaded from: classes.dex */
public final class o extends HandlerThread {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f4526a;

    public o() {
        super("ExoPlayerImplInternal:Handler");
        this.f4526a = -16;
    }

    @Override // android.os.HandlerThread, java.lang.Thread, java.lang.Runnable
    public final void run() {
        Process.setThreadPriority(this.f4526a);
        super.run();
    }
}
