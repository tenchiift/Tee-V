package vg;

import android.net.Uri;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class o extends x {
    @Override // vg.x, og.m
    public final List<ng.e> F() {
        List<ng.e> listF = super.F();
        ArrayList arrayList = (ArrayList) listF;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            ((ng.e) obj).f29052k = true;
        }
        return listF;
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
        if (aVar.f29893h == null) {
            return null;
        }
        String[] strArr = xa.k.f36809a;
        ag.c0 c0VarA = ag.c0.a.a(4, ah.a.f(78348793413632L, strArr), null);
        ag.c0.c(c0VarA, ah.a.f(78387448119296L, strArr));
        og.a0.a aVar2 = this.f30064a;
        ag.c0.c(c0VarA, (aVar2 != null ? aVar2 : null).f29893h);
        ag.c0.c(c0VarA, ah.a.f(78396038053888L, strArr));
        return c0VarA.f570a.build();
    }

    @Override // vg.x, og.m
    public final List<String> h(hh.o oVar) {
        ah.a.f(78451872628736L, xa.k.f36809a);
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        return Collections.singletonList("https://itv.live/epg/" + aVar.f29893h + "/idgz");
    }

    @Override // vg.x, og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(78477642432512L, strArr);
        ah.a.f(78512002170880L, strArr);
        ah.a.f(78533477007360L, strArr);
        String str = eVar.f29049g;
        long j = ((long) hVar.f29066c) + ((long) i10);
        if (str == null) {
            return null;
        }
        return Uri.parse(str).buildUpon().appendQueryParameter(ah.a.f(78572131713024L, strArr), String.valueOf(j)).appendQueryParameter(ah.a.f(78589311582208L, strArr), String.valueOf(j + ((long) 10800))).build().toString();
    }
}
