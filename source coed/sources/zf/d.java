package zf;

import ag.g0;
import pc.l;
import pc.p;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ boolean f37644a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l f37645b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ String f37646c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ p f37647d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f37648e;

    public d(boolean z10, l lVar, String str, p pVar, int i10) {
        this.f37644a = z10;
        this.f37645b = lVar;
        this.f37646c = str;
        this.f37647d = pVar;
        this.f37648e = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            boolean z10 = this.f37644a;
            String str = this.f37646c;
            if (z10) {
                this.f37645b.invoke(str);
            } else {
                this.f37647d.invoke(Integer.valueOf(this.f37648e), str);
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
