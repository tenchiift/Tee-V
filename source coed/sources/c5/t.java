package c5;

import com.applovin.impl.j5;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class t implements d7.o.a, q.a, p9.d, l9.h.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5241a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5242b;

    public /* synthetic */ t(d5.b.a aVar, List list) {
        this.f5241a = 2;
        this.f5242b = list;
    }

    public /* synthetic */ t(Object obj, int i10) {
        this.f5241a = i10;
        this.f5242b = obj;
    }

    @Override // q.a
    public Object apply(Object obj) {
        switch (this.f5241a) {
            case 1:
                return ((com.applovin.impl.sdk.ad.b) this.f5242b).m((j5) obj);
            default:
                s5.j jVar = (s5.j) obj;
                ((s5.d) this.f5242b).getClass();
                return jVar;
        }
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        switch (this.f5241a) {
            case 0:
                e1 e1Var = (e1) this.f5242b;
                ((g1.b) obj).S(e1Var.f4971e, e1Var.f4977l);
                break;
            default:
                ((d5.b) obj).i();
                break;
        }
    }
}
