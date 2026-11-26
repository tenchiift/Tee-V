package ah;

import android.app.Activity;
import android.util.JsonWriter;
import java.io.IOException;
import java.util.concurrent.Semaphore;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f1 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f787a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f788b;

    public /* synthetic */ f1(Object obj, int i10) {
        this.f787a = i10;
        this.f788b = obj;
    }

    /* JADX WARN: Type inference failed for: r8v2, types: [java.lang.Object, java.util.Map] */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        Integer numValueOf;
        int i10 = this.f787a;
        Object obj3 = this.f788b;
        switch (i10) {
            case 0:
                String str = (String) obj3;
                JsonWriter jsonWriter = (JsonWriter) obj2;
                Object obj4 = ((m1) obj).u.get(str);
                if (obj4 != null) {
                    jsonWriter.name(str).value((Integer) obj4);
                }
                break;
            case 1:
                Semaphore semaphore = vh.h0.f35876a;
                vh.h0.i((Activity) obj3, (ng.e) obj2, (ng.c) obj);
                break;
            default:
                vh.r0 r0Var = (vh.r0) obj3;
                og.a0.a aVar = r0Var.f35982b;
                Integer num = (Integer) obj;
                int iIntValue = num.intValue();
                Integer num2 = (Integer) obj2;
                int iIntValue2 = num2.intValue();
                if (iIntValue == 0 && iIntValue2 == 0) {
                    numValueOf = null;
                } else if (iIntValue < 0) {
                    numValueOf = Integer.valueOf((int) ((ag.h0.s(num) - ag.h0.t(num2)) / 1000));
                } else {
                    numValueOf = Integer.valueOf((int) ((ag.h0.t(num2) + ag.h0.s(num)) / 1000));
                }
                String[] strArr = xa.k.f36809a;
                if (numValueOf == null) {
                    aVar.f29897m.i(a.f(11158325035008L, strArr), null);
                } else {
                    aVar.f29897m.i(a.f(11175504904192L, strArr), androidx.appcompat.app.s.e("Timeout(ms=", (long) (numValueOf.doubleValue() * 1000), ")"));
                }
                vh.r0.d(null);
                r0Var.e();
                break;
        }
        return cc.r.f5602a;
    }
}
