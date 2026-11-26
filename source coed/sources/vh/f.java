package vh;

import android.app.Activity;
import android.os.Handler;
import android.util.Base64;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f35839a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f35840b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f35841c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ String f35842d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ pc.a f35843e;

    public /* synthetic */ f(String str, boolean z10, Activity activity, String str2, pc.a aVar) {
        this.f35839a = str;
        this.f35840b = z10;
        this.f35841c = activity;
        this.f35842d = str2;
        this.f35843e = aVar;
    }

    @Override // pc.a
    public final Object invoke() {
        og.a0.a aVar;
        String str = this.f35839a;
        boolean z10 = this.f35840b;
        Activity activity = this.f35841c;
        String str2 = this.f35842d;
        pc.a aVar2 = this.f35843e;
        Integer num = -1;
        Object obj = null;
        try {
            byte[] bArrV = ag.w.v(ag.v.f619a, Base64.decode(str, 11));
            if (bArrV == null) {
                aVar = null;
            } else {
                String str3 = new String(bArrV, xc.a.f36811b);
                og.a0 a0Var = og.a0.f29882a;
                aVar = (og.a0.a) dc.s.c0(og.a0.c(str3));
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        if (aVar == null) {
            cc.n nVar = ag.g0.f588c;
            long jLongValue = num.longValue();
            h hVar = new h(activity);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(hVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(hVar, jLongValue);
            }
            return cc.r.f5602a;
        }
        og.a0 a0Var2 = og.a0.f29882a;
        og.v vVarP = og.a0.p(aVar.f29888c);
        if (vVarP == null) {
            cc.n nVar2 = ag.g0.f588c;
            long jLongValue2 = num.longValue();
            i iVar = new i(activity);
            if (jLongValue2 <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(iVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(iVar, jLongValue2);
            }
            return cc.r.f5602a;
        }
        cc.n nVar3 = ag.g0.f588c;
        aVar.f29886a = Math.abs(((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) - 1562871850);
        aVar.f29895k = true;
        aVar.f29896l = vVarP;
        for (Object obj2 : (Iterable) og.a0.f29883b) {
            if (kotlin.jvm.internal.l.a(((og.a0.a) obj2).f29889d, str2)) {
                obj = obj2;
                break;
            }
        }
        og.a0.a aVar3 = (og.a0.a) obj;
        if (aVar3 != null) {
            og.a0 a0Var3 = og.a0.f29882a;
            g3.f26686i.getClass();
            a0Var3.n(aVar3, g3.a.f());
        }
        if (z10) {
            for (og.a0.a aVar4 : og.a0.f29884c) {
                aVar4.f29895k = false;
                og.a0 a0Var4 = og.a0.f29882a;
                g3.f26686i.getClass();
                a0Var4.o(aVar4, g3.a.f());
            }
        }
        cc.n nVar4 = ag.g0.f588c;
        long jLongValue3 = num.longValue();
        j jVar = new j(aVar, vVarP, aVar2, activity);
        if (jLongValue3 <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(jVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(jVar, jLongValue3);
        }
        return cc.r.f5602a;
    }
}
