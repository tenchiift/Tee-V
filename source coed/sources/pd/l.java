package pd;

/* JADX INFO: loaded from: classes3.dex */
public final class l extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ j f30963a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(j jVar) {
        super(0);
        this.f30963a = jVar;
    }

    @Override // pc.a
    public final Object invoke() {
        kd.k.a aVar = new kd.k.a(0);
        kd.k kVar = new kd.k(aVar, new nd.c(aVar, null));
        nd.e eVar = new nd.e(kVar, new nd.d(kVar, null));
        aVar.f26464a = "M-SEARCH";
        aVar.f26465b = "*";
        kVar.setHeader("HOST", this.f30963a.f30958c.f30976f.f30937c);
        kVar.setHeader("MAN", "\"ssdp:discover\"");
        kVar.setHeader("MX", "1");
        kVar.setHeader("ST", "ssdp:all");
        return eVar;
    }
}
