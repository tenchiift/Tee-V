package ig;

import ag.g0;
import android.os.Handler;
import cc.n;
import cc.r;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24577a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.a f24578b;

    public /* synthetic */ b(pc.a aVar, int i10) {
        this.f24577a = i10;
        this.f24578b = aVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f24577a) {
            case 0:
                pc.a aVar = this.f24578b;
                n nVar = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                c cVar = new c(aVar);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(cVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(cVar, jLongValue);
                }
                break;
            default:
                pc.a aVar2 = this.f24578b;
                if (wh.a.f36431a != null) {
                    aVar2.invoke();
                }
                break;
        }
        return r.f5602a;
    }
}
