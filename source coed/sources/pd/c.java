package pd;

import java.net.InetAddress;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ kd.q f30940a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ InetAddress f30941b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(kd.q qVar, InetAddress inetAddress) {
        super(0);
        this.f30940a = qVar;
        this.f30941b = inetAddress;
    }

    @Override // pc.a
    public final Object invoke() {
        return "Location: " + this.f30940a.getLocation() + " is invalid from " + this.f30941b;
    }
}
