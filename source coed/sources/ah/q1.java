package ah;

import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.speech.SpeechRecognizer;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import oh.i2.b;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f974a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f975b;

    public /* synthetic */ q1(Object obj, int i10) {
        this.f974a = i10;
        this.f975b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f974a;
        String[] strArr = xa.k.f36809a;
        int i11 = 0;
        Object obj = this.f975b;
        switch (i10) {
            case 0:
                vh.i1 i1Var = new vh.i1();
                List<ag.z<String, r>.a> listE = ((v1) obj).f1054c.e();
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : listE) {
                    if (!((r) ((ag.z.a) obj2).f631b).a()) {
                        arrayList.add(obj2);
                    }
                }
                int iC = dc.a0.c(dc.m.O(arrayList));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                int size = arrayList.size();
                while (i11 < size) {
                    Object obj3 = arrayList.get(i11);
                    i11++;
                    ag.z.a aVar = (ag.z.a) obj3;
                    linkedHashMap.put(aVar.f630a, ((r) aVar.f631b).b(i1Var));
                }
                cg.l.f5879p.a(new cg.w((fg.c) null, linkedHashMap, (cg.r) null, 11));
                return cc.r.f5602a;
            case 1:
                new sh.r2(((studio.scillarium.ottnavigator.i) obj).f33615a, null, null, null, 118);
                return cc.r.f5602a;
            case 2:
                e2.f761a.getClass();
                return i0.l(e2.f765e, (ng.c) obj, false, 30);
            case 3:
                oh.i2 i2Var = (oh.i2) obj;
                Activity activity = i2Var.f30361a;
                cc.n nVar = vh.p.f35950a;
                if (vh.p.g()) {
                    String str = Build.MANUFACTURER;
                    a.f(118021406326784L, strArr);
                    if (!xc.l.w(str, a.f(118077240901632L, strArr), true)) {
                        boolean z10 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.check_faq);
                        a.f(118111600640000L, strArr);
                        vh.m1.B(activity, string, 1000);
                    }
                }
                BaseTopLevelActivity baseTopLevelActivity = activity instanceof BaseTopLevelActivity ? (BaseTopLevelActivity) activity : null;
                if (baseTopLevelActivity != null) {
                    baseTopLevelActivity.f33632i.put(1014, new ch.m(i2Var, 4));
                }
                cc.n nVar2 = ag.g0.f588c;
                Integer num = 250;
                long jLongValue = num.longValue();
                oh.i2.b bVar2 = i2Var.new b();
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar2);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar2, jLongValue);
                }
                return cc.r.f5602a;
            case 4:
                boolean z11 = vh.m1.f35931a;
                sh.w4 w4Var = ((oh.h3) obj).f32751b;
                Context context = (w4Var != null ? w4Var : null).getContext();
                a.f(129854041227264L, strArr);
                return Integer.valueOf(vh.m1.c(R.attr.fg_normal, context));
            case 5:
                kg.g3.a.c(kg.g3.f26686i, kg.g3.f26760u4, "card_s");
                ((oh.k4) obj).f30410a.X(false);
                return cc.r.f5602a;
            case 6:
                ((qh.a) obj).a(null);
                return cc.r.f5602a;
            case 7:
                nh.u uVar = ((PlayerLayerOverlayView) obj).j;
                PlayerActivity playerActivity = (uVar != null ? uVar : null).f29189a;
                int i12 = PlayerActivity.O;
                playerActivity.w(true);
                return cc.r.f5602a;
            case 8:
                e2 e2Var = e2.f761a;
                e2Var.getClass();
                q5 q5Var = e2.f767g;
                fg.c cVarA = ((sh.r) obj).f33210a.A();
                q5Var.getClass();
                e2.f(e2Var, new l5(cVarA, q5Var));
                return cc.r.f5602a;
            case 9:
                pc.a aVar2 = (pc.a) obj;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
            case 10:
                return SpeechRecognizer.createSpeechRecognizer(((sh.q4) obj).f33202a);
            case 11:
                ((wh.k0) obj).b();
                return cc.r.f5602a;
            default:
                DpadRecyclerView dpadRecyclerView = (DpadRecyclerView) obj;
                int i13 = DpadRecyclerView.f21113a1;
                return new cb.h(dpadRecyclerView, new a1(dpadRecyclerView, 17));
        }
    }
}
