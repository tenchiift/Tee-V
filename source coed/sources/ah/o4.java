package ah;

import android.os.Handler;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o4 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f948a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f949b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f950c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f951d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f952e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Object f953f;

    public /* synthetic */ o4(d5 d5Var, int i10, String str, String str2, d5.a aVar) {
        this.f951d = d5Var;
        this.f950c = i10;
        this.f949b = str;
        this.f952e = str2;
        this.f953f = aVar;
    }

    public /* synthetic */ o4(ng.e eVar, uh.d dVar, String str, int i10, uh.b bVar) {
        this.f951d = eVar;
        this.f952e = dVar;
        this.f949b = str;
        this.f950c = i10;
        this.f953f = bVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f948a;
        Object obj = this.f953f;
        Object obj2 = this.f952e;
        Object obj3 = this.f951d;
        switch (i10) {
            case 0:
                String str = (String) obj2;
                ((d5) obj3).y(new jh.b(this.f949b, this.f950c + 11, str, 48, str), (d5.a) obj);
                break;
            default:
                uh.d dVar = (uh.d) obj2;
                List listA = uh.h.a((ng.e) obj3, dVar.f34808e, dVar.f34809f);
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                uh.a aVar = new uh.a(dVar, this.f949b, listA, this.f950c, (uh.b) obj);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(aVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
