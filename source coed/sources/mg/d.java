package mg;

import ag.g0;
import ah.s4;
import android.app.Activity;
import android.os.Handler;
import java.util.Collections;
import sh.x;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ n f28359a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ x f28360b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f28361c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ h f28362d;

    public /* synthetic */ d(n nVar, x xVar, Activity activity, h hVar) {
        this.f28359a = nVar;
        this.f28360b = xVar;
        this.f28361c = activity;
        this.f28362d = hVar;
    }

    @Override // pc.a
    public final Object invoke() {
        String strC = new r().c(this.f28359a);
        x xVar = this.f28360b;
        Activity activity = this.f28361c;
        h hVar = this.f28362d;
        String strC2 = null;
        if (strC == null) {
            xVar.b();
            boolean z10 = m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            a3.c.e(R.string.nothing_to_backup, activity, null);
            cc.n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            i iVar = new i(hVar);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(iVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(iVar, jLongValue);
            }
            return cc.r.f5602a;
        }
        if (hVar.f28376b) {
            new ch.o();
            fh.f fVar = new fh.f(hVar, activity, xVar, 3);
            String[] strArr = xa.k.f36809a;
            ah.a.f(144087562846208L, strArr);
            ah.a.f(144109037682688L, strArr);
            ch.o.a(new zf.a((String) null, ah.a.f(144121922584576L, strArr), Collections.singletonMap(ah.a.f(144177757159424L, strArr), strC), true), new ch.k(fVar, 0), new s4(fVar, 1));
        } else {
            if (hVar.f28377c) {
                bg.f fVar2 = bg.f.f4679a;
                String str = hVar.f28378d;
                if (str == null) {
                    str = "";
                }
                strC2 = bg.f.c(str, strC, 56, null);
            }
            hVar.d(activity, strC2, xVar);
        }
        return cc.r.f5602a;
    }
}
