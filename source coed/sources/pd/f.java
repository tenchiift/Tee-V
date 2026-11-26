package pd;

import java.net.InetAddress;

/* JADX INFO: loaded from: classes3.dex */
public final class f extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f30948a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ InetAddress f30949b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ nd.e f30950c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(d dVar, InetAddress inetAddress, nd.e eVar) {
        super(0);
        this.f30948a = dVar;
        this.f30949b = inetAddress;
        this.f30950c = eVar;
    }

    @Override // pc.a
    public final Object invoke() {
        return "receive ssdp notify from " + this.f30949b + " in " + this.f30948a.f30944c.f30971a.getAddress() + ":\n" + this.f30950c;
    }
}
