package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import android.util.SparseIntArray;
import com.applovin.impl.v8;
import j$.util.concurrent.ConcurrentHashMap;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1047a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1048b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1049c;

    public /* synthetic */ v(int i10, Object obj, Object obj2) {
        this.f1047a = i10;
        this.f1048b = obj;
        this.f1049c = obj2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r20v0 */
    /* JADX WARN: Type inference failed for: r2v20, types: [jh.a0] */
    /* JADX WARN: Type inference failed for: r2v21, types: [jh.a0] */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v33 */
    /* JADX WARN: Type inference failed for: r2v34 */
    /* JADX WARN: Type inference failed for: r2v35 */
    /* JADX WARN: Type inference failed for: r4v11, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r7v17, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r8v0, types: [pc.a] */
    /* JADX WARN: Type inference failed for: r8v18, types: [jh.a0$b] */
    /* JADX WARN: Type inference failed for: r8v19 */
    /* JADX WARN: Type inference failed for: r8v21 */
    /* JADX WARN: Type inference failed for: r8v32 */
    /* JADX WARN: Type inference failed for: r8v33 */
    @Override // pc.a
    public final Object invoke() throws Throwable {
        String str;
        int i10 = 2;
        ?? r10 = 0;
        switch (this.f1047a) {
            case 0:
                i0 i0Var = (i0) this.f1048b;
                ng.c cVar = (ng.c) this.f1049c;
                ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap = i0Var.f824b.f832c;
                String lowerCase = cVar.f29018b;
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                return (Set) concurrentHashMap.get(lowerCase);
            case 1:
                HashMap map = (HashMap) this.f1048b;
                Integer num = (Integer) this.f1049c;
                for (Map.Entry entry : map.entrySet()) {
                    ng.e eVar = (ng.e) entry.getKey();
                    int iIntValue = ((Number) entry.getValue()).intValue();
                    fg.b bVar = s0.f1009a;
                    fg.b bVar2 = bVar != null ? bVar : null;
                    String str2 = eVar.f29043a;
                    long jP = eVar.p() - ag.h0.r(1);
                    cc.n nVar = ag.g0.f588c;
                    List<fg.c> listC = bVar2.c(jP, androidx.appcompat.app.q.b(2, System.currentTimeMillis() + ag.g0.f586a), str2);
                    ArrayList arrayList = new ArrayList(dc.m.O(listC));
                    for (fg.c cVar2 : listC) {
                        ag.a0 a0VarC = hh.f0.c(Integer.valueOf(iIntValue));
                        long j = -(a0VarC != null ? a0VarC.f565a : 0L);
                        ag.a0 a0VarC2 = hh.f0.c(num);
                        arrayList.add(fg.c.b(cVar2, null, new ag.a0(j + (a0VarC2 != null ? a0VarC2.f565a : 0L)), 1));
                    }
                    List listX0 = dc.s.x0(arrayList);
                    fg.b bVar3 = s0.f1009a;
                    if (bVar3 == null) {
                        bVar3 = null;
                    }
                    fg.b.d(bVar3, eVar.f29043a, listX0, true, 16);
                }
                cc.n nVar2 = ag.g0.f588c;
                Integer num2 = -1;
                long jLongValue = num2.longValue();
                v0.b bVar4 = new v0.b();
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar4);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar4, jLongValue);
                }
                return cc.r.f5602a;
            case 2:
                SparseIntArray sparseIntArray = (SparseIntArray) this.f1048b;
                pc.l lVar = (pc.l) this.f1049c;
                SparseIntArray sparseIntArray2 = new SparseIntArray();
                e2.f761a.getClass();
                e2.f765e.i(null, new b0(sparseIntArray2, 1));
                for (og.a0.a aVar : og.a0.f29884c) {
                    int i11 = sparseIntArray.get(aVar.f29886a, 0);
                    int i12 = sparseIntArray2.get(aVar.f29886a, 0);
                    int i13 = i12 - i11;
                    if (i11 != i12) {
                        cc.n nVar3 = ag.g0.f588c;
                        Integer num3 = -1;
                        long jLongValue2 = num3.longValue();
                        gh.o oVar = new gh.o(lVar, i11, i13, aVar);
                        if (jLongValue2 <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(oVar);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(oVar, jLongValue2);
                        }
                    }
                }
                return cc.r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.f fVar = (studio.scillarium.ottnavigator.f) this.f1048b;
                studio.scillarium.ottnavigator.f.d dVar = (studio.scillarium.ottnavigator.f.d) this.f1049c;
                fVar.f33545h = false;
                float position = dVar.f33577f.getPosition();
                studio.scillarium.ottnavigator.f.a aVar2 = fVar.f33540c;
                long j10 = (long) (position * (aVar2 != null ? aVar2 : null).f33566e);
                c5.n1 n1Var = fVar.f33542e;
                if (n1Var != null) {
                    n1Var.s(j10);
                }
                return cc.r.f5602a;
            case 4:
                JsonReader jsonReader = (JsonReader) this.f1048b;
                jh.a0 a0Var = (jh.a0) this.f1049c;
                jh.a0.c cVar3 = new jh.a0.c();
                cVar3.f25864a = "";
                cc.n nVar4 = ag.k.f605a;
                ag.k.d(jsonReader, new fh.f((Object) a0Var, jsonReader, (Object) cVar3, i10));
                if (ag.h0.E(cVar3.f25864a) != null) {
                    og.a0.a aVar3 = a0Var.f25828a;
                    jh.j jVar = a0Var.f25832e;
                    jh.j jVar2 = a0Var.f25831d;
                    jh.j jVar3 = cVar3.f25869f != null ? jVar2 : cVar3.j ? a0Var.f25833f : jVar;
                    String string = cVar3.f25865b;
                    if (string == null) {
                        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default);
                    }
                    HashMap<String, jh.j> map2 = kotlin.jvm.internal.l.a(jVar3, jVar2) ? a0Var.f25835h : kotlin.jvm.internal.l.a(jVar3, jVar) ? a0Var.f25836i : a0Var.j;
                    jh.j jVar4 = map2.get(string);
                    if (jVar4 == null) {
                        jVar4 = new jh.j(jVar3, ng.j.f29081f);
                        jVar4.k(string);
                        jVar4.f25967c.f22882p = cVar3.f25866c;
                        jVar4.f25973i = cVar3.f25867d;
                        jVar3.f25968d.add(jVar4);
                        map2.put(string, jVar4);
                    }
                    ag.y<jh.j> yVar = jVar4.f25968d;
                    jh.a0.b bVar6 = cVar3.f25868e;
                    boolean zA = bVar6 != null ? kotlin.jvm.internal.l.a(bVar6.f25858l, Boolean.TRUE) : false;
                    if (cVar3.f25869f != null) {
                        jh.j jVar5 = new jh.j(jVar4, ng.j.f29082g);
                        jVar5.f25978o = Boolean.valueOf(zA);
                        jVar5.k(cVar3.f25864a);
                        jVar5.j = jh.a0.e(cVar3.f25869f, aVar3);
                        a0Var.b(jVar5, cVar3.f25868e, null, null);
                        jh.a0.c(jVar5, cVar3.f25873k, cVar3.f25874l, cVar3.f25875m, cVar3.f25876n);
                        String str3 = cVar3.f25870g;
                        if (str3 != null) {
                            jVar5.b("lz-at-ur", str3);
                        }
                        String str4 = cVar3.f25871h;
                        if (str4 != null) {
                            jVar5.b("sfl", str4);
                        }
                        yVar.add(jVar5);
                    } else if (cVar3.f25872i != null) {
                        jh.j jVar6 = new jh.j(jVar4, ng.j.f29081f);
                        jVar6.f25978o = Boolean.valueOf(zA);
                        jVar6.k(cVar3.f25864a);
                        a0Var.b(jVar6, cVar3.f25868e, null, null);
                        yVar.add(jVar6);
                        ?? r11 = a0Var;
                        for (jh.a0.d dVar2 : cVar3.f25872i) {
                            if (!zA) {
                                jh.a0.b bVar7 = dVar2.f25878b;
                                if (bVar7 != null ? kotlin.jvm.internal.l.a(bVar7.f25858l, Boolean.TRUE) : false) {
                                    zA = true;
                                }
                            }
                            jh.j jVar7 = new jh.j(jVar6, ng.j.f29081f);
                            jVar7.f25978o = Boolean.valueOf(zA);
                            studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                            jVar7.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_season) + " " + dVar2.f25877a);
                            r11.b(jVar7, dVar2.f25878b, cVar3.f25868e, r10);
                            jVar6.f25968d.add(jVar7);
                            ?? r12 = r11;
                            ?? r13 = r10;
                            for (jh.a0.a aVar4 : dVar2.f25879c) {
                                if (!zA) {
                                    jh.a0.b bVar9 = aVar4.f25841d;
                                    if (bVar9 != null ? kotlin.jvm.internal.l.a(bVar9.f25858l, Boolean.TRUE) : false) {
                                        zA = true;
                                    }
                                }
                                jh.j jVar8 = new jh.j(jVar7, ng.j.f29082g);
                                jVar8.f25978o = Boolean.valueOf(zA);
                                jVar8.k(jVar6.f25967c.f22868a);
                                fg.c cVar4 = jVar8.f25967c;
                                cVar4.j = dVar2.f25877a;
                                cVar4.f22877k = aVar4.f25838a;
                                cVar4.f22879m = aVar4.f25839b;
                                cVar4.f22878l = aVar4.f25840c;
                                jVar8.j = jh.a0.e(aVar4.f25844g, aVar3);
                                og.a0.a aVar5 = aVar3;
                                r12.b(jVar8, aVar4.f25841d, dVar2.f25878b, cVar3.f25868e);
                                ?? r20 = r12;
                                jh.a0.c(jVar8, aVar4.f25845h, aVar4.f25846i, aVar4.j, aVar4.f25847k);
                                String str5 = aVar4.f25842e;
                                if (str5 != null) {
                                    jVar8.b("lz-at-ur", str5);
                                }
                                String str6 = aVar4.f25843f;
                                if (str6 != null) {
                                    jVar8.b("sfl", str6);
                                }
                                jVar7.f25968d.add(jVar8);
                                aVar3 = aVar5;
                                r12 = r20;
                                r13 = 0;
                            }
                            r11 = r12;
                            r10 = r13;
                        }
                    }
                }
                return cc.r.f5602a;
            case 5:
                ((pc.l) this.f1048b).invoke((ng.c) this.f1049c);
                return cc.r.f5602a;
            case 6:
                sh.p3 p3Var = (sh.p3) this.f1048b;
                Object obj = this.f1049c;
                cc.n nVar5 = ag.g0.f588c;
                ListWDesc listWDesc = p3Var.f33087b;
                Integer num4 = -1;
                long jLongValue3 = num4.longValue();
                sh.p3.p pVar = new sh.p3.p(listWDesc != null ? new WeakReference(listWDesc) : null, p3Var, obj);
                if (jLongValue3 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(pVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(pVar, jLongValue3);
                }
                return cc.r.f5602a;
            case 7:
                JsonReader jsonReader2 = (JsonReader) this.f1048b;
                ArrayList arrayList2 = (ArrayList) this.f1049c;
                cc.n nVar6 = ag.k.f605a;
                ag.k.d(jsonReader2, new mg.s(arrayList2, jsonReader2));
                return cc.r.f5602a;
            case 8:
                String str7 = (String) this.f1048b;
                wh.k kVar = (wh.k) this.f1049c;
                wh.t0 t0Var = wh.a.f36431a;
                if (t0Var == null || (str = t0Var.f36539a) == null) {
                    return cc.r.f5602a;
                }
                String[] strArr = xa.j.f36808a;
                wh.a.a(new c0(kVar, 9), new zf.a(a.f(4020089389056L, strArr), a.f(4054449127424L, strArr), dc.b0.g(new cc.j(a.f(3955664879616L, strArr), str), new cc.j(a.f(3990024617984L, strArr), str7)), false));
                return cc.r.f5602a;
            default:
                wh.e eVar2 = (wh.e) this.f1048b;
                wh.t0.b bVar10 = (wh.t0.b) this.f1049c;
                Activity activity = eVar2.f36444a;
                sh.h hVar = new sh.h(bVar10.f36549a, (pc.a) r10, 6);
                hVar.f32805b = true;
                hVar.f32815m = new wh.u(eVar2);
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_activate);
                String[] strArr2 = xa.j.f36808a;
                a.f(9019431321600L, strArr2);
                sh.h.d(hVar, string2, null, null, false, false, null, 473, null, null, null, null, false, null, null, false, new wh.v(eVar2, bVar10), 65470);
                if (!og.a0.f29884c.isEmpty()) {
                    String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_activate);
                    a.f(9088150798336L, strArr2);
                    String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.disable_other_entities);
                    a.f(9156870275072L, strArr2);
                    sh.h.d(hVar, v8.d(string3, " (", string4, ")"), null, null, false, false, null, 1248, null, null, null, null, false, null, null, false, new wh.w(eVar2, bVar10), 65470);
                }
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc);
                a.f(9225589751808L, strArr2);
                sh.h.d(hVar, string5, null, null, false, false, null, 2533, null, null, null, null, false, null, null, false, new wh.z(eVar2, bVar10), 65470);
                hVar.g(activity);
                return cc.r.f5602a;
        }
    }
}
