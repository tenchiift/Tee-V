package dh;

import ag.a0;
import ag.g0;
import ah.c5;
import ah.m1;
import ah.v1;
import android.app.Activity;
import android.app.Dialog;
import android.os.Handler;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.appcompat.widget.y;
import cc.n;
import cc.r;
import com.ctc.wstx.cfg.XmlConsts;
import java.util.Arrays;
import jg.t1;
import kg.a2;
import kg.e2;
import kg.f2;
import kg.g3;
import kg.o1;
import kg.q1;
import kg.r1;
import kg.u2;
import kg.x1;
import kg.z0;
import oh.h3;
import oh.k4;
import oh.n2;
import pc.p;
import sh.b2;
import sh.p3;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import vh.b0;
import xa.k;
import xc.l;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21848a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21849b;

    public /* synthetic */ h(Object obj, int i10) {
        this.f21848a = i10;
        this.f21849b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f21848a;
        String[] strArr = k.f36809a;
        int i11 = 1;
        Object obj = this.f21849b;
        switch (i10) {
            case 0:
                j jVar = (j) obj;
                j.a aVar = (studio.scillarium.ottnavigator.a.f33453f || studio.scillarium.ottnavigator.a.f33452e) ? new j.a() : new d();
                ah.a.f(26396869001216L, strArr);
                aVar.f21858a = jVar;
                return aVar;
            case 1:
                cc.j<Long, ? extends p<? super Activity, ? super studio.scillarium.ottnavigator.c, r>> jVar2 = studio.scillarium.ottnavigator.c.o0;
                ((studio.scillarium.ottnavigator.c) obj).m0(true, false);
                return r.f5602a;
            case 2:
                int i12 = StudioActivity.u;
                new u2(false, new e2(14), null, null, null, null, null, null, null, null, null, null, null, Arrays.asList(new z0(false, new a2(15), null, null, new x1(null == true ? 1 : 0), null, null, g3.A3, null, new o1(17), null, null, null, null, null, null, false, null, false, false, false, false, 8387949), new z0(false, new q1(17), null, null, new cg.g(22), null, null, g3.B3, null, new r1(17), null, null, null, null, new f2(14), null, false, null, false, false, false, false, 8371565)), null, null, false, null, false, false, false, false, 8380413).a((StudioActivity) obj, null);
                return r.f5602a;
            case 3:
                n nVar = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                t1 t1Var = new t1((studio.scillarium.ottnavigator.i) obj);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(t1Var);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(t1Var, jLongValue);
                }
                return r.f5602a;
            case 4:
                pc.a<r> aVar2 = ((kg.k) obj).j;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return r.f5602a;
            case 5:
                ((sh.z0) obj).invoke();
                return r.f5602a;
            case 6:
                ((mh.p) obj).g(0);
                return r.f5602a;
            case 7:
                m1 m1VarQ = ((ng.e) obj).q();
                m1VarQ.getClass();
                Boolean bool = m1VarQ.f910s;
                m1VarQ.f910s = Boolean.valueOf(!(bool != null ? bool.booleanValue() : false));
                r rVar = r.f5602a;
                ah.e2.f761a.getClass();
                v1 v1Var = ah.e2.f769i;
                v1Var.getClass();
                n nVar2 = g0.f588c;
                v1Var.f1057f.a();
                return r.f5602a;
            case 8:
                ((h3) obj).r();
                return r.f5602a;
            case 9:
                ah.e2 e2Var = ah.e2.f761a;
                e2Var.getClass();
                ah.e2.f768h.getClass();
                ah.e2.f(e2Var, new c5((jh.j) obj, null == true ? 1 : 0));
                return r.f5602a;
            case 10:
                g3.a.c(g3.f26686i, g3.f26782y4, XmlConsts.XML_SA_NO);
                ((k4) obj).f30410a.X(false);
                return r.f5602a;
            case 11:
                qh.a aVar3 = (qh.a) obj;
                h3 h3Var = aVar3.f31823b;
                Activity activity = aVar3.f31822a;
                h3Var.getClass();
                ah.a.f(129523328745472L, strArr);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_add_provider);
                ah.a.f(129566278418432L, strArr);
                n nVar3 = b0.f35783a;
                String strF = vh.k.f();
                ah.a.f(129630702927872L, strArr);
                String strE = y.e("https://app.ott-nav.com/service/addprovider?device=", l.t(b0.a(strF), ah.a.f(129690832470016L, strArr), ah.a.f(129699422404608L, strArr), false));
                Integer num2 = 3;
                new b2(string, strE, false, new a0((long) (num2.doubleValue() * 1000)), new n2(i11, activity, h3Var)).m(activity);
                return r.f5602a;
            case 12:
                sh.h.f fVar = ((sh.h) obj).f32818p;
                if (fVar == null) {
                    fVar = null;
                }
                ViewParent parent = fVar.f32862g.getParent();
                if (parent instanceof ViewGroup) {
                    return (ViewGroup) parent;
                }
                return null;
            case 13:
                ah.e2.f761a.getClass();
                ah.e2.f767g.e(((sh.r) obj).f33210a, true);
                return r.f5602a;
            case 14:
                return ((sh.q1) obj).f33159e.f29190b.f29045c;
            case 15:
                return ((Dialog) obj).findViewById(R.id.search_root_layer);
            case 16:
                p3.h((p3) obj, null, null, null, null, 31);
                return r.f5602a;
            default:
                ((wh.e) obj).a(null, null, null);
                return r.f5602a;
        }
    }
}
