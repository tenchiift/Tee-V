package c4;

import android.os.SystemClock;

/* JADX INFO: loaded from: classes.dex */
public final class f0 implements n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f4783a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f4784b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f4785c;

    @Override // c4.n
    public final long getPositionUs() {
        if (!this.f4783a) {
            return this.f4784b;
        }
        return (SystemClock.elapsedRealtime() * 1000) - this.f4785c;
    }
}
