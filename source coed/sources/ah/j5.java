package ah;

import android.app.Activity;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j5 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f863a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f864b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f865c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f866d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f867e;

    public /* synthetic */ j5(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f863a = i10;
        this.f864b = obj;
        this.f865c = obj2;
        this.f866d = obj3;
        this.f867e = obj4;
    }

    /* JADX WARN: Code duplicated, block: B:55:0x016a  */
    /* JADX WARN: Code duplicated, block: B:75:0x016d A[SYNTHETIC] */
    @Override // pc.a
    public final Object invoke() {
        int i10;
        fg.c cVar;
        byte b10;
        String str;
        Iterable iterableS0;
        int iIntValue;
        String str2;
        boolean z10;
        cg.v vVar;
        int i11 = 2;
        switch (this.f863a) {
            case 0:
                jh.j jVar = (jh.j) this.f864b;
                fg.c cVar2 = (fg.c) this.f865c;
                ng.h hVar = (ng.h) this.f866d;
                Integer num = (Integer) this.f867e;
                String strA = k5.a(jVar, cVar2, hVar);
                if (strA != null) {
                    if (jVar != null) {
                        fg.c cVar3 = jVar.f25967c;
                        i10 = jVar.f25969e;
                        cVar = cVar3;
                        b10 = 3;
                    } else if (cVar2 != null) {
                        e2.f761a.getClass();
                        ng.e eVarH = i0.h(e2.f765e, cVar2.f22876i);
                        i10 = eVarH != null ? eVarH.f29054m : 0;
                        cVar = cVar2;
                        b10 = 2;
                    } else if (hVar != null) {
                        fg.c cVarA = hVar.A();
                        e2.f761a.getClass();
                        ng.e eVarH2 = i0.h(e2.f765e, hVar.f29064a);
                        i10 = eVarH2 != null ? eVarH2.f29054m : 0;
                        cVar = cVarA;
                        b10 = 1;
                    }
                    cc.n nVar = ag.g0.f588c;
                    long jCurrentTimeMillis = (System.currentTimeMillis() + ag.g0.f586a) - ag.h0.r(90);
                    List<cg.v.a> list = k5.f879a;
                    if (list == null) {
                        cg.l lVar = cg.l.f5876m;
                        lVar.getClass();
                        cg.w wVarB = cg.k.b(lVar, null);
                        list = (wVarB == null || (vVar = (cg.v) wVarB.f5920d) == null) ? null : vVar.f5910b;
                        k5.f879a = list;
                    }
                    if (list != null) {
                        ArrayList arrayList = new ArrayList();
                        int i12 = 0;
                        for (Object obj : list) {
                            cg.v.a aVar = (cg.v.a) obj;
                            if (kotlin.jvm.internal.l.a(aVar.f5911a, strA)) {
                                i12 = aVar.f5914d;
                                str2 = strA;
                            } else {
                                str2 = strA;
                                if (aVar.f5913c >= jCurrentTimeMillis) {
                                    z10 = true;
                                }
                                if (z10) {
                                    arrayList.add(obj);
                                }
                                strA = str2;
                            }
                            z10 = false;
                            if (z10) {
                                arrayList.add(obj);
                            }
                            strA = str2;
                        }
                        str = strA;
                        iterableS0 = dc.s.s0(arrayList, 504);
                        iIntValue = i12;
                    } else {
                        str = strA;
                        iterableS0 = dc.u.f21755a;
                        iIntValue = 0;
                    }
                    if (num != null) {
                        if (num.intValue() <= 30) {
                            num = null;
                        }
                        if (num != null) {
                            iIntValue = num.intValue();
                        }
                    }
                    cc.n nVar2 = ag.g0.f588c;
                    ArrayList arrayListL0 = dc.s.l0(iterableS0, Collections.singletonList(new cg.v.a(str, b10, System.currentTimeMillis() + ag.g0.f586a, iIntValue, i10, cVar)));
                    cg.v vVar2 = new cg.v(arrayListL0);
                    k5.f879a = arrayListL0;
                    cg.l.f5876m.a(new cg.w((fg.c) null, (Map) null, vVar2, 7));
                    break;
                }
                break;
            default:
                Activity activity = (Activity) this.f864b;
                ng.c cVar4 = (ng.c) this.f865c;
                pc.a aVar2 = (pc.a) this.f866d;
                pc.l lVar2 = (pc.l) this.f867e;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_category_type);
                a.f(125425929945088L, xa.k.f36809a);
                sh.h hVar2 = new sh.h(string, new oh.a(1, activity, cVar4, aVar2, lVar2), 4);
                og.i[] iVarArr = (og.i[]) og.i.f29975d.getValue();
                ArrayList arrayList2 = new ArrayList();
                for (og.i iVar : iVarArr) {
                    if (!iVar.k()) {
                        arrayList2.add(iVar);
                    }
                }
                for (og.i iVar2 : dc.s.r0(arrayList2, new oh.u.a())) {
                    sh.h.d(hVar2, iVar2.name(), null, null, false, false, null, Integer.valueOf(iVar2.f29994b), null, null, null, null, false, null, null, false, new jg.q1(cVar4, iVar2, aVar2, i11), 65438);
                }
                hVar2.g(activity);
                break;
        }
        return cc.r.f5602a;
    }
}
