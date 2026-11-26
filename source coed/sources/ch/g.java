package ch;

import ag.h0;
import android.util.SparseIntArray;
import androidx.recyclerview.widget.RecyclerView;
import cc.r;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Map;
import kotlin.jvm.internal.y;
import og.i0;
import oh.d4;
import oh.s2;
import org.json.JSONObject;
import sh.q1;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import vh.t0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5946a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5947b;

    public /* synthetic */ g(Object obj, int i10) {
        this.f5946a = i10;
        this.f5947b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        ng.j jVar;
        switch (this.f5946a) {
            case 0:
                t0 t0Var = (t0) this.f5947b;
                Map map = (Map) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(145719650418688L, strArr);
                String strE = h0.E((String) map.get(ah.a.f(145728240353280L, strArr)));
                if (strE != null) {
                    t0Var.invoke(strE, h0.E((String) map.get(ah.a.f(145741125255168L, strArr))));
                }
                return r.f5602a;
            case 1:
                SparseIntArray sparseIntArray = (SparseIntArray) this.f5947b;
                int i10 = ((ng.e) obj).f29054m;
                sparseIntArray.put(i10, sparseIntArray.get(i10, 0) + 1);
                return r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.c.d0((studio.scillarium.ottnavigator.c) this.f5947b);
                return r.f5602a;
            case 3:
                ((OutputStream) obj).write(((JSONObject) this.f5947b).toString().getBytes(xc.a.f36811b));
                return r.f5602a;
            case 4:
                s2 s2Var = (s2) this.f5947b;
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(121590524149760L, strArr2);
                s2.a aVar = s2Var.V;
                if (aVar == null) {
                    ah.a.f(121603409051648L, strArr2);
                    aVar = null;
                }
                aVar.f30605b.setText(ah.a.f(121611998986240L, strArr2));
                return r.f5602a;
            case 5:
                d4 d4Var = (d4) this.f5947b;
                jh.j jVar2 = (jh.j) obj;
                if (((Boolean) d4Var.f30239p0.getValue()).booleanValue() && ((jVar = jVar2.f25966b) == ng.j.f29081f || jVar == ng.j.f29079d || jVar == ng.j.f29080e)) {
                    mh.p<jh.j> pVar = d4Var.f30233i0;
                    if (pVar != null) {
                    }
                    RecyclerView recyclerView = d4Var.f30232h0;
                    (recyclerView != null ? recyclerView : null).requestFocus();
                    return r.f5602a;
                }
                mh.p<jh.j> pVar2 = d4Var.f30230f0;
                if (pVar2 == null) {
                    pVar2 = null;
                }
                pVar2.f(jVar2, null);
                RecyclerView recyclerView2 = d4Var.f30229e0;
                (recyclerView2 != null ? recyclerView2 : null).requestFocus();
                return r.f5602a;
            case 6:
                xc.e eVar = (xc.e) obj;
                return "#EXT-X-DISCONTINUITY" + ((Object) eVar.a().get(1)) + ((String) this.f5947b) + ((Object) eVar.a().get(1));
            case 7:
                i0 i0Var = ((q1) this.f5947b).f33159e.f29189a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                i0Var.w(true);
                return r.f5602a;
            case 8:
                ShowDescriptionView.b(((uh.g) this.f5947b).f34821b.j, (ng.h) obj, null, 14);
                return r.f5602a;
            default:
                y yVar = (y) this.f5947b;
                String str = (String) obj;
                String[] strArr3 = xa.k.f36809a;
                ah.a.f(68023692034048L, strArr3);
                boolean z10 = false;
                if (yVar.f27029a > 0 && !xc.n.y(str, ah.a.f(68032281968640L, strArr3), false)) {
                    yVar.f27029a--;
                    z10 = true;
                }
                return Boolean.valueOf(z10);
        }
    }
}
