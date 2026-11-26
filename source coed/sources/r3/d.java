package r3;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class d implements u9.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f31938a = new d();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final u9.c f31939b = u9.c.a("clientType");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final u9.c f31940c = u9.c.a("androidClientInfo");

    @Override // u9.a
    public final void a(Object obj, v9.e eVar) throws IOException {
        p pVar = (p) obj;
        eVar.c(f31939b, pVar.b());
        eVar.c(f31940c, pVar.a());
    }
}
