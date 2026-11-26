package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class e8 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Runnable f25096a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Runnable f25097b;

    public e8(Runnable runnable, Runnable runnable2) {
        this.f25096a = runnable;
        this.f25097b = runnable2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f25096a.run();
            this.f25097b.run();
        } catch (Throwable th2) {
            try {
                this.f25097b.run();
            } catch (Throwable th3) {
                try {
                    th2.addSuppressed(th3);
                } catch (Throwable unused) {
                }
            }
            throw th2;
        }
    }
}
