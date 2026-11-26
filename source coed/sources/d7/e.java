package d7;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f21482a;

    public final synchronized void a() {
        this.f21482a = false;
    }

    public final synchronized boolean b() {
        if (this.f21482a) {
            return false;
        }
        this.f21482a = true;
        notifyAll();
        return true;
    }
}
