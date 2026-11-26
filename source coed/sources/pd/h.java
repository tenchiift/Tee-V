package pd;

import a1.s;
import java.net.NetworkInterface;

/* JADX INFO: loaded from: classes3.dex */
public final class h extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ qd.d f30952a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ s f30953b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(qd.d dVar, s sVar) {
        super(1);
        this.f30952a = dVar;
        this.f30953b = sVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        NetworkInterface networkInterface = (NetworkInterface) obj;
        qd.d dVar = this.f30952a;
        a aVar = a.IP_V4;
        s sVar = this.f30953b;
        try {
            d dVar2 = new d(dVar, aVar, networkInterface);
            dVar2.f30942a = sVar;
            return dVar2;
        } catch (IllegalArgumentException unused) {
            androidx.lifecycle.s.h();
            return null;
        }
    }
}
