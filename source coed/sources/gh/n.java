package gh;

import ag.y;
import java.util.List;
import og.a0;

/* JADX INFO: loaded from: classes4.dex */
public final class n implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l f23581a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ y<cc.j<Integer, List<ng.e>>> f23582b;

    public n(l lVar, y<cc.j<Integer, List<ng.e>>> yVar) {
        this.f23581a = lVar;
        this.f23582b = yVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws InterruptedException {
        int i10 = 0;
        for (Object obj2 : (List) obj) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                dc.l.N();
                throw null;
            }
            a0.a aVar = (a0.a) obj2;
            if (i10 > 0) {
                Integer num = 1;
                double d10 = 1000L;
                Thread.sleep(((long) (num.doubleValue() * d10)) + ((long) (((double) i10) * 0.5d * d10)));
            }
            cc.j<Integer, List<ng.e>> jVarB = this.f23581a.b(aVar);
            if (jVarB != null) {
                this.f23582b.add(jVarB);
            }
            i10 = i11;
        }
        return null;
    }
}
