package jg;

import ah.c5;
import ah.i4;
import ah.s4;
import android.app.Activity;
import android.content.DialogInterface;
import android.os.Handler;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.util.List;
import java.util.Map;
import kg.g3;
import oh.p3;
import sh.a3;
import sh.d4;
import sh.e4;
import sh.g4;
import sh.w4;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25756a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25757b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25758c;

    public /* synthetic */ q0(int i10, Object obj, Object obj2) {
        this.f25756a = i10;
        this.f25757b = obj;
        this.f25758c = obj2;
    }

    /* JADX WARN: Type inference failed for: r10v1, types: [T, uh.g] */
    @Override // pc.a
    public final Object invoke() {
        String string;
        String str;
        int i10 = this.f25756a;
        int i11 = 14;
        int i12 = 1;
        Object obj = this.f25758c;
        Object obj2 = this.f25757b;
        switch (i10) {
            case 0:
                int i13 = StudioActivity.u;
                ((StudioActivity) obj2).q((StudioVideoView) obj);
                break;
            case 1:
                ((pc.l) obj2).invoke((ng.c) obj);
                break;
            case 2:
                ((nh.l) obj2).f29141a.s((String) obj);
                break;
            case 3:
                nh.a0.a((nh.a0.a) obj2, (nh.x) obj);
                break;
            case 4:
                ((oh.p1) obj2).W((jh.j) obj, false);
                break;
            case 5:
                lh.v vVar = (lh.v) obj2;
                sh.w0 w0Var = new sh.w0((sh.q1) obj, 2);
                String strY = g3.S1.y(true);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_pip_codec), new c5(w0Var, 4), 4);
                g3.f26686i.getClass();
                for (Map.Entry entry : ((Map) g3.f26732q.getValue()).entrySet()) {
                    String str2 = (String) entry.getKey();
                    int iIntValue = ((Number) entry.getValue()).intValue();
                    if (iIntValue == 0) {
                        string = "";
                    } else {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                    }
                    sh.h.d(hVar, string, null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(strY, str2)), false, null, null, false, new ag.a(3, str2, vVar), 64510);
                }
                hVar.g(vVar.f27973a);
                break;
            case 6:
                a3 a3Var = (a3) obj2;
                View view = (View) obj;
                cg.l lVar = cg.l.f5873i;
                lVar.getClass();
                cg.w wVarB = cg.k.b(lVar, null);
                if (wVarB != null && (str = wVarB.f5919c.get("list")) != null) {
                    List<String> listX = xc.n.X(str, new String[]{"^"}, 0, 6);
                    List<String> list = !listX.isEmpty() ? listX : null;
                    if (list != null) {
                        a3Var.f32692k = list;
                        cc.n nVar = ag.g0.f588c;
                        Integer num = -1;
                        long jLongValue = num.longValue();
                        a3.b bVar3 = new a3.b(view);
                        if (jLongValue <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(bVar3);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar3, jLongValue);
                        }
                    }
                }
                break;
            case 7:
                final g4 g4Var = (g4) obj2;
                cc.n nVar2 = g4Var.f32803l;
                Activity activity = (Activity) obj;
                w4 w4Var = g4Var.f32751b;
                if (w4Var == null) {
                    w4Var = null;
                }
                w4Var.findViewById(R.id.tv_guide_back).setAlpha(1.0f - (((int) g3.f26675f4.t(true)) / 100.0f));
                final kotlin.jvm.internal.w wVar = new kotlin.jvm.internal.w();
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                if (((Boolean) nVar2.getValue()).booleanValue()) {
                    ah.p1 p1Var = new ah.p1(wVar, i11);
                    w4 w4Var2 = g4Var.f32751b;
                    if (w4Var2 == null) {
                        w4Var2 = null;
                    }
                    RecyclerView recyclerView = (RecyclerView) w4Var2.findViewById(R.id.tv_guide_list);
                    w4 w4Var3 = g4Var.f32751b;
                    if (w4Var3 == null) {
                        w4Var3 = null;
                    }
                    TextView textView = (TextView) w4Var3.findViewById(R.id.tv_guide_category_selection);
                    w4 w4Var4 = g4Var.f32751b;
                    if (w4Var4 == null) {
                        w4Var4 = null;
                    }
                    FrameLayout frameLayout = (FrameLayout) w4Var4.findViewById(R.id.tv_guide_screen_root);
                    w4 w4Var5 = g4Var.f32751b;
                    if (w4Var5 == null) {
                        w4Var5 = null;
                    }
                    View viewFindViewById = w4Var5.findViewById(R.id.tv_guide_holder);
                    w4 w4Var6 = g4Var.f32751b;
                    if (w4Var6 == null) {
                        w4Var6 = null;
                    }
                    View viewFindViewById2 = w4Var6.findViewById(R.id.hide_button);
                    if (viewFindViewById2 != null) {
                        viewFindViewById2.setOnClickListener(new com.google.android.material.datepicker.p(g4Var, 5));
                    }
                    new p3(activity, recyclerView, textView, frameLayout, viewFindViewById, g4Var.o(activity), new oh.q(p1Var, g4Var, i12), new d4(p1Var, g4Var), new t(activity, i12));
                } else {
                    w4 w4Var7 = g4Var.f32751b;
                    if (w4Var7 == null) {
                        w4Var7 = null;
                    }
                    a0Var.f27018a = new uh.g(activity, new uh.i(w4Var7), g4Var.f32797e, g4Var.f32799g, g4Var.o(activity), new e4(wVar, g4Var), new hh.q(i12, wVar, g4Var), new s4(activity, 8), g4Var.f32802k);
                }
                if (!g4Var.f32797e && !((Boolean) nVar2.getValue()).booleanValue()) {
                    w4 w4Var8 = g4Var.f32751b;
                    if (w4Var8 == null) {
                        w4Var8 = null;
                    }
                    dc.a aVar = new dc.a(a0Var, 6);
                    Activity activity2 = w4Var8.f33341a;
                    BaseTopLevelActivity baseTopLevelActivity = activity2 instanceof BaseTopLevelActivity ? (BaseTopLevelActivity) activity2 : null;
                    if (baseTopLevelActivity != null) {
                        baseTopLevelActivity.n(String.valueOf(w4Var8.f33342b), aVar);
                    }
                    w4Var8.f33344d = true;
                }
                if (g4Var.j != null) {
                    w4 w4Var9 = g4Var.f32751b;
                    if (w4Var9 == null) {
                        w4Var9 = null;
                    }
                    w4Var9.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: sh.f4
                        @Override // android.content.DialogInterface.OnDismissListener
                        public final void onDismiss(DialogInterface dialogInterface) {
                            if (wVar.f27027a) {
                                return;
                            }
                            g4Var.j.invoke();
                        }
                    });
                }
                w4 w4Var10 = g4Var.f32751b;
                (w4Var10 != null ? w4Var10 : null).show();
                break;
            case 8:
                vh.r0 r0Var = (vh.r0) obj2;
                hh.f0.a(r0Var.f35981a, (ag.a0) obj, r0Var.f35982b.f29889d, new i4(r0Var, i11), new ah.f1(r0Var, 2));
                break;
            default:
                Activity activity3 = ((wh.e) obj).f36444a;
                boolean z10 = ((wh.t0) obj2).f36542d;
                String[] strArr = xa.j.f36808a;
                if (z10) {
                    boolean z11 = vh.m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.acc_can_no_buy_premium);
                    ah.a.f(8607114461184L, strArr);
                    vh.m1.B(activity3, string2, 5000);
                } else {
                    wh.s0 s0Var = wh.p0.f36523a;
                    ah.j jVar = (s0Var != null ? s0Var : null).f36535d;
                    if (jVar != null) {
                        jVar.invoke(activity3);
                    } else {
                        if (s0Var == null) {
                            s0Var = null;
                        }
                        s0Var.getClass();
                        boolean z12 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device);
                        ah.a.f(8675833937920L, strArr);
                        vh.m1.B(activity3, string3, null);
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
