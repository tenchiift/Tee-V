package ch;

import cc.r;
import kg.j1;
import kotlin.jvm.internal.w;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5939a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5940b;

    public /* synthetic */ d(Object obj, int i10) {
        this.f5939a = i10;
        this.f5940b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        switch (this.f5939a) {
            case 0:
                j1 j1Var = (j1) this.f5940b;
                ((Integer) obj).getClass();
                ah.a.f(145419002707968L, xa.k.f36809a);
                j1Var.invoke(null);
                break;
            default:
                w wVar = (w) this.f5940b;
                Integer num = (Integer) obj;
                if (num != null && num.intValue() == 403) {
                    wVar.f27027a = true;
                } else if (num != null && num.intValue() == 404) {
                    wVar.f27027a = true;
                } else if (num != null && num.intValue() == 406) {
                    wVar.f27027a = true;
                }
                break;
        }
        return r.f5602a;
    }
}
