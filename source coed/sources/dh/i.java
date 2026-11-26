package dh;

import ag.g0;
import ag.w;
import ah.d1;
import ah.e2;
import ah.j4;
import ah.q1;
import ah.r4;
import android.app.Activity;
import android.graphics.Typeface;
import android.os.Handler;
import android.text.TextUtils;
import android.widget.TextView;
import cc.n;
import cc.r;
import dc.b0;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;
import oh.d4;
import oh.h3;
import oh.k4;
import sh.a3;
import sh.h.i;
import sh.u1;
import sh.w4;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import vh.m1;
import wh.e.h;
import wh.k0;
import wh.k0.c;
import wh.p0;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21850a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21851b;

    public /* synthetic */ i(Object obj, int i10) {
        this.f21850a = i10;
        this.f21851b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        fg.c cVar;
        int i10 = this.f21850a;
        int i11 = 6;
        String[] strArr = k.f36809a;
        int i12 = 0;
        z = false;
        z = false;
        boolean z10 = false;
        int i13 = 1;
        Object obj = this.f21851b;
        switch (i10) {
            case 0:
                j jVar = (j) obj;
                if (jVar.f21852a && !jVar.f21853b) {
                    jVar.f21853b = true;
                    w wVar = vf.a.f35505a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                    vf.a.f35505a.f(bVarA);
                    if (vf.a.f35506b) {
                        vf.a.f35507c = new vf.b(bVarA);
                    }
                }
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                Activity activityA = studio.scillarium.ottnavigator.b.a.a().i().a();
                if (activityA != null && (activityA instanceof BaseTopLevelActivity)) {
                    n nVar = g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    j.b bVar3 = new j.b(activityA);
                    if (jLongValue <= 0) {
                        ((Handler) g0.f588c.getValue()).post(bVar3);
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(bVar3, jLongValue);
                    }
                }
                return r.f5602a;
            case 1:
                List<Integer> list = ((hh.g0) obj).f24050d.f24151c;
                return ((list == null || list.isEmpty()) ? 1 : 0) == 0 ? "Contact your provider!" : "";
            case 2:
                int i14 = StudioActivity.u;
                ((StudioActivity) obj).r();
                return r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.f.a aVar = ((studio.scillarium.ottnavigator.i) obj).f33616b.f33540c;
                jh.j jVar2 = (aVar != null ? aVar : null).f33567f;
                if (jVar2 != null && (cVar = jVar2.f25967c) != null && !cVar.n()) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 4:
                ((h3) obj).r();
                return r.f5602a;
            case 5:
                jh.j jVar3 = (jh.j) obj;
                e2 e2Var = e2.f761a;
                e2Var.getClass();
                e2.f768h.getClass();
                if (!jVar3.f25966b.f29091a) {
                    e2.f(e2Var, new j4(i12, jVar3));
                }
                return r.f5602a;
            case 6:
                d4 d4Var = (d4) obj;
                jh.j jVar4 = d4Var.f30236l0;
                if (jVar4 == null) {
                    jVar4 = null;
                }
                d4.V(d4Var, jVar4, null, 6);
                return r.f5602a;
            case 7:
                g3.a.c(g3.f26686i, g3.f26760u4, "list");
                ((k4) obj).f30410a.X(false);
                return r.f5602a;
            case 8:
                qh.a aVar2 = (qh.a) obj;
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.activate_by_id_number);
                ah.a.f(132985072386048L, strArr);
                new a3(string, true, null, 4).q(aVar2.f31822a, new q1(aVar2, i11), new r4(aVar2, 5));
                return r.f5602a;
            case 9:
                PlayerLayerOverlayView playerLayerOverlayView = (PlayerLayerOverlayView) obj;
                return new cc.j(playerLayerOverlayView.f33785q.getValue(), playerLayerOverlayView.f33786r.getValue());
            case 10:
                sh.h hVar = (sh.h) obj;
                w4 w4Var = hVar.f32807d.f32751b;
                hVar.f32818p = new sh.h.f(hVar, w4Var != null ? w4Var : null);
                hVar.b();
                n nVar2 = g0.f588c;
                Integer num2 = 50;
                long jLongValue2 = num2.longValue();
                sh.h.i iVar = hVar.new i();
                if (jLongValue2 <= 0) {
                    ((Handler) g0.f588c.getValue()).post(iVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(iVar, jLongValue2);
                }
                return r.f5602a;
            case 11:
                e2.f761a.getClass();
                e2.f767g.e(((sh.r) obj).f33210a, false);
                return r.f5602a;
            case 12:
                uh.d dVar = (uh.d) obj;
                TextView textView = new TextView(dVar.f34804a);
                textView.setEllipsize(TextUtils.TruncateAt.END);
                textView.setTextScaleX(0.9f);
                textView.setTypeface((Typeface) m1.f35932b.getValue());
                n nVar3 = dVar.f34814l;
                textView.setPadding(((Number) nVar3.getValue()).intValue(), 0, ((Number) nVar3.getValue()).intValue(), 0);
                textView.setGravity(8388611);
                textView.setBackgroundResource(R.drawable.bg_tvg_epg_vert);
                textView.setLines(2);
                textView.setClickable(true);
                textView.setFocusable(false);
                return textView;
            case 13:
                vg.g0.c((vg.g0) obj, b0.f(new cc.j(ah.a.f(67396626808832L, strArr), ah.a.f(67418101645312L, strArr)), new cc.j(ah.a.f(67473936220160L, strArr), ah.a.f(67504000991232L, strArr))), false, false, null, false, 62);
                return r.f5602a;
            case 14:
                p0.a.f36524a.e(null);
                p0.a.f36525b.e(null);
                wh.a.d(null);
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                d1.b(new u1(i13));
                p0.b();
                n nVar4 = g0.f588c;
                Integer num3 = -1;
                long jLongValue3 = num3.longValue();
                wh.e.h hVar2 = ((wh.e) obj).new h();
                if (jLongValue3 <= 0) {
                    ((Handler) g0.f588c.getValue()).post(hVar2);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(hVar2, jLongValue3);
                }
                return r.f5602a;
            default:
                n nVar5 = g0.f588c;
                Integer num4 = -1;
                long jLongValue4 = num4.longValue();
                k0.c cVar2 = ((k0) obj).new c();
                if (jLongValue4 <= 0) {
                    ((Handler) g0.f588c.getValue()).post(cVar2);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(cVar2, jLongValue4);
                }
                return r.f5602a;
        }
    }
}
