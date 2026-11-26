package cg;

import ag.g0;
import fh.i0;
import java.text.SimpleDateFormat;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class m implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5893a;

    public /* synthetic */ m(int i10) {
        this.f5893a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        switch (this.f5893a) {
            case 0:
                ((Byte) obj2).getClass();
                cc.n nVar = r.a.f5899c;
                return null;
            default:
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
                cc.n nVar2 = g0.f588c;
                return ((SimpleDateFormat) vh.n.f35941b.f621b.get()).format(Long.valueOf((((long) iA) * 1000) + System.currentTimeMillis() + g0.f586a));
        }
    }
}
