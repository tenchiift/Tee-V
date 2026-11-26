package cg;

import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5894a;

    public /* synthetic */ n(int i10) {
        this.f5894a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        switch (this.f5894a) {
            case 0:
                oe.m mVar = (oe.m) obj;
                ((Byte) obj2).getClass();
                byte bV = mVar.v();
                int iR = mVar.r();
                ArrayList arrayList = new ArrayList(iR);
                for (int i10 = 0; i10 < iR; i10++) {
                    arrayList.add(fg.d.c(mVar, bV));
                }
                return new t(arrayList);
            default:
                return mg.v.b((ag.m) obj, mg.t.b.f28448f, ((Byte) obj2).byteValue());
        }
    }
}
