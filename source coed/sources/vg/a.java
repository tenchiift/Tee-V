package vg;

import ah.d5;
import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class a extends x {
    public final boolean u;

    public a(boolean z10) {
        super(null, null, null, 15);
        this.u = z10;
    }

    @Override // vg.x, og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(93269509799936L, strArr);
        og.a0.a aVar2 = this.f30064a;
        if (aVar2 == null) {
            aVar2 = null;
        }
        String str = aVar2.f29893h;
        if (str != null) {
            if (jVar == null) {
                jh.f0 f0Var = new jh.f0(null);
                ag.c0 c0VarA = ag.c0.a.a(6, ah.a.f(93286689669120L, strArr), null);
                ag.c0.c(c0VarA, str.concat(".xml"));
                return f0Var.e(c0VarA.f570a.toString(), aVar);
            }
            if (jVar.f25975l != null) {
                return new jh.f0(null).d(aVar, aVar.f751d, jVar);
            }
        }
        return dc.u.f21755a;
    }

    @Override // vg.x
    public final int O() {
        return 1;
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String str = aVar.f29893h;
        if (str == null) {
            return null;
        }
        cc.n nVar = new cc.n(new ah.y0(this, 12));
        boolean z10 = this.u;
        String[] strArr = xa.k.f36809a;
        if (z10) {
            ag.c0 c0VarA = ag.c0.a.a(4, ah.a.f(92389041504256L, strArr), null);
            ag.c0.c(c0VarA, ah.a.f(92440581111808L, strArr));
            ag.c0.c(c0VarA, str.concat(".m3u8"));
            return c0VarA.f570a.build();
        }
        if (((String) nVar.getValue()) != null) {
            ag.c0 c0VarA2 = ag.c0.a.a(4, (String) nVar.getValue(), null);
            ag.c0.c(c0VarA2, ah.a.f(92462055948288L, strArr));
            ag.c0.c(c0VarA2, str.concat(".m3u8"));
            return c0VarA2.f570a.build();
        }
        HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
        if (studio.scillarium.ottnavigator.a.a(ah.a.f(92500710653952L, strArr))) {
            ag.c0 c0VarA3 = ag.c0.a.a(4, ah.a.f(92513595555840L, strArr), null);
            ag.c0.c(c0VarA3, ah.a.f(92565135163392L, strArr));
            ag.c0.c(c0VarA3, str.concat(".m3u8"));
            return c0VarA3.f570a.build();
        }
        ag.c0 c0VarA4 = ag.c0.a.a(4, ah.a.f(92603789869056L, strArr), null);
        ag.c0.c(c0VarA4, ah.a.f(92655329476608L, strArr));
        ag.c0.c(c0VarA4, str.concat(".m3u8"));
        return c0VarA4.f570a.build();
    }

    public final List<String> V(String str) {
        String strJ0;
        Uri uri = Uri.parse(str);
        String[] strArr = new String[3];
        strArr[0] = uri.getHost();
        if (this.u) {
            String str2 = uri.getPathSegments().get(2);
            ah.a.f(93363999080448L, xa.k.f36809a);
            String str3 = str2;
            strJ0 = xc.n.j0('.', str3, str3);
        } else {
            strJ0 = uri.getPathSegments().get(2);
        }
        strArr[1] = strJ0;
        strArr[2] = uri.getPathSegments().get(1);
        return Arrays.asList(strArr);
    }

    @Override // vg.x, og.m
    public final String f(ng.e eVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(92693984182272L, strArr);
        String str = eVar.f29049g;
        if (str == null) {
            return ah.a.f(92728343920640L, strArr);
        }
        List<String> listV = V(str);
        String str2 = listV.get(0);
        String str3 = listV.get(1);
        String str4 = listV.get(2);
        Uri.Builder builderBuildUpon = Uri.parse(et.f14871a + str2).buildUpon();
        if (str3 != null) {
            builderBuildUpon.appendPath(str3);
        }
        if (kotlin.jvm.internal.l.a(g3.f26787z3.y(true), "ts")) {
            builderBuildUpon.appendPath(ah.a.f(92779883528192L, strArr));
        } else {
            builderBuildUpon.appendPath(ah.a.f(92732638887936L, strArr));
        }
        if (str4 != null) {
            builderBuildUpon.appendQueryParameter(ah.a.f(92809948299264L, strArr), str4);
        }
        String string = builderBuildUpon.toString();
        ah.a.f(92835718103040L, strArr);
        return string;
    }

    @Override // vg.x, og.m
    public final List<String> h(hh.o oVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(93041876533248L, strArr);
        return this.u ? Collections.singletonList(ah.a.f(93067646337024L, strArr)) : super.h(oVar);
    }

    @Override // vg.x, og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(92895847645184L, strArr);
        ah.a.f(92930207383552L, strArr);
        String str = eVar.f29049g;
        if (str == null) {
            return ah.a.f(92951682220032L, strArr);
        }
        List<String> listV = V(str);
        String str2 = listV.get(0);
        String str3 = listV.get(1);
        String str4 = listV.get(2);
        long j = ((long) hVar.f29066c) + ((long) i10);
        Uri.Builder builderBuildUpon = Uri.parse(et.f14871a + str2).buildUpon();
        if (str3 != null) {
            builderBuildUpon.appendPath(str3);
        }
        if (kotlin.jvm.internal.l.a(g3.f26787z3.y(true), "ts")) {
            builderBuildUpon.appendPath("timeshift_abs-" + j + ".ts");
        } else {
            builderBuildUpon.appendPath("archive-" + j + aw.ky + hVar.q() + ".m3u8");
        }
        if (str4 != null) {
            builderBuildUpon.appendQueryParameter(ah.a.f(92955977187328L, strArr), str4);
        }
        String string = builderBuildUpon.toString();
        ah.a.f(92981746991104L, strArr);
        return string;
    }
}
