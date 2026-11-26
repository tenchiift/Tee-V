package ld;

/* JADX INFO: loaded from: classes3.dex */
public final class n extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ v f27715a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(v vVar) {
        super(0);
        this.f27715a = vVar;
    }

    @Override // pc.a
    public final Object invoke() {
        StringBuilder sb2 = new StringBuilder("discoverDevice:[");
        v vVar = this.f27715a;
        sb2.append(vVar.f27741k);
        sb2.append("](");
        sb2.append(vVar.f());
        sb2.append(')');
        return sb2.toString();
    }
}
