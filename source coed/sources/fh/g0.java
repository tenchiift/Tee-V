package fh;

import java.text.SimpleDateFormat;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22967a;

    public /* synthetic */ g0(int i10) {
        this.f22967a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        switch (this.f22967a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
                return ((SimpleDateFormat) vh.n.f35941b.f621b.get()).format(Long.valueOf(((long) (bVar.f22985c + iA)) * 1000));
            case 1:
                String[] strArr = xa.k.f36809a;
                ah.a.f(114976274513920L, strArr);
                ah.a.f(115032109088768L, strArr);
                studio.scillarium.ottnavigator.c.d0((studio.scillarium.ottnavigator.c) obj2);
                return cc.r.f5602a;
            default:
                studio.scillarium.ottnavigator.c.b0((studio.scillarium.ottnavigator.c) obj2, 2);
                return cc.r.f5602a;
        }
    }
}
