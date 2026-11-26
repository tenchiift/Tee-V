package kg;

import ah.b5;
import ah.c5;
import android.app.Activity;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.ArrayList;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class d0 {
    public static final cc.j<String, String> a(String str) {
        int iG = xc.n.G(str, '|', 0, 6);
        return iG == -1 ? new cc.j(str, null) : new cc.j(str.substring(0, iG), ag.h0.E(str.substring(iG + 1)));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final void b(k kVar) {
        String strF;
        final k kVar2 = kVar;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        boolean z10 = false;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_epg_sources), new r(kVar2, 0 == true ? 1 : 0), 4);
        Throwable th2 = null;
        sh.h.h(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.epg_warn_search_by_name_custom), null, 2);
        final ArrayList arrayList = new ArrayList(g3.s(g3.f26714m4, ';'));
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            int i12 = i11 + 1;
            int i13 = i10 + 1;
            if (i10 < 0) {
                Throwable th3 = th2;
                dc.l.N();
                throw th3;
            }
            final String str = (String) obj;
            final boolean zW = xc.l.w(str, aw.ky, z10);
            final String strN0 = zW ? xc.o.n0(1, str) : str;
            cc.j<String, String> jVarA = a(strN0);
            final String str2 = (String) jVarA.f5588a;
            final String str3 = (String) jVarA.f5589b;
            if (str3 == null) {
                strF = vh.y0.f36030a.f(str2);
                if (strF == null) {
                    strF = str2;
                }
            } else {
                strF = str3;
            }
            boolean z11 = vh.m1.f35931a;
            sh.h hVar2 = hVar;
            sh.h.d(hVar2, strF, str2, null, false, false, new gg.a(vh.m1.s(i10)), null, null, null, null, Boolean.valueOf(!zW), false, null, null, false, new pc.a() { // from class: kg.w
                @Override // pc.a
                public final Object invoke() {
                    String string;
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_epg_sources);
                    final k kVar3 = kVar2;
                    sh.h hVar3 = new sh.h(string2, new c5(kVar3, 3), 4);
                    final String str4 = str2;
                    sh.h.h(hVar3, str4, null, 2);
                    final boolean z12 = zW;
                    if (z12) {
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.enable);
                        if (string.length() > 0) {
                            StringBuilder sb2 = new StringBuilder();
                            char cCharAt = string.charAt(0);
                            string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                        }
                    } else {
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_deactivate);
                        if (string.length() > 0) {
                            StringBuilder sb3 = new StringBuilder();
                            char cCharAt2 = string.charAt(0);
                            string = a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), string, 1);
                        }
                    }
                    String str5 = string;
                    Integer numValueOf = Integer.valueOf(z12 ? 1743 : 1742);
                    final ArrayList arrayList2 = arrayList;
                    final String str6 = str;
                    final String str7 = strN0;
                    sh.h.d(hVar3, str5, null, null, false, false, null, numValueOf, null, null, null, null, false, null, null, false, new pc.a() { // from class: kg.y
                        @Override // pc.a
                        public final Object invoke() {
                            ArrayList arrayList3 = arrayList2;
                            int iIndexOf = arrayList3.indexOf(str6);
                            if (iIndexOf != -1) {
                                boolean z13 = z12;
                                String strE = str7;
                                if (!z13) {
                                    strE = androidx.appcompat.widget.y.e(aw.ky, strE);
                                }
                                arrayList3.set(iIndexOf, strE);
                                g3.a.c(g3.f26686i, g3.f26714m4, ag.h0.E(dc.s.h0(arrayList3, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                            }
                            d0.b(kVar3);
                            return cc.r.f5602a;
                        }
                    }, 65470);
                    String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
                    final String str8 = str3;
                    sh.h.d(hVar3, string3, null, null, false, false, null, 1108, null, null, null, null, false, null, null, false, new pc.a() { // from class: kg.z
                        @Override // pc.a
                        public final Object invoke() {
                            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                            int i14 = 0;
                            sh.a3 a3Var = new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename), false, null, 14);
                            String str9 = str8;
                            if (str9 == null) {
                                str9 = "";
                            }
                            sh.a3.p(a3Var, str9, 2);
                            final k kVar4 = kVar3;
                            Activity activity = kVar4.f26826a;
                            s sVar = new s(kVar4, i14);
                            final ArrayList arrayList3 = arrayList2;
                            final String str10 = str6;
                            final boolean z13 = z12;
                            final String str11 = str4;
                            a3Var.q(activity, sVar, new pc.l() { // from class: kg.t
                                @Override // pc.l
                                public final Object invoke(Object obj2) {
                                    String str12 = (String) obj2;
                                    ArrayList arrayList4 = arrayList3;
                                    int iIndexOf = arrayList4.indexOf(str10);
                                    if (iIndexOf != -1) {
                                        String strE = ag.h0.E(xc.l.t(xc.l.t(xc.n.l0(str12).toString(), com.huawei.openalliance.ad.constant.w.aG, "", false), aw.aI, "", false));
                                        String str13 = z13 ? aw.ky : "";
                                        String strC = str11;
                                        if (strE != null) {
                                            strC = a9.b.c(strC, aw.aI, strE);
                                        }
                                        arrayList4.set(iIndexOf, str13 + strC);
                                        g3.a.c(g3.f26686i, g3.f26714m4, ag.h0.E(dc.s.h0(arrayList4, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                                    }
                                    d0.b(kVar4);
                                    return cc.r.f5602a;
                                }
                            });
                            return cc.r.f5602a;
                        }
                    }, 65470);
                    sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_edit), null, null, false, false, null, 2302, null, null, null, null, false, null, null, false, new pc.a() { // from class: kg.a0
                        @Override // pc.a
                        public final Object invoke() {
                            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                            sh.a3 a3Var = new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_epg_sources), false, null, 14);
                            sh.a3.p(a3Var, str4, 2);
                            final k kVar4 = kVar3;
                            Activity activity = kVar4.f26826a;
                            u uVar = new u(kVar4, 0);
                            final ArrayList arrayList3 = arrayList2;
                            final String str9 = str6;
                            final boolean z13 = z12;
                            final String str10 = str8;
                            a3Var.q(activity, uVar, new pc.l() { // from class: kg.v
                                @Override // pc.l
                                public final Object invoke(Object obj2) {
                                    String str11 = (String) obj2;
                                    ArrayList arrayList4 = arrayList3;
                                    int iIndexOf = arrayList4.indexOf(str9);
                                    if (iIndexOf != -1 && ag.h0.E(str11) != null) {
                                        String str12 = z13 ? aw.ky : "";
                                        String string4 = xc.n.l0(str11).toString();
                                        String str13 = str10;
                                        if (str13 != null) {
                                            string4 = a9.b.c(string4, aw.aI, str13);
                                        }
                                        arrayList4.set(iIndexOf, str12 + string4);
                                        g3.a.c(g3.f26686i, g3.f26714m4, ag.h0.E(dc.s.h0(arrayList4, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                                        d0.b(kVar4);
                                    }
                                    return cc.r.f5602a;
                                }
                            });
                            return cc.r.f5602a;
                        }
                    }, 65470);
                    sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_delete), null, null, false, false, null, 447, null, null, null, null, false, null, null, false, new b0(arrayList2, str6, kVar3, 0), 65470);
                    hVar3.g(kVar3.f26826a);
                    return cc.r.f5602a;
                }
            }, 64476);
            kVar2 = kVar;
            hVar = hVar2;
            i11 = i12;
            i10 = i13;
            arrayList = arrayList;
            size = size;
            th2 = th2;
            z10 = false;
        }
        ArrayList arrayList2 = arrayList;
        sh.h hVar3 = hVar;
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.append_user_source), null, null, false, !arrayList2.isEmpty(), new gg.a(96), null, null, null, null, null, false, null, null, false, new b5(3, kVar, arrayList2), 65486);
        if (!arrayList2.isEmpty()) {
            sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.trust_these_sources), null, null, false, false, null, null, null, null, null, Boolean.valueOf(g3.f26720n4.l(true)), false, null, null, false, new x(kVar, 0), 64510);
        }
        hVar3.g(kVar.f26826a);
    }
}
