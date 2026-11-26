package gh;

import ag.g0;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import og.a0;

/* JADX INFO: loaded from: classes4.dex */
public final class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ pc.l f23583a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f23584b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f23585c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ a0.a f23586d;

    public o(pc.l lVar, int i10, int i11, a0.a aVar) {
        this.f23583a = lVar;
        this.f23584b = i10;
        this.f23585c = i11;
        this.f23586d = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            pc.l lVar = this.f23583a;
            if (lVar != null) {
                int i10 = this.f23584b;
                int i11 = this.f23585c;
                String str = i11 > 0 ? "+" : aw.ky;
                lVar.invoke("Δ " + i10 + str + i11 + " channels  " + this.f23586d.f29889d);
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
