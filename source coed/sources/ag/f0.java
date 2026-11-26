package ag;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f581a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.a f582b;

    public /* synthetic */ f0(pc.a aVar, int i10) {
        this.f581a = i10;
        this.f582b = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f581a) {
            case 0:
                try {
                    this.f582b.invoke();
                } catch (InterruptedException unused) {
                    return;
                } catch (Exception e10) {
                    g0.b(e10, null);
                    return;
                }
                break;
            default:
                try {
                    this.f582b.invoke();
                } catch (InterruptedException unused2) {
                    return;
                } catch (Exception e11) {
                    g0.b(e11, null);
                }
                break;
        }
    }
}
