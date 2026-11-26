package ah;

import android.app.Activity;
import android.util.JsonReader;
import android.view.Display;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m4 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f917a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f918b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f919c;

    public /* synthetic */ m4(int i10, Object obj, Object obj2) {
        this.f917a = i10;
        this.f918b = obj;
        this.f919c = obj2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v14, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r10v16 */
    /* JADX WARN: Type inference failed for: r10v20 */
    /* JADX WARN: Type inference failed for: r11v7, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r7v18, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r7v9, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r8v11 */
    /* JADX WARN: Type inference failed for: r8v12, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r8v2, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r8v21 */
    /* JADX WARN: Type inference failed for: r8v22 */
    /* JADX WARN: Type inference failed for: r8v23 */
    @Override // pc.a
    public final Object invoke() {
        String string;
        long j;
        Object next;
        String strE;
        jh.g.b bVar;
        String str;
        Object next2;
        jh.g.b bVar2;
        String str2;
        String strE2;
        int i10 = this.f917a;
        int i11 = 6;
        pc.a aVar = null;
        Object obj = this.f919c;
        Object obj2 = this.f918b;
        switch (i10) {
            case 0:
                ((d5) obj2).y(new jh.d(), (d5.a) obj);
                return cc.r.f5602a;
            case 1:
                String str3 = (String) obj2;
                byte[] bArr = (byte[]) obj;
                eg.d dVarA = cg.k.a();
                if (dVarA != null) {
                    dVarA.j(str3, bArr, null);
                }
                cg.k.m(str3, bArr);
                return cc.r.f5602a;
            case 2:
                final StudioActivity studioActivity = (StudioActivity) obj2;
                Map map = (Map) obj;
                int i12 = StudioActivity.u;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.save_state);
                String[] strArr = xa.k.f36809a;
                a.f(4647154614272L, strArr);
                sh.h hVar = new sh.h(string2, aVar, i11);
                final int i13 = 1;
                while (i13 < 10) {
                    if (map == null || !map.containsKey(String.valueOf(i13))) {
                        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                        j = 4784593567744L;
                    } else {
                        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
                        j = 4715874091008L;
                    }
                    a.f(j, strArr);
                    String str4 = string;
                    boolean z10 = vh.m1.f35931a;
                    sh.h.d(hVar, str4, null, null, false, false, new gg.a(vh.m1.s(i13 - 1)), null, null, null, null, null, false, null, null, false, new pc.a() { // from class: jg.x0
                        @Override // pc.a
                        public final Object invoke() {
                            Map map2;
                            int i14 = StudioActivity.u;
                            cg.l lVar = cg.l.j;
                            lVar.getClass();
                            cg.w wVarB = cg.k.b(lVar, null);
                            if (wVarB == null || (map2 = wVarB.f5919c) == null) {
                                map2 = dc.v.f21756a;
                            }
                            HashMap map3 = new HashMap(map2);
                            String strValueOf = String.valueOf(i13);
                            CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList = studioActivity.f33431m;
                            ArrayList arrayList = new ArrayList();
                            Iterator<StudioVideoView> it = copyOnWriteArrayList.iterator();
                            while (it.hasNext()) {
                                ng.e channel = it.next().getChannel();
                                String str5 = channel != null ? channel.f29043a : null;
                                if (str5 != null) {
                                    arrayList.add(str5);
                                }
                            }
                            map3.put(strValueOf, dc.s.h0(arrayList, ah.a.f(4634269712384L, xa.k.f36809a), null, null, null, 62));
                            cg.l.j.a(new cg.w((fg.c) null, map3, (cg.r) null, 11));
                            return cc.r.f5602a;
                        }
                    }, 65502);
                    i13++;
                    strArr = strArr;
                }
                hVar.g(studioActivity);
                return cc.r.f5602a;
            case 3:
                JsonReader jsonReader = (JsonReader) obj2;
                jh.g gVar = (jh.g) obj;
                jh.g.d dVar = new jh.g.d();
                String str5 = "";
                dVar.f25934a = "";
                cc.n nVar = ag.k.f605a;
                ag.k.d(jsonReader, new jh.f(jsonReader, dVar, gVar, 0));
                jh.j jVar = gVar.f25927b;
                HashMap<String, jh.j> map2 = gVar.f25928c;
                jh.j jVar2 = gVar.f25926a;
                ?? r10 = dVar.f25947o;
                dc.u uVar = dc.u.f21755a;
                if (r10 == 0) {
                    jh.j jVar3 = new jh.j(jVar2, ng.j.f29082g);
                    jVar3.k(dVar.f25934a);
                    ?? r11 = dVar.f25946n;
                    if (r11 != 0 && (bVar2 = (jh.g.b) dc.s.c0(r11)) != null && (str2 = bVar2.f25932a) != null && (strE2 = ag.h0.E(str2)) != null) {
                        str5 = strE2;
                    }
                    jVar3.j = str5;
                    jh.g.a(jVar3, dVar);
                    jVar2.f25968d.add(jVar3);
                    jVar3.f25978o = Boolean.valueOf(dVar.f25944l);
                    String str6 = dVar.f25943k;
                    if (str6 != null) {
                        jh.j jVar4 = map2.get(str6);
                        if (jVar4 == null) {
                            jVar4 = new jh.j(null, ng.j.f29081f);
                            jVar4.k(str6);
                            map2.put(str6, jVar4);
                        }
                        jh.j jVar5 = jVar4;
                        ag.y<jh.j> yVar = jVar5.f25968d;
                        Object obj3 = dVar.f25945m;
                        ?? r12 = uVar;
                        if (obj3 != null) {
                            r12 = obj3;
                        }
                        for (jh.g.c cVar : r12) {
                            Iterator it = yVar.iterator();
                            do {
                                ag.y.a aVar2 = (ag.y.a) it;
                                if (!aVar2.hasNext()) {
                                    next2 = null;
                                    break;
                                }
                                next2 = aVar2.next();
                            } while (!kotlin.jvm.internal.l.a(((jh.j) next2).f25967c.f22868a, cVar.f25933a));
                            jh.j jVar6 = (jh.j) next2;
                            if (jVar6 == null) {
                                jVar6 = new jh.j(jVar5, ng.j.f29081f);
                                jVar6.k(cVar.f25933a);
                                yVar.add(jVar6);
                            }
                            jh.b0.a(jVar6, jVar3);
                        }
                    }
                } else {
                    jh.j jVar7 = new jh.j(jVar, ng.j.f29081f);
                    jVar7.k(dVar.f25934a);
                    jh.g.a(jVar7, dVar);
                    jVar7.f25978o = Boolean.valueOf(dVar.f25944l);
                    jVar.f25968d.add(jVar7);
                    for (jh.g.e eVar : r10) {
                        jh.j jVar8 = new jh.j(jVar7, ng.j.f29081f);
                        studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                        jVar8.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_season) + " " + eVar.f25949a);
                        jVar8.f25967c.j = eVar.f25949a;
                        String strE3 = ag.h0.E(eVar.f25950b);
                        fg.c cVar2 = jVar8.f25967c;
                        cVar2.f22878l = strE3 != null ? eVar.f25949a + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_season) + " — " + strE3 : androidx.appcompat.widget.z.e(eVar.f25949a, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_season));
                        jh.g.a(jVar8, dVar);
                        jVar8.f25978o = Boolean.valueOf(dVar.f25944l);
                        jVar7.f25968d.add(jVar8);
                        Object obj4 = eVar.f25951c;
                        ?? r13 = obj4;
                        if (obj4 == null) {
                            r13 = uVar;
                        }
                        for (jh.g.a aVar3 : r13) {
                            jh.j jVar9 = new jh.j(jVar8, ng.j.f29082g);
                            jVar9.k(jVar7.f25967c.f22868a);
                            fg.c cVar3 = jVar9.f25967c;
                            cVar3.j = eVar.f25949a;
                            cVar3.f22877k = aVar3.f25929a;
                            cVar3.f22878l = ag.h0.E(aVar3.f25930b);
                            ?? r14 = aVar3.f25931c;
                            if (r14 == 0 || (bVar = (jh.g.b) dc.s.c0(r14)) == null || (str = bVar.f25932a) == null || (strE = ag.h0.E(str)) == null) {
                                strE = "";
                            }
                            jVar9.j = strE;
                            jh.g.a(jVar9, dVar);
                            jVar9.f25978o = Boolean.valueOf(dVar.f25944l);
                            jVar8.f25968d.add(jVar9);
                        }
                    }
                    String str7 = dVar.f25943k;
                    if (str7 != null) {
                        jh.j jVar10 = map2.get(str7);
                        if (jVar10 == null) {
                            jVar10 = new jh.j(null, ng.j.f29081f);
                            jVar10.k(str7);
                            map2.put(str7, jVar10);
                        }
                        jh.j jVar11 = jVar10;
                        ag.y<jh.j> yVar2 = jVar11.f25968d;
                        Object obj5 = dVar.f25945m;
                        ?? r15 = uVar;
                        if (obj5 != null) {
                            r15 = obj5;
                        }
                        for (jh.g.c cVar4 : r15) {
                            Iterator it2 = yVar2.iterator();
                            do {
                                ag.y.a aVar4 = (ag.y.a) it2;
                                if (!aVar4.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = aVar4.next();
                            } while (!kotlin.jvm.internal.l.a(((jh.j) next).f25967c.f22868a, cVar4.f25933a));
                            jh.j jVar12 = (jh.j) next;
                            if (jVar12 == null) {
                                jVar12 = new jh.j(jVar11, ng.j.f29081f);
                                jVar12.k(cVar4.f25933a);
                                yVar2.add(jVar12);
                            }
                            jh.b0.a(jVar12, jVar7);
                        }
                    }
                }
                return cc.r.f5602a;
            case 4:
                return nh.l.a((nh.l) obj2, (Display.Mode) obj);
            case 5:
                e2.f761a.getClass();
                d5.A(e2.f768h, (Activity) obj2, (jh.j) obj, 24);
                return cc.r.f5602a;
            default:
                wh.a.c(new kg.k1(i11, (String) obj2, (wh.h) obj));
                return cc.r.f5602a;
        }
    }
}
