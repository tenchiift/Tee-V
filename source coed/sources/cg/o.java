package cg;

import fh.i0;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class o implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5895a;

    public /* synthetic */ o(int i10) {
        this.f5895a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int iA;
        switch (this.f5895a) {
            case 0:
                oe.m mVar = (oe.m) obj;
                ((Byte) obj2).getClass();
                mVar.v();
                byte bV = mVar.v();
                int iR = mVar.r();
                ArrayList arrayList = new ArrayList(iR);
                for (int i10 = 0; i10 < iR; i10++) {
                    arrayList.add(new v.a(mVar.G(), mVar.v(), ((long) mVar.x()) * 1000, mVar.F(), mVar.x(), fg.d.c(mVar, bV)));
                }
                return new v(arrayList);
            case 1:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return String.valueOf(bVar.f22984b + iA);
            default:
                mg.v.a((ag.n) obj, (ng.e) obj2);
                return cc.r.f5602a;
        }
    }
}
