package ch;

import ag.g0;
import ah.u1;
import ah.v;
import ah.x3;
import android.app.Activity;
import android.util.JsonReader;
import cc.r;
import java.io.IOException;
import java.io.Reader;
import jg.w;
import jh.a0;
import kg.g3;
import oh.d4;
import oh.p1;
import sh.g2;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import wh.t0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5952a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5953b;

    public /* synthetic */ j(Object obj, int i10) {
        this.f5952a = i10;
        this.f5953b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        Object objValueOf;
        switch (this.f5952a) {
            case 0:
                w wVar = (w) this.f5953b;
                o.a aVar = (o.a) obj;
                ah.a.f(145814139699200L, xa.k.f36809a);
                boolean z10 = aVar.f5964a;
                String str = aVar.f5965b;
                if (!z10 || str.length() == 0) {
                    wVar.invoke(null);
                    return r.f5602a;
                }
                cc.n nVar = ag.k.f605a;
                wVar.invoke(ag.k.j(str));
                return r.f5602a;
            case 1:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) this.f5953b;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, r>> jVar = studio.scillarium.ottnavigator.c.o0;
                cVar.Z();
                return r.f5602a;
            case 2:
                a0 a0Var = (a0) this.f5953b;
                cc.n nVar2 = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    try {
                        ag.k.g(jsonReaderE, new v(4, jsonReaderE, a0Var));
                        objValueOf = r.f5602a;
                        break;
                    } catch (Exception e10) {
                        cc.n nVar3 = g0.f588c;
                        g0.b(e10, jsonReaderE.toString());
                        objValueOf = Boolean.valueOf(a0Var.f25829b.f748a.add("ERROR: " + e10.getMessage() + " at " + jsonReaderE));
                        break;
                    }
                    jsonReaderE.close();
                    return objValueOf;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
            case 3:
                LauncherButtons launcherButtons = (LauncherButtons) this.f5953b;
                ah.a.f(112068581654528L, xa.k.f36809a);
                cc.n nVar4 = x3.f1092a;
                x3.f(launcherButtons.f33643a, new u1(launcherButtons, 5));
                return r.f5602a;
            case 4:
                ((p1) this.f5953b).W((jh.j) obj, true);
                return r.f5602a;
            case 5:
                sh.h.c cVar2 = (sh.h.c) obj;
                pc.a<r> aVar2 = ((g2) this.f5953b).f32794b;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                cVar2.a(g3.S2.l(true));
                return r.f5602a;
            case 6:
                Object obj2 = this.f5953b;
                studio.scillarium.ottnavigator.c cVar3 = (studio.scillarium.ottnavigator.c) obj;
                if (cVar3 == null) {
                    return null;
                }
                d4 d4Var = new d4();
                d4Var.f30240q0 = (jh.j) obj2;
                r rVar = r.f5602a;
                cVar3.l0("vod", d4Var, false, new jd.a());
                return r.f5602a;
            case 7:
                u1 u1Var = (u1) this.f5953b;
                t0 t0Var = wh.a.f36431a;
                wh.a.d(t0.c.a((String) obj));
                u1Var.invoke();
                return r.f5602a;
            default:
                uc.f fVar = (uc.f) obj;
                return ((CharSequence) this.f5953b).subSequence(fVar.f34756a, fVar.f34757b + 1).toString();
        }
    }
}
