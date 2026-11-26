package ah;

import com.applovin.impl.h6;
import com.applovin.impl.o8;
import com.unity3d.services.ads.operation.show.ShowOperationState;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a5 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f647a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f648b;

    public /* synthetic */ a5(Object obj, int i10) {
        this.f647a = i10;
        this.f648b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f647a;
        Object obj = this.f648b;
        switch (i10) {
            case 0:
                d5 d5Var = (d5) obj;
                if (kg.g3.H1.l(true)) {
                    cc.n nVar = ag.g0.f588c;
                    if (ag.h0.s(Integer.valueOf((int) kg.g3.f26765v4.t(true))) + d5Var.f743d < System.currentTimeMillis() + ag.g0.f586a) {
                        d5Var.f743d = System.currentTimeMillis() + ag.g0.f586a;
                        d5Var.f(false);
                    }
                    break;
                }
                break;
            case 1:
                ((com.applovin.impl.c2) obj).M();
                break;
            case 2:
                ((h6) obj).e();
                break;
            case 3:
                ((com.applovin.impl.l4) obj).g();
                break;
            case 4:
                ((com.applovin.impl.n4) obj).t();
                break;
            case 5:
                o8.d((com.applovin.impl.sdk.l) obj);
                break;
            case 6:
                ShowOperationState.a((ShowOperationState) obj);
                break;
            default:
                e.k.a((e.k) obj);
                break;
        }
    }
}
