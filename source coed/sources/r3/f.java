package r3;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class f implements u9.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final f f31949a = new f();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final u9.c f31950b = u9.c.a("requestTimeMs");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final u9.c f31951c = u9.c.a("requestUptimeMs");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final u9.c f31952d = u9.c.a("clientInfo");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final u9.c f31953e = u9.c.a("logSource");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final u9.c f31954f = u9.c.a("logSourceName");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final u9.c f31955g = u9.c.a("logEvent");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final u9.c f31956h = u9.c.a("qosTier");

    @Override // u9.a
    public final void a(Object obj, v9.e eVar) throws IOException {
        r rVar = (r) obj;
        eVar.b(f31950b, rVar.f());
        eVar.b(f31951c, rVar.g());
        eVar.c(f31952d, rVar.a());
        eVar.c(f31953e, rVar.c());
        eVar.c(f31954f, rVar.d());
        eVar.c(f31955g, rVar.b());
        eVar.c(f31956h, rVar.e());
    }
}
