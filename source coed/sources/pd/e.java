package pd;

import java.net.InetAddress;

/* JADX INFO: loaded from: classes3.dex */
public final class e extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f30946a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ InetAddress f30947b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(d dVar, InetAddress inetAddress) {
        super(0);
        this.f30946a = dVar;
        this.f30947b = inetAddress;
    }

    @Override // pc.a
    public final Object invoke() {
        return "IP version mismatch:" + this.f30947b + ' ' + this.f30946a.f30944c.f30971a;
    }
}
