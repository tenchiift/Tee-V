package mg;

import ag.g0;
import android.os.Handler;
import java.util.ArrayList;
import kotlin.jvm.internal.w;
import kotlin.jvm.internal.y;
import og.h0;
import oh.p1;
import sh.x;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28357a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f28358b;

    public /* synthetic */ c(Object obj, int i10) {
        this.f28357a = i10;
        this.f28358b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f28357a;
        Object obj2 = this.f28358b;
        switch (i10) {
            case 0:
                ((sh.h.c) obj).a(((w) obj2).f27027a);
                return cc.r.f5602a;
            case 1:
                ((ArrayList) obj2).add((String) obj);
                return cc.r.f5602a;
            case 2:
                p1 p1Var = (p1) obj2;
                g0.d(new h0(2, p1Var, new x(p1Var.K())));
                return cc.r.f5602a;
            case 3:
                y yVar = (y) obj2;
                String str = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(67791763800064L, strArr);
                boolean z10 = false;
                if (yVar.f27029a > 0 && !xc.n.y(str, ah.a.f(67800353734656L, strArr), false)) {
                    yVar.f27029a--;
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            default:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                cc.n nVar = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                wh.n nVar2 = new wh.n(zBooleanValue, (wh.e) obj2);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(nVar2);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(nVar2, jLongValue);
                }
                return cc.r.f5602a;
        }
    }
}
