package mh;

import ah.e2;
import ah.i0;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import og.a0;
import vh.r0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28473a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f28474b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f28475c;

    public /* synthetic */ i(int i10, p pVar) {
        this.f28475c = pVar;
        this.f28474b = i10;
    }

    public /* synthetic */ i(int i10, r0 r0Var) {
        this.f28474b = i10;
        this.f28475c = r0Var;
    }

    @Override // pc.a
    public final Object invoke() throws IOException {
        switch (this.f28473a) {
            case 0:
                ((p) this.f28475c).g(this.f28474b - 1);
                break;
            default:
                r0 r0Var = (r0) this.f28475c;
                a0.a aVar = r0Var.f35982b;
                int i10 = this.f28474b;
                String[] strArr = xa.k.f36809a;
                if (i10 < 0) {
                    aVar.f29897m.i(ah.a.f(10617159155712L, strArr), null);
                } else {
                    aVar.f29897m.i(ah.a.f(10634339024896L, strArr), String.valueOf(i10));
                }
                r0.d(null);
                r0Var.e();
                if (i10 > 0) {
                    e2.f761a.getClass();
                    int i11 = 0;
                    List listL = i0.l(e2.f765e, null, false, 51);
                    ArrayList arrayList = new ArrayList();
                    for (Object obj : listL) {
                        if (((ng.e) obj).f29054m == aVar.f29886a) {
                            arrayList.add(obj);
                        }
                    }
                    int size = arrayList.size();
                    while (i11 < size) {
                        Object obj2 = arrayList.get(i11);
                        i11++;
                        ((ng.e) obj2).f29052k = true;
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
