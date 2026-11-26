package jg;

import android.app.Activity;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Map;
import kg.f3;
import kg.g3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ boolean f25754a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25755b;

    public /* synthetic */ q(boolean z10, studio.scillarium.ottnavigator.c cVar) {
        this.f25754a = z10;
        this.f25755b = cVar;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x00d7  */
    @Override // pc.a
    public final Object invoke() {
        Map<String, String> map;
        boolean z10 = this.f25754a;
        studio.scillarium.ottnavigator.c cVar = this.f25755b;
        cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
        ArrayList arrayList = new ArrayList();
        String[] strArr = xa.k.f36809a;
        ArrayList arrayList2 = new ArrayList();
        og.a0 a0Var = og.a0.f29882a;
        boolean zH = og.a0.h();
        Iterator<T> it = og.a0.f29884c.iterator();
        while (true) {
            int i10 = 0;
            if (!it.hasNext()) {
                break;
            }
            og.a0.a aVar = (og.a0.a) it.next();
            ArrayList arrayList3 = new ArrayList();
            if (aVar.f29898n) {
                arrayList3.add(ah.a.f(12468290060288L, strArr));
            }
            if (!kotlin.jvm.internal.l.a(aVar.f29897m.d(ah.a.f(12515534700544L, strArr)), ah.a.f(12537009537024L, strArr))) {
                og.m mVar = aVar.j;
                String strE = ag.h0.E((mVar != null ? mVar : null).a().toString());
                if (strE != null) {
                    arrayList3.add(strE);
                }
            }
            ArrayList arrayList4 = new ArrayList(dc.m.O(arrayList3));
            int size = arrayList3.size();
            while (i10 < size) {
                Object obj = arrayList3.get(i10);
                i10++;
                String strC = (String) obj;
                if (zH) {
                    strC = a9.b.c(aVar.f29889d, ": ", strC);
                }
                arrayList4.add(strC);
            }
            arrayList2.addAll(arrayList4);
        }
        arrayList.addAll(arrayList2);
        if (g3.Y0.l(true) && (a.f25653b & 8) == 8) {
            cg.l lVar = cg.l.f5874k;
            lVar.getClass();
            cg.w wVarB = cg.k.b(lVar, null);
            if (wVarB != null) {
                cc.n nVar = ag.g0.f588c;
                if (androidx.appcompat.app.q.b(3, ((long) wVarB.f5917a) * 1000) < System.currentTimeMillis() + ag.g0.f586a) {
                    wVarB = null;
                }
            } else {
                wVarB = null;
            }
            String strD = (wVarB == null || (map = wVarB.f5919c) == null) ? null : map.get(ah.a.f(11935714115584L, strArr));
            if (strD != null) {
                cc.n nVar2 = vh.p.f35950a;
                String strC2 = vh.p.c();
                if (strC2 != null) {
                    strD = v8.d(strD, " (", strC2, ")");
                }
                arrayList.add(strD + (vh.q1.a() ? "  ☑ VPN" : "  ☐ VPN"));
            }
            if (!z10) {
                vh.y0.a(true, new u(cVar, 0));
            }
        } else if (kg.a.f26506n) {
            if (f3.f26624m0.a()) {
                arrayList.add(vh.q1.a() ? "☑ VPN" : "☐ VPN");
            } else if (vh.q1.a()) {
                arrayList.add("☑ VPN");
            }
        }
        if ((a.f25653b & 1) == 1) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            arrayList.add(studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_network_connection));
        }
        if (!cVar.q()) {
            return cc.r.f5602a;
        }
        studio.scillarium.ottnavigator.c.d dVar = cVar.f33476f0;
        if (dVar == null) {
            dVar = null;
        }
        TextView textView = dVar.f33504b;
        boolean z11 = vh.m1.f35931a;
        String str = f3.u.d() == 0 ? " · " : "\n";
        FragmentActivity fragmentActivityD = cVar.d();
        int iC = fragmentActivityD != null ? vh.m1.c(R.attr.bg_dark, fragmentActivityD) : 0;
        FragmentActivity fragmentActivityD2 = cVar.d();
        textView.setText(vh.m1.r(arrayList, str, fragmentActivityD2 != null ? vh.m1.c(R.attr.fg_normal, fragmentActivityD2) : 0, iC, Double.valueOf(0.4d), null, 144));
        studio.scillarium.ottnavigator.c.d dVar2 = cVar.f33476f0;
        if (dVar2 == null) {
            dVar2 = null;
        }
        if (dVar2.f33504b.getVisibility() != 8) {
            studio.scillarium.ottnavigator.c.d dVar3 = cVar.f33476f0;
            (dVar3 != null ? dVar3 : null).f33504b.setVisibility(arrayList.isEmpty() ? 4 : 0);
        }
        return cc.r.f5602a;
    }
}
