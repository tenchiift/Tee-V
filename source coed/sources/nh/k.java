package nh;

import ag.g0;
import ah.m2;
import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import java.io.IOException;
import java.io.Reader;
import java.util.List;
import java.util.concurrent.Semaphore;
import sh.q1;
import vg.a1;
import vh.h0;
import wh.t0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29139a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f29140b;

    public /* synthetic */ k(Object obj, int i10) {
        this.f29139a = i10;
        this.f29140b = obj;
    }

    /* JADX WARN: Type inference failed for: r1v4, types: [T, vg.a1$a] */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        boolean z10 = true;
        switch (this.f29139a) {
            case 0:
                l lVar = (l) this.f29140b;
                Semaphore semaphore = h0.f35876a;
                h0.i(lVar.f29141a, (ng.e) obj, null);
                return cc.r.f5602a;
            case 1:
                ((q1) this.f29140b).f33159e.f29210x = new xg.b((String) obj);
                return cc.r.f5602a;
            case 2:
                Semaphore semaphore2 = h0.f35876a;
                h0.i((Activity) this.f29140b, (ng.e) obj, null);
                return cc.r.f5602a;
            case 3:
                return Boolean.valueOf(!((th.m) this.f29140b).f34518b.b(obj));
            case 4:
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) this.f29140b;
                String str = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(67740224192512L, strArr);
                if (yVar.f27029a <= 0 || xc.n.y(str, ah.a.f(67748814127104L, strArr), false)) {
                    z10 = false;
                } else {
                    yVar.f27029a--;
                }
                return Boolean.valueOf(z10);
            case 5:
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) this.f29140b;
                a0Var.f27018a = new a1.a();
                cc.n nVar = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    ag.k.d(jsonReaderE, new ag.j(5, jsonReaderE, a0Var));
                    cc.r rVar = cc.r.f5602a;
                    jsonReaderE.close();
                    return cc.r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
            case 6:
                m2 m2Var = (m2) this.f29140b;
                t0 t0Var = wh.a.f36431a;
                wh.a.d(t0.c.a((String) obj));
                m2Var.invoke();
                return cc.r.f5602a;
            default:
                xg.c cVar = (xg.c) this.f29140b;
                cc.n nVar2 = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                xg.c.RunnableC0391c runnableC0391c = new xg.c.RunnableC0391c((List) obj, cVar);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(runnableC0391c);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(runnableC0391c, jLongValue);
                }
                return cc.r.f5602a;
        }
    }
}
