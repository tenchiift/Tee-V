package ld;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f27680a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f27681b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(String str, String str2) {
        super(0);
        this.f27680a = str;
        this.f27681b = str2;
    }

    @Override // pc.a
    public final Object invoke() {
        return "invalid argument:" + this.f27680a + "->" + this.f27681b;
    }
}
