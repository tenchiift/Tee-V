package ah;

import android.app.Activity;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f958a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f959b;

    public /* synthetic */ p1(Object obj, int i10) {
        this.f958a = i10;
        this.f959b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        JSONObject jSONObjectC;
        JSONObject jSONObjectV;
        int i10 = this.f958a;
        int i11 = 3;
        String[] strArr = xa.k.f36809a;
        int i12 = 2;
        int i13 = 0;
        int i14 = 1;
        Object obj = this.f959b;
        switch (i10) {
            case 0:
                vh.i1 i1Var = new vh.i1();
                List<ag.z<String, m1>.a> listE = ((v1) obj).f1053b.e();
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : listE) {
                    if (!((m1) ((ag.z.a) obj2).f631b).c()) {
                        arrayList.add(obj2);
                    }
                }
                int iC = dc.a0.c(dc.m.O(arrayList));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                int size = arrayList.size();
                while (i13 < size) {
                    Object obj3 = arrayList.get(i13);
                    i13++;
                    ag.z.a aVar = (ag.z.a) obj3;
                    linkedHashMap.put(aVar.f630a, ((m1) aVar.f631b).g(i1Var));
                }
                cg.l.f5878o.a(new cg.w((fg.c) null, linkedHashMap, (cg.r) null, 11));
                return cc.r.f5602a;
            case 1:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                ((studio.scillarium.ottnavigator.c) obj).m0(true, false);
                return cc.r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.i iVar = (studio.scillarium.ottnavigator.i) obj;
                ag.g0.d(new jg.y0(i14, iVar, new sh.x(iVar.f33615a)));
                return cc.r.f5602a;
            case 3:
                pc.a<cc.r> aVar2 = ((kg.k) obj).j;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
            case 4:
                String str = ((og.a0.a) obj).f29893h;
                if (str == null) {
                    return null;
                }
                ag.c0 c0VarA = ag.c0.a.a(4, a.f(100407745445888L, strArr), null);
                ag.c0.c(c0VarA, a.f(100463580020736L, strArr));
                ag.c0.c(c0VarA, a.f(100502234726400L, strArr));
                ag.c0.c(c0VarA, str.concat(".m3u"));
                return c0VarA.f570a.build();
            case 5:
                ArrayList arrayList2 = (ArrayList) obj;
                int size2 = arrayList2.size();
                if (size2 == 0) {
                    return null;
                }
                if (size2 == 1) {
                    return (qg.d) dc.s.b0(arrayList2);
                }
                final fh.c0 c0Var = new fh.c0(i12);
                qg.d dVar = (qg.d) dc.s.b0(dc.s.r0(arrayList2, new Comparator() { // from class: og.g0
                    @Override // java.util.Comparator
                    public final int compare(Object obj4, Object obj5) {
                        return ((Number) c0Var.invoke(obj4, obj5)).intValue();
                    }
                }));
                cc.n nVar = ag.g0.f588c;
                return dVar;
            case 6:
                e2.f761a.getClass();
                return i0.l(e2.f765e, (ng.c) obj, false, 62);
            case 7:
                ((hh.k) obj).invoke();
                return cc.r.f5602a;
            case 8:
                jh.j jVar2 = (jh.j) obj;
                e2.f761a.getClass();
                d5 d5Var = e2.f768h;
                d5Var.x(jVar2, !d5Var.z(jVar2));
                return cc.r.f5602a;
            case 9:
                oh.i2 i2Var = (oh.i2) obj;
                i2Var.f30362b.s(i2Var.f30361a, null);
                return cc.r.f5602a;
            case 10:
                kg.g3.a.c(kg.g3.f26686i, kg.g3.f26760u4, "card");
                ((oh.k4) obj).f30410a.X(false);
                return cc.r.f5602a;
            case 11:
                mg.s sVar = ((qh.a) obj).f31824c;
                og.a0 a0Var = og.a0.f29882a;
                sVar.invoke(og.a0.p(a.f(133049496895488L, strArr)));
                return cc.r.f5602a;
            case 12:
                boolean z10 = vh.m1.f35931a;
                Activity activity = ((sh.h) obj).f32811h;
                int iC2 = vh.m1.c(R.attr.fg_normal, activity != null ? activity : null);
                return Arrays.asList(Integer.valueOf(iC2), -6229856, -1007456, Integer.valueOf((int) ((((long) iC2) & 16777215) | 2684354560L)));
            case 13:
                ag.g0.d(new gh.k((sh.r) obj, 10));
                return cc.r.f5602a;
            case 14:
                ((kotlin.jvm.internal.w) obj).f27027a = true;
                return cc.r.f5602a;
            case 15:
                uh.g gVar = (uh.g) obj;
                if (!gVar.f34827h && !gVar.f34828i) {
                    i11 = 4;
                } else if (gVar.j) {
                    i11 = 2;
                }
                return Integer.valueOf(i11);
            case 16:
                vg.g0 g0Var = (vg.g0) obj;
                String strC = vg.g0.c(g0Var, dc.b0.f(new cc.j(a.f(67035849555968L, strArr), a.f(67057324392448L, strArr)), new cc.j(a.f(67113158967296L, strArr), a.f(67143223738368L, strArr))), false, false, null, false, 62);
                String str2 = ag.h0.E(strC) != null ? strC : null;
                if (str2 == null || (jSONObjectC = ag.h0.C(str2)) == null || (jSONObjectV = ag.h0.v(jSONObjectC, a.f(67203353280512L, strArr))) == null) {
                    return cc.r.f5602a;
                }
                g0Var.p(jSONObjectV);
                return cc.r.f5602a;
            default:
                return ((vg.m0) obj).O();
        }
    }
}
