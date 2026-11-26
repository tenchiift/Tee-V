package ah;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Handler;
import java.util.LinkedHashSet;
import java.util.concurrent.CopyOnWriteArrayList;
import qh.a.h;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.search.GlobalSearchProvider;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i4 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f847a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f848b;

    public /* synthetic */ i4(Object obj, int i10) {
        this.f847a = i10;
        this.f848b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f847a) {
            case 0:
                a.h((LinkedHashSet) this.f848b);
                return cc.r.f5602a;
            case 1:
                GlobalSearchProvider globalSearchProvider = (GlobalSearchProvider) this.f848b;
                String[] strArr = GlobalSearchProvider.f33624d;
                Context context = globalSearchProvider.getContext();
                return a9.a.d(context != null ? context.getPackageName() : null, ".search");
            case 2:
                studio.scillarium.ottnavigator.b bVar = (studio.scillarium.ottnavigator.b) this.f848b;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                int i10 = 2;
                if ((bVar.g().length >= 2 ? bVar.g()[1] : -1) != a4.b.i(bVar.f(), bVar.j() + ((Object) bVar.getApplicationInfo().loadLabel(bVar.getPackageManager())))) {
                    int i11 = 1048576 | jg.a.f25653b;
                    if (i11 != jg.a.f25653b) {
                        jg.a.f25653b = i11;
                        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                        d1.b(new bg.d(i10));
                    }
                    e2.i(e2.f761a);
                }
                return cc.r.f5602a;
            case 3:
                ((jg.y) this.f848b).invoke();
                return cc.r.f5602a;
            case 4:
                ((kg.g1) this.f848b).invoke();
                return cc.r.f5602a;
            case 5:
                pc.a<cc.r> aVar = ((kg.k) this.f848b).j;
                if (aVar != null) {
                    aVar.invoke();
                }
                return cc.r.f5602a;
            case 6:
                ((kg.i3) this.f848b).a();
                return cc.r.f5602a;
            case 7:
                ((oh.p1) this.f848b).V();
                return cc.r.f5602a;
            case 8:
                ((b0) this.f848b).invoke("upl");
                return cc.r.f5602a;
            case 9:
                oh.d4 d4Var = ((oh.k4) this.f848b).f30410a;
                d4Var.f30241r0 = !d4Var.f30241r0;
                d4Var.X(true);
                return cc.r.f5602a;
            case 10:
                qh.a aVar2 = (qh.a) this.f848b;
                aVar2.f31823b.d();
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                qh.a.h hVar = aVar2.new h();
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(hVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(hVar, jLongValue);
                }
                return cc.r.f5602a;
            case 11:
                String str = (String) this.f848b;
                int i12 = PlayerHud.f33750v;
                kg.g3.a.c(kg.g3.f26686i, kg.g3.f26647a1, str);
                return cc.r.f5602a;
            case 12:
                return ((androidx.appcompat.app.w) this.f848b).findViewById(R.id.content_wrapper);
            case 13:
                TypedArray typedArrayObtainStyledAttributes = ((sh.p3) this.f848b).f33086a.obtainStyledAttributes(new int[]{R.attr.fg_normal, R.attr.fg_highlight});
                int color = typedArrayObtainStyledAttributes.getColor(0, -1);
                int color2 = typedArrayObtainStyledAttributes.getColor(1, -1);
                typedArrayObtainStyledAttributes.recycle();
                return new cc.j(Integer.valueOf(color), Integer.valueOf(color2));
            case 14:
                ((vh.r0) this.f848b).e();
                return cc.r.f5602a;
            default:
                return new wh.r0((wh.s0) this.f848b);
        }
    }
}
