package e;

/* JADX INFO: loaded from: classes.dex */
public final class r extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21898a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21899b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r(Object obj, int i10) {
        super(0);
        this.f21898a = i10;
        this.f21899b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f21898a) {
            case 0:
                ((u) this.f21899b).b();
                return cc.r.f5602a;
            default:
                return "action invoke error\n" + ((kd.l) this.f21899b);
        }
    }
}
