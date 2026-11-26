package c7;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.j0;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class p implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f5463a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f5464b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i f5465c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public t f5466d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f5467e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public f f5468f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public i f5469g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public d0 f5470h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public h f5471i;
    public a0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public i f5472k;

    public p(Context context, i iVar) {
        this.f5463a = context.getApplicationContext();
        iVar.getClass();
        this.f5465c = iVar;
        this.f5464b = new ArrayList();
    }

    public static void q(i iVar, c0 c0Var) {
        if (iVar != null) {
            iVar.h(c0Var);
        }
    }

    @Override // c7.i
    public final Map<String, List<String>> c() {
        i iVar = this.f5472k;
        return iVar == null ? Collections.EMPTY_MAP : iVar.c();
    }

    @Override // c7.i
    public final void close() throws IOException {
        i iVar = this.f5472k;
        if (iVar != null) {
            try {
                iVar.close();
            } finally {
                this.f5472k = null;
            }
        }
    }

    public final void g(i iVar) {
        int i10 = 0;
        while (true) {
            ArrayList arrayList = this.f5464b;
            if (i10 >= arrayList.size()) {
                return;
            }
            iVar.h((c0) arrayList.get(i10));
            i10++;
        }
    }

    @Override // c7.i
    public final Uri getUri() {
        i iVar = this.f5472k;
        if (iVar == null) {
            return null;
        }
        return iVar.getUri();
    }

    @Override // c7.i
    public final void h(c0 c0Var) {
        c0Var.getClass();
        this.f5465c.h(c0Var);
        this.f5464b.add(c0Var);
        q(this.f5466d, c0Var);
        q(this.f5467e, c0Var);
        q(this.f5468f, c0Var);
        q(this.f5469g, c0Var);
        q(this.f5470h, c0Var);
        q(this.f5471i, c0Var);
        q(this.j, c0Var);
    }

    @Override // c7.i
    public final long m(l lVar) throws IOException {
        d7.a.d(this.f5472k == null);
        Uri uri = lVar.f5414a;
        String scheme = uri.getScheme();
        int i10 = j0.f21513a;
        String scheme2 = uri.getScheme();
        boolean zIsEmpty = TextUtils.isEmpty(scheme2);
        Context context = this.f5463a;
        if (zIsEmpty || "file".equals(scheme2)) {
            String path = uri.getPath();
            if (path == null || !path.startsWith("/android_asset/")) {
                if (this.f5466d == null) {
                    t tVar = new t(false);
                    this.f5466d = tVar;
                    g(tVar);
                }
                this.f5472k = this.f5466d;
            } else {
                if (this.f5467e == null) {
                    b bVar = new b(context);
                    this.f5467e = bVar;
                    g(bVar);
                }
                this.f5472k = this.f5467e;
            }
        } else if ("asset".equals(scheme)) {
            if (this.f5467e == null) {
                b bVar2 = new b(context);
                this.f5467e = bVar2;
                g(bVar2);
            }
            this.f5472k = this.f5467e;
        } else if ("content".equals(scheme)) {
            if (this.f5468f == null) {
                f fVar = new f(context);
                this.f5468f = fVar;
                g(fVar);
            }
            this.f5472k = this.f5468f;
        } else {
            boolean zEquals = "rtmp".equals(scheme);
            i iVar = this.f5465c;
            if (zEquals) {
                if (this.f5469g == null) {
                    try {
                        int i11 = k5.a.f26232g;
                        i iVar2 = (i) k5.a.class.getConstructor(null).newInstance(null);
                        this.f5469g = iVar2;
                        g(iVar2);
                    } catch (ClassNotFoundException unused) {
                        d7.p.f("DefaultDataSource", "Attempting to play RTMP stream without depending on the RTMP extension");
                    } catch (Exception e10) {
                        throw new RuntimeException("Error instantiating RTMP extension", e10);
                    }
                    if (this.f5469g == null) {
                        this.f5469g = iVar;
                    }
                }
                this.f5472k = this.f5469g;
            } else if ("udp".equals(scheme)) {
                if (this.f5470h == null) {
                    d0 d0Var = new d0(2000, aw.ck);
                    this.f5470h = d0Var;
                    g(d0Var);
                }
                this.f5472k = this.f5470h;
            } else if ("data".equals(scheme)) {
                if (this.f5471i == null) {
                    h hVar = new h(false);
                    this.f5471i = hVar;
                    g(hVar);
                }
                this.f5472k = this.f5471i;
            } else if ("rawresource".equals(scheme) || "android.resource".equals(scheme)) {
                if (this.j == null) {
                    a0 a0Var = new a0(context);
                    this.j = a0Var;
                    g(a0Var);
                }
                this.f5472k = this.j;
            } else {
                this.f5472k = iVar;
            }
        }
        return this.f5472k.m(lVar);
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        i iVar = this.f5472k;
        iVar.getClass();
        return iVar.read(bArr, i10, i11);
    }
}
