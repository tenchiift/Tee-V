package c5;

import com.applovin.impl.f2;
import com.applovin.impl.g2;
import com.applovin.impl.u4;
import com.applovin.impl.v2;
import com.applovin.impl.y1;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdRewardListener;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class x0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5335a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5336b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5337c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f5338d;

    public /* synthetic */ x0(Object obj, Object obj2, Object obj3, int i10) {
        this.f5335a = i10;
        this.f5336b = obj;
        this.f5337c = obj2;
        this.f5338d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f5335a) {
            case 0:
                y0 y0Var = (y0) this.f5336b;
                q9.r.a aVar = (q9.r.a) this.f5337c;
                g6.q.a aVar2 = (g6.q.a) this.f5338d;
                d5.a aVar3 = y0Var.f5343c;
                q9.l0 l0VarC = aVar.c();
                d5.a.C0212a c0212a = aVar3.f21429c;
                e eVar = aVar3.f21432f;
                eVar.getClass();
                c0212a.getClass();
                c0212a.f21436b = q9.r.H(l0VarC);
                if (!l0VarC.isEmpty()) {
                    c0212a.f21439e = (g6.q.a) l0VarC.get(0);
                    aVar2.getClass();
                    c0212a.f21440f = aVar2;
                }
                if (c0212a.f21438d == null) {
                    c0212a.f21438d = d5.a.C0212a.b(eVar, c0212a.f21436b, c0212a.f21439e, c0212a.f21435a);
                }
                c0212a.d(eVar.t());
                break;
            case 1:
                ((g2) this.f5336b).b((f2) this.f5337c, (List) this.f5338d);
                break;
            case 2:
                v2.f((AppLovinAdRewardListener) this.f5336b, (AppLovinAd) this.f5337c, (Map) this.f5338d);
                break;
            default:
                ((y1) this.f5336b).a((com.applovin.impl.b) this.f5337c, (u4) this.f5338d);
                break;
        }
    }
}
