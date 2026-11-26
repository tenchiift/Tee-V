package r3;

import com.applovin.sdk.AppLovinEventTypes;
import com.huawei.openalliance.ad.constant.bk;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class b implements u9.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f31924a = new b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final u9.c f31925b = u9.c.a(bk.f.Code);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final u9.c f31926c = u9.c.a("model");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final u9.c f31927d = u9.c.a("hardware");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final u9.c f31928e = u9.c.a("device");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final u9.c f31929f = u9.c.a(AppLovinEventTypes.USER_VIEWED_PRODUCT);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final u9.c f31930g = u9.c.a("osBuild");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final u9.c f31931h = u9.c.a("manufacturer");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final u9.c f31932i = u9.c.a("fingerprint");
    public static final u9.c j = u9.c.a("locale");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final u9.c f31933k = u9.c.a("country");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final u9.c f31934l = u9.c.a("mccMnc");

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final u9.c f31935m = u9.c.a("applicationBuild");

    @Override // u9.a
    public final void a(Object obj, v9.e eVar) throws IOException {
        a aVar = (a) obj;
        eVar.c(f31925b, aVar.l());
        eVar.c(f31926c, aVar.i());
        eVar.c(f31927d, aVar.e());
        eVar.c(f31928e, aVar.c());
        eVar.c(f31929f, aVar.k());
        eVar.c(f31930g, aVar.j());
        eVar.c(f31931h, aVar.g());
        eVar.c(f31932i, aVar.d());
        eVar.c(j, aVar.f());
        eVar.c(f31933k, aVar.b());
        eVar.c(f31934l, aVar.h());
        eVar.c(f31935m, aVar.a());
    }
}
