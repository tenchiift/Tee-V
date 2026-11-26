package c5;

import com.applovin.impl.i6;
import com.applovin.impl.n4;
import com.applovin.impl.q3;
import com.unity3d.services.banners.BannerView;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5084a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5085b;

    public /* synthetic */ k0(m0 m0Var, h1 h1Var) {
        this.f5084a = 0;
        this.f5085b = h1Var;
    }

    public /* synthetic */ k0(Object obj, int i10) {
        this.f5084a = i10;
        this.f5085b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f5084a) {
            case 0:
                h1 h1Var = (h1) this.f5085b;
                try {
                    synchronized (h1Var) {
                    }
                    try {
                        h1Var.f5015a.handleMessage(h1Var.f5018d, h1Var.f5019e);
                        return;
                    } finally {
                        h1Var.b(true);
                    }
                } catch (m e10) {
                    d7.p.c("ExoPlayerImplInternal", "Unexpected error delivering message on external thread.", e10);
                    throw new RuntimeException(e10);
                }
            case 1:
                ((i6) this.f5085b).e();
                return;
            case 2:
                ((n4) this.f5085b).s();
                return;
            case 3:
                ((q3) this.f5085b).notifyDataSetChanged();
                return;
            default:
                ((BannerView) this.f5085b).lambda$addScarContainer$0();
                return;
        }
    }
}
