package ff;

import java.util.ArrayList;
import java.util.Arrays;
import kd.s;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f22844a;

    public e() {
        this.f22844a = new ArrayList();
    }

    public e(s sVar) {
        this.f22844a = sVar;
    }

    public void a(String str, String str2, i iVar) {
        ((ArrayList) this.f22844a).add(new g(str, str2, iVar.getContentType(), iVar));
    }

    public void b(String str, String str2) {
        ((ArrayList) this.f22844a).add(new g(str, null, null, i.a.a(com.huawei.openalliance.ad.ppskit.net.http.c.f17101l, str2)));
    }

    public d c() {
        sc.d.f32657a.getClass();
        return new d(String.format("------------%016x", Arrays.copyOf(new Object[]{Long.valueOf(sc.d.f32658b.u())}, 1)), dc.s.x0((ArrayList) this.f22844a));
    }
}
