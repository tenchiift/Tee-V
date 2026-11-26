package r3;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class e implements u9.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final e f31941a = new e();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final u9.c f31942b = u9.c.a("eventTimeMs");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final u9.c f31943c = u9.c.a("eventCode");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final u9.c f31944d = u9.c.a("eventUptimeMs");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final u9.c f31945e = u9.c.a("sourceExtension");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final u9.c f31946f = u9.c.a("sourceExtensionJsonProto3");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final u9.c f31947g = u9.c.a("timezoneOffsetSeconds");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final u9.c f31948h = u9.c.a("networkConnectionInfo");

    @Override // u9.a
    public final void a(Object obj, v9.e eVar) throws IOException {
        q qVar = (q) obj;
        eVar.b(f31942b, qVar.b());
        eVar.c(f31943c, qVar.a());
        eVar.b(f31944d, qVar.c());
        eVar.c(f31945e, qVar.e());
        eVar.c(f31946f, qVar.f());
        eVar.b(f31947g, qVar.g());
        eVar.c(f31948h, qVar.d());
    }
}
