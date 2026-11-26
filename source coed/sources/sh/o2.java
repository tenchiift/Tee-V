package sh;

import android.os.Handler;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.List;
import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ r2 f33064a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f33065b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ boolean f33066c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ List f33067d;

    public /* synthetic */ o2(r2 r2Var, int i10, boolean z10, List list) {
        this.f33064a = r2Var;
        this.f33065b = i10;
        this.f33066c = z10;
        this.f33067d = list;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x0103  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10;
        ag.y<Object> yVarF;
        r2 r2Var = this.f33064a;
        int i10 = this.f33065b;
        boolean z11 = this.f33066c;
        List list = this.f33067d;
        ag.z<String, ag.y<Object>> zVar = r2Var.f33224k;
        if (i10 != r2Var.f33223i.get()) {
            z10 = false;
        } else {
            int i11 = 14;
            z10 = true;
            if (obj instanceof ng.e) {
                yVarF = zVar.f("live", new ah.q2(14));
            } else if (obj instanceof ng.h) {
                long jU = ((ng.h) obj).u();
                cc.n nVar = ag.g0.f588c;
                yVarF = jU > System.currentTimeMillis() + ag.g0.f586a ? zVar.f("future", new ah.x1(i11)) : zVar.f("archive", new ah.s3(12));
            } else if ((obj instanceof jh.j) && !(r2Var.f33215a instanceof StudioActivity)) {
                yVarF = r2.d.f33261a[((jh.j) obj).f25966b.ordinal()] == 1 ? zVar.f("vod", new ah.e(16)) : zVar.f("dirs", new ah.q0(19));
            }
            yVarF.add(obj);
            ag.y<Object> yVarF2 = zVar.f("all", new ah.a3(17));
            yVarF2.add(obj);
            if (yVarF2.f624b == 1 && !z11) {
                r2Var.b((String) dc.s.b0(list));
            }
            cc.n nVar2 = ag.g0.f588c;
            TextView textView = r2Var.f33222h.f33235e;
            Integer num = -1;
            long jLongValue = num.longValue();
            r2.f fVar = new r2.f(textView != null ? new WeakReference(textView) : null, i10, r2Var, obj);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(fVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(fVar, jLongValue);
            }
            if (yVarF.f624b >= ((int) kg.g3.f26713m3.t(true))) {
                z10 = false;
            }
        }
        return Boolean.valueOf(z10);
    }
}
