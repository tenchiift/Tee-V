package ah;

import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.os.Debug;
import android.view.View;
import android.widget.ImageView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.unity3d.services.UnityAdsConstants;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import okhttp3.MediaType;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.VodPlayActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f637a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f638b;

    public /* synthetic */ a1(d1.a aVar, ng.e eVar) {
        this.f637a = 0;
        this.f638b = aVar;
    }

    public /* synthetic */ a1(Object obj, int i10) {
        this.f637a = i10;
        this.f638b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        char c10;
        int i10 = 3;
        int i11 = 1;
        switch (this.f637a) {
            case 0:
                ((d1.a) this.f638b).getClass();
                return cc.r.f5602a;
            case 1:
                String str = ((g3.a) this.f638b).f23094f.get("Content-Type");
                if (str != null) {
                    return MediaType.Companion.parse(str);
                }
                return null;
            case 2:
                studio.scillarium.ottnavigator.b bVar = (studio.scillarium.ottnavigator.b) this.f638b;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                Integer num = 10;
                int i12 = 2;
                Integer num2 = 2;
                String[] strArr = xa.k.f36809a;
                boolean z10 = true;
                for (og.a0.a aVar : og.a0.f29884c) {
                    if (z10) {
                        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
                        c10 = 0;
                        xh.b.a(a.f(206089710731264L, strArr), Collections.singletonMap(a.f(206132660404224L, strArr), aVar.f29896l.f30092a));
                        z10 = false;
                    } else {
                        c10 = 0;
                    }
                    String strF = a.f(206162725175296L, strArr);
                    String strF2 = a.f(206257214455808L, strArr);
                    String str2 = aVar.f29896l.f30092a;
                    Object[] objArr = new Object[2];
                    objArr[c10] = strF2;
                    objArr[1] = str2;
                    og.b0.a(strF, objArr);
                    num = num;
                }
                Integer num3 = num;
                e2 e2Var = e2.f761a;
                e2.f(e2Var, new f0(bVar, 4));
                cc.n nVar = vh.p.f35950a;
                if (!Debug.isDebuggerConnected() && (((ApplicationInfo) vh.p.f35961m.getValue()).flags & 2) == 0) {
                    vh.h1 h1Var = vh.h1.f35887a;
                    int[] iArrG = bVar.g();
                    h1Var.getClass();
                    if (!vh.h1.a(bVar, iArrG)) {
                        int i13 = 2097152 | jg.a.f25653b;
                        if (i13 != jg.a.f25653b) {
                            jg.a.f25653b = i13;
                            CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
                            d1.b(new bg.d(i12));
                        }
                        e2.i(e2Var);
                    }
                } else {
                    vh.p.a();
                }
                cc.n nVar2 = ag.g0.f588c;
                ag.g0.c(Integer.valueOf(UnityAdsConstants.RequestPolicy.RETRY_MAX_INTERVAL).longValue(), new u3(bVar, i10));
                if (!bVar.d().contains(Integer.valueOf(vh.k.c() % 10))) {
                    xa.k.a(28046136442880L);
                    int i14 = jg.a.f25653b | 4096;
                    if (i14 != jg.a.f25653b) {
                        jg.a.f25653b = i14;
                        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList3 = d1.f732a;
                        d1.b(new bg.d(i12));
                    }
                    e2.g();
                }
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                if (!AppStd.class.equals(studio.scillarium.ottnavigator.b.a.a().getClass())) {
                    xa.k.a(28063316312064L);
                    int i15 = jg.a.f25653b | 8192;
                    if (i15 != jg.a.f25653b) {
                        jg.a.f25653b = i15;
                        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList4 = d1.f732a;
                        d1.b(new bg.d(i12));
                    }
                    e2.g();
                }
                Integer num4 = 5;
                double d10 = 1000L;
                ag.g0.c((long) (num4.doubleValue() * d10), new c5(bVar, i11));
                Integer num5 = 120;
                ag.g0.c(ag.h0.m((long) (num3.doubleValue() * d10), (long) (num5.doubleValue() * d10)), new gh.j(bVar));
                og.a0 a0Var = og.a0.f29882a;
                SharedPreferences sharedPreferencesA = s1.a.a(bVar);
                a.f(28080496181248L, strArr);
                ArrayList arrayList = new ArrayList();
                for (og.a0.a aVar2 : (Iterable) og.a0.f29883b) {
                    if (aVar2.b()) {
                        og.m mVar = aVar2.j;
                        if (mVar == null) {
                            mVar = null;
                        }
                        if (!mVar.t()) {
                            arrayList.add(aVar2);
                        }
                    }
                }
                int size = arrayList.size();
                int i16 = 0;
                while (i16 < size) {
                    Object obj = arrayList.get(i16);
                    i16++;
                    og.a0.f29882a.n((og.a0.a) obj, sharedPreferencesA);
                }
                cc.n nVar3 = og.d0.f29914a;
                cc.n nVar4 = ag.g0.f588c;
                ag.g0.d(new ag.d(15));
                new yg.a(bVar.i()).b(bVar);
                new yg.d("android.intent.action.SCREEN_OFF").b(bVar);
                e2 e2Var2 = e2.f761a;
                e2Var2.getClass();
                p2 p2Var = e2.f764d;
                String strF3 = a.f(28222230102016L, strArr);
                String strK = bVar.k();
                p2Var.getClass();
                cg.k.l(strF3, strK);
                if (kg.v0.a.f26948l) {
                    cc.n nVar5 = fh.n.f23013a;
                    ag.z<String, cg.z> zVar = cg.z.f5923m;
                    cg.z.a.b(fh.n.f23014b);
                    og.a0 a0Var2 = og.a0.f29882a;
                    if (og.a0.e()) {
                        ag.g0.c((long) (num2.doubleValue() * d10), new s3(2));
                    }
                }
                ag.g0.c(ag.h0.m(ag.h0.t(1), ag.h0.t(num3)), new ch.f(bVar, i11));
                ag.z<String, cg.z> zVar2 = cg.z.f5923m;
                ag.g0.c((long) (num2.doubleValue() * d10), new dh.g(bVar, i11));
                Long lValueOf = Long.valueOf(ag.h0.t(33) + ((long) (Math.random() * ag.h0.t(14))));
                m0 m0Var = new m0(6);
                e2Var2.getClass();
                e2.e(lValueOf, m0Var);
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList5 = d1.f732a;
                d1.b(new z2(5));
                return cc.r.f5602a;
            case 3:
                PlayerActivity playerActivity = (PlayerActivity) this.f638b;
                int i17 = PlayerActivity.O;
                return (ImageView) playerActivity.findViewById(R.id.effect_grain);
            case 4:
                ((studio.scillarium.ottnavigator.f) this.f638b).i(3);
                return cc.r.f5602a;
            case 5:
                studio.scillarium.ottnavigator.i iVar = (studio.scillarium.ottnavigator.i) this.f638b;
                VodPlayActivity vodPlayActivity = iVar.f33615a;
                studio.scillarium.ottnavigator.f.d dVar = iVar.f33616b.f33539b;
                if (dVar == null) {
                    dVar = null;
                }
                lh.q.d(vodPlayActivity, dVar.f33580i, null);
                return cc.r.f5602a;
            case 6:
                ag.m mVar2 = (ag.m) this.f638b;
                String strC = mVar2.c();
                String strC2 = mVar2.c();
                int iX = mVar2.f608a.x();
                List listB = mVar2.b();
                if (listB == null) {
                    listB = dc.u.f21755a;
                }
                if (strC == null) {
                    strC = "";
                }
                return new jh.d0.a(iX, strC, listB, strC2);
            case 7:
                mg.h hVar = (mg.h) this.f638b;
                hVar.b(hVar.f28375a, new mg.n(false, false, true, false, false, 59));
                return cc.r.f5602a;
            case 8:
                nh.d0 d0Var = (nh.d0) this.f638b;
                PlayerLayerOverlayView playerLayerOverlayView = d0Var.f29107a.f29189a.f33406t;
                if (playerLayerOverlayView == null) {
                    playerLayerOverlayView = null;
                }
                playerLayerOverlayView.a(null);
                d0Var.f29107a.j(kg.e3.O);
                return cc.r.f5602a;
            case 9:
                og.a0.a aVar3 = (og.a0.a) this.f638b;
                String[] strArr2 = xa.k.f36809a;
                ag.c0 c0VarA = ag.c0.a.a(6, a.f(101099235180544L, strArr2), null);
                String str3 = aVar3.f29891f;
                if (str3 == null) {
                    return null;
                }
                ag.c0.c(c0VarA, str3);
                String str4 = aVar3.f29892g;
                if (str4 == null) {
                    return null;
                }
                ag.c0.c(c0VarA, str4);
                ag.c0.c(c0VarA, a.f(101155069755392L, strArr2));
                return c0VarA.f570a.build();
            case 10:
                ((oh.p1.c) this.f638b).f30504i.requestFocus();
                return cc.r.f5602a;
            case 11:
                return ((View) this.f638b).findViewById(R.id.content_wrapper);
            case 12:
                jh.j jVar = (jh.j) this.f638b;
                e2.f761a.getClass();
                e2.f768h.e(jVar);
                return cc.r.f5602a;
            case 13:
                ((vh.r0) this.f638b).e();
                return cc.r.f5602a;
            case 14:
                ((wh.e) this.f638b).b();
                return cc.r.f5602a;
            case 15:
                ((wh.k0) this.f638b).a(null, null, null, true);
                return cc.r.f5602a;
            case 16:
                wh.b bVar4 = (wh.b) this.f638b;
                wh.p0.b();
                bVar4.invoke();
                return cc.r.f5602a;
            default:
                ArrayList arrayList2 = ((DpadRecyclerView) this.f638b).P0;
                for (int size2 = arrayList2.size() - 1; -1 < size2; size2--) {
                    ((za.n) arrayList2.get(size2)).a();
                }
                return cc.r.f5602a;
        }
    }
}
