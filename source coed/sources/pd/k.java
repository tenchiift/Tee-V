package pd;

import java.net.InetAddress;

/* JADX INFO: loaded from: classes3.dex */
public final class k extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ j f30960a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ InetAddress f30961b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ nd.f f30962c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(j jVar, InetAddress inetAddress, nd.f fVar) {
        super(0);
        this.f30960a = jVar;
        this.f30961b = inetAddress;
        this.f30962c = fVar;
    }

    @Override // pc.a
    public final Object invoke() {
        return "receive ssdp search response from " + this.f30961b + " to " + this.f30960a.f30958c.f30971a.getAddress() + ":\n" + this.f30962c;
    }
}
