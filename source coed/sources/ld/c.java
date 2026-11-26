package ld;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27678a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27679b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(Object obj, int i10) {
        super(0);
        this.f27678a = i10;
        this.f27679b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f27678a) {
            case 0:
                return "action invoke:\n" + ((kd.k) this.f27679b);
            default:
                return dc.s.x0(((x) this.f27679b).f27767b.values());
        }
    }
}
