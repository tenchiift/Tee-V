package pd;

/* JADX INFO: loaded from: classes3.dex */
public final class p extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ q f30969a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kd.q f30970b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(q qVar, kd.q qVar2) {
        super(0);
        this.f30969a = qVar;
        this.f30970b = qVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        return "send from " + this.f30969a.f30971a + ":\n" + this.f30970b;
    }
}
