package ah;

import android.app.Activity;
import android.os.Build;
import android.os.Handler;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.util.List;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.c.e;
import studio.scillarium.ottnavigator.ui.views.OutlineTextView;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f912a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f913b;

    public /* synthetic */ m2(Object obj, int i10) {
        this.f912a = i10;
        this.f913b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v12 */
    /* JADX WARN: Type inference failed for: r5v13 */
    /* JADX WARN: Type inference failed for: r6v0, types: [android.util.AttributeSet, pc.a] */
    /* JADX WARN: Type inference failed for: r6v13, types: [ng.c] */
    /* JADX WARN: Type inference failed for: r6v14 */
    @Override // pc.a
    public final Object invoke() {
        String str;
        int i10 = this.f912a;
        int i11 = 3;
        String[] strArr = xa.k.f36809a;
        int i12 = 6;
        int i13 = 0;
        ?? r10 = 0;
        num = null;
        Integer num = null;
        Object obj = this.f913b;
        switch (i10) {
            case 0:
                return (String) obj;
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                a3.a aVarB = y2.a.a((studio.scillarium.ottnavigator.b) obj).b();
                if (aVarB != null) {
                    aVarB.clear();
                }
                return cc.r.f5602a;
            case 2:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                return ((studio.scillarium.ottnavigator.c) obj).new e();
            case 3:
                int i14 = StudioActivity.u;
                ((StudioActivity) obj).w();
                return cc.r.f5602a;
            case 4:
                studio.scillarium.ottnavigator.f fVar = ((studio.scillarium.ottnavigator.i) obj).f33616b;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks), (pc.a) r10, i12);
                int i15 = 4;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_video) + " (" + pg.e.b(fVar.f33542e, fVar.f33543f, 2).size() + ")", null, null, false, false, null, 2328, null, null, null, null, false, null, null, false, new ch.f(fVar, i15), 65470);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_audio) + " (" + pg.e.b(fVar.f33542e, fVar.f33543f, 1).size() + ")", null, null, false, false, null, 1405, null, null, null, null, false, null, null, false, new dh.g(fVar, i15), 65470);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub) + " (" + pg.e.b(fVar.f33542e, fVar.f33543f, 3).size() + ")", null, null, false, false, null, 873, null, null, null, null, false, null, null, false, new a1(fVar, i15), 65470);
                hVar.g(fVar.f33538a);
                return cc.r.f5602a;
            case 5:
                ((lh.f) obj).invoke();
                return cc.r.f5602a;
            case 6:
                ng.i iVar = (ng.i) obj;
                Object obj2 = iVar.j;
                if (obj2 != null) {
                    return obj2;
                }
                switch (iVar.f29074i.ordinal()) {
                    case 0:
                    case 1:
                    case 2:
                    case 4:
                    case 5:
                    case 6:
                        return 565;
                    case 3:
                    default:
                        return null;
                    case 7:
                    case 8:
                    case 9:
                        return 1311;
                    case 10:
                    case 11:
                    case 12:
                        return 742;
                    case 13:
                    case 14:
                    case 15:
                        return 845;
                    case 16:
                    case 17:
                    case 18:
                        return 1724;
                    case 19:
                    case 20:
                    case 21:
                        return 1229;
                    case 22:
                        return 337;
                    case 23:
                        return 729;
                }
            case 7:
                nh.d0 d0Var = (nh.d0) obj;
                PlayerLayerOverlayView playerLayerOverlayView = d0Var.f29107a.f29189a.f33406t;
                if (playerLayerOverlayView == null) {
                    playerLayerOverlayView = null;
                }
                playerLayerOverlayView.a(null);
                d0Var.f29107a.j(kg.e3.f26556e0);
                return cc.r.f5602a;
            case 8:
                og.a0.a aVar = (og.a0.a) obj;
                if (aVar.f29893h == null) {
                    return null;
                }
                ag.c0 c0VarA = ag.c0.a.a(6, a.f(99647536234496L, strArr), null);
                ag.c0.c(c0VarA, aVar.f29893h + ".m3u");
                return c0VarA.f570a.build();
            case 9:
                oh.i2 i2Var = (oh.i2) obj;
                Activity activity = i2Var.f30361a;
                if (Build.VERSION.SDK_INT < 29) {
                    String[] strArr2 = {"android.permission.READ_EXTERNAL_STORAGE"};
                    if (j0.a.a(activity, strArr2[0]) != 0) {
                        boolean z10 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        a3.c.e(R.string.error_require_file_permission_grant_and_try_again, activity, null);
                        h0.a.f(activity, strArr2, 1001);
                        return cc.r.f5602a;
                    }
                }
                ag.g0.d(new og.h0(i11, new sh.x(activity), i2Var));
                return cc.r.f5602a;
            case 10:
                ((oh.h3) obj).r();
                return cc.r.f5602a;
            case 11:
                oh.p3 p3Var = (oh.p3) obj;
                ng.c cVar = p3Var.j;
                ag.g0.d(new oh.m3(cVar != null ? cVar : 0, new sh.x(p3Var.f30528a), p3Var, 0 == true ? 1 : 0));
                return cc.r.f5602a;
            case 12:
                kg.g3.a.c(kg.g3.f26686i, kg.g3.f26760u4, "vert");
                ((oh.k4) obj).f30410a.X(false);
                return cc.r.f5602a;
            case 13:
                ((lh.f) obj).invoke();
                return cc.r.f5602a;
            case 14:
                OutlineTextView outlineTextView = (OutlineTextView) obj;
                int i16 = OutlineTextView.f33746d;
                float fMax = 1.0f;
                if (!outlineTextView.isInEditMode()) {
                    Integer num2 = studio.scillarium.ottnavigator.a.f33456i;
                    if (num2 != null && num2.intValue() > 0) {
                        num = num2;
                    }
                    fMax = num == null ? 0.0f : Math.max((num.intValue() / 100.0f) * outlineTextView.getTextSize() * 0.08f, 1.0f);
                }
                return Float.valueOf(fMax);
            case 15:
                ((sh.r) obj).a();
                return cc.r.f5602a;
            case 16:
                ((sh.g2) obj).a();
                return cc.r.f5602a;
            case 17:
                sh.r2 r2Var = (sh.r2) obj;
                cg.l lVar = cg.l.f5872h;
                lVar.getClass();
                cg.w wVarB = cg.k.b(lVar, null);
                if (wVarB != null && (str = wVarB.f5919c.get("list")) != null) {
                    List<String> listX = xc.n.X(str, new String[]{"^"}, 0, 6);
                    List<String> list = listX.isEmpty() ? null : listX;
                    if (list != null) {
                        r2Var.f33226m = list;
                        cc.n nVar = ag.g0.f588c;
                        Integer num3 = -1;
                        long jLongValue = num3.longValue();
                        sh.u2 u2Var = new sh.u2(r2Var);
                        if (jLongValue <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(u2Var);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(u2Var, jLongValue);
                        }
                    }
                }
                return cc.r.f5602a;
            case 18:
                return ((sh.b3.a) obj).findViewById(R.id.content_wrapper);
            case 19:
                Activity activity2 = ((sh.q4) obj).f33202a;
                OutlineTextView outlineTextView2 = new OutlineTextView(activity2, r10, i12, i13);
                boolean z11 = vh.m1.f35931a;
                outlineTextView2.setTextSize(0, vh.m1.d(R.attr.font_huge, activity2));
                outlineTextView2.setTypeface(k0.h.b(R.font.clear, activity2));
                return outlineTextView2;
            case 20:
                return Integer.valueOf(((Number) ((uh.d) obj).f34812i.getValue()).intValue() / 30);
            case 21:
                og.a0.a aVar2 = ((vg.t) obj).f30064a;
                if ((aVar2 != null ? aVar2 : null).f29890e == null) {
                    return null;
                }
                String strE = (aVar2 != null ? aVar2 : null).f29890e;
                if (strE == null) {
                    strE = "";
                }
                a.f(11901354377216L, strArr);
                if (!xc.n.y(strE, a.f(11918534246400L, strArr), false)) {
                    strE = androidx.appcompat.widget.y.e(et.f14871a, strE);
                }
                return strE;
            case 22:
                boolean z12 = vh.m1.f35931a;
                vh.m1.k((Activity) obj, "Help with provider template");
                return cc.r.f5602a;
            case 23:
                ((wh.k0) obj).b();
                return cc.r.f5602a;
            default:
                wh.p0.b();
                ((wh.c0) obj).invoke();
                return cc.r.f5602a;
        }
    }
}
