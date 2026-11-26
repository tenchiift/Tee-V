package og;

import ah.m1;
import java.util.ArrayList;
import java.util.Arrays;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class l0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i0 f30061a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f30062b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ m1 f30063c;

    public l0(i0 i0Var, ArrayList arrayList, m1 m1Var) {
        this.f30061a = i0Var;
        this.f30062b = arrayList;
        this.f30063c = m1Var;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0074  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Runnable
    public final void run() {
        Object objValueOf;
        try {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_video), (pc.a) null, 6);
            ArrayList arrayList = this.f30062b;
            int size = arrayList.size();
            int i10 = 0;
            while (true) {
                i0 i0Var = this.f30061a;
                if (i10 >= size) {
                    hVar.g(i0Var.f29996a.f29189a);
                    return;
                }
                int i11 = i10 + 1;
                qg.d dVar = (qg.d) arrayList.get(i10);
                String str = dVar.f31817b;
                String strValueOf = String.valueOf(dVar.f31816a);
                cc.o<Integer, Integer, Float> oVar = dVar.f31820e;
                String str2 = (oVar != null ? (Integer) oVar.f5598a : null) + "×" + (oVar != null ? (Integer) oVar.f5599b : null);
                cc.o<Integer, Integer, Float> oVar2 = dVar.f31820e;
                if (oVar2 != null) {
                    float fFloatValue = ((Number) oVar2.f5600c).floatValue();
                    objValueOf = Float.valueOf(fFloatValue);
                    if (fFloatValue <= 1.0f) {
                        objValueOf = null;
                    }
                    if (objValueOf == null) {
                        objValueOf = "";
                    }
                } else {
                    objValueOf = "";
                }
                sh.h.d(hVar, dc.s.h0(Arrays.asList(str, strValueOf, str2, String.valueOf(objValueOf)), " · ", null, null, null, 62), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new k0(this.f30063c, i0Var, dVar), 65534);
                i10 = i11;
                size = size;
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
