package r3;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class g implements u9.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final g f31957a = new g();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final u9.c f31958b = u9.c.a("networkType");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final u9.c f31959c = u9.c.a("mobileSubtype");

    @Override // u9.a
    public final void a(Object obj, v9.e eVar) throws IOException {
        s sVar = (s) obj;
        eVar.c(f31958b, sVar.b());
        eVar.c(f31959c, sVar.a());
    }
}
