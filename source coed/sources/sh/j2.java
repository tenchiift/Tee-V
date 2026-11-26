package sh;

import android.os.Handler;
import android.widget.TextView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class j2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h2 f32929a;

    public j2(h2 h2Var) {
        this.f32929a = h2Var;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String str = (String) obj;
        String[] strArr = xa.k.f36809a;
        ah.a.f(139625091825664L, strArr);
        cc.n nVar = ag.g0.f588c;
        h2 h2Var = this.f32929a;
        h2.a aVar = h2Var.f32872g;
        if (aVar == null) {
            ah.a.f(139637976727552L, strArr);
            aVar = null;
        }
        TextView textView = aVar.f32880g;
        Integer num = -1;
        long jLongValue = num.longValue();
        i2 i2Var = new i2(textView != null ? new WeakReference(textView) : null, h2Var, str);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(i2Var);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(i2Var, jLongValue);
        }
        return cc.r.f5602a;
    }
}
