package com.google.android.exoplayer2.drm;

import android.net.Uri;
import android.text.TextUtils;
import c7.b0;
import c7.r;
import c7.u;
import d7.j0;
import h5.m;
import java.io.ByteArrayOutputStream;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import pg.q;
import q9.m0;

/* JADX INFO: loaded from: classes.dex */
public final class j implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r.a f9543a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9544b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f9545c = new HashMap();

    public j(String str, r.a aVar) {
        this.f9543a = aVar;
        this.f9544b = str;
    }

    public static byte[] c(r.a aVar, String str, byte[] bArr, Map map) throws m {
        Map<String, List<String>> map2;
        List<String> list;
        r rVar = new r(aVar.f5488c, aVar.f5489d, aVar.f5490e, aVar.f5491f, aVar.f5486a);
        q qVar = aVar.f5487b;
        if (qVar != null) {
            rVar.h(qVar);
        }
        b0 b0Var = new b0(rVar);
        Map map3 = Collections.EMPTY_MAP;
        Uri uri = Uri.parse(str);
        d7.a.f(uri, "The uri must be set.");
        c7.l lVar = new c7.l(uri, 2, bArr, map, 0L, -1L, null, 1);
        int i10 = 0;
        c7.l lVar2 = lVar;
        int i11 = 0;
        while (true) {
            try {
                c7.k kVar = new c7.k(b0Var, lVar2);
                try {
                    int i12 = j0.f21513a;
                    byte[] bArr2 = new byte[4096];
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    while (true) {
                        int i13 = kVar.read(bArr2);
                        if (i13 == -1) {
                            byte[] byteArray = byteArrayOutputStream.toByteArray();
                            j0.i(kVar);
                            return byteArray;
                        }
                        byteArrayOutputStream.write(bArr2, i10, i13);
                        Uri uri2 = b0Var.f5376c;
                        uri2.getClass();
                        throw new m(lVar, uri2, b0Var.f5374a.c(), b0Var.f5375b, e);
                    }
                } catch (u.c e10) {
                    try {
                        int i14 = e10.f5496b;
                        String str2 = null;
                        if ((i14 == 307 || i14 == 308) && i11 < 5 && (map2 = e10.f5497c) != null && (list = map2.get("Location")) != null && !list.isEmpty()) {
                            str2 = list.get(i10);
                        }
                        if (str2 == null) {
                            throw e10;
                        }
                        i11++;
                        c7.l.a aVarA = lVar2.a();
                        Uri uri3 = Uri.parse(str2);
                        aVarA.f5422a = uri3;
                        d7.a.f(uri3, "The uri must be set.");
                        c7.l lVar3 = new c7.l(aVarA.f5422a, aVarA.f5423b, aVarA.f5424c, aVarA.f5425d, aVarA.f5426e, aVarA.f5427f, aVarA.f5428g, aVarA.f5429h);
                        j0.i(kVar);
                        lVar2 = lVar3;
                        i10 = 0;
                    } catch (Throwable th2) {
                        j0.i(kVar);
                        throw th2;
                    }
                }
            } catch (Exception e11) {
                Uri uri4 = b0Var.f5376c;
                uri4.getClass();
                throw new m(lVar, uri4, b0Var.f5374a.c(), b0Var.f5375b, e11);
            }
        }
    }

    @Override // com.google.android.exoplayer2.drm.l
    public final byte[] a(UUID uuid, h.b bVar) throws m {
        return c(this.f9543a, bVar.f9538b + "&signedRequest=" + j0.o(bVar.f9537a), null, Collections.EMPTY_MAP);
    }

    @Override // com.google.android.exoplayer2.drm.l
    public final byte[] b(UUID uuid, h.a aVar) throws m {
        String str;
        String str2 = aVar.f9536b;
        if (TextUtils.isEmpty(str2)) {
            str2 = this.f9544b;
        }
        if (TextUtils.isEmpty(str2)) {
            Map map = Collections.EMPTY_MAP;
            Uri uri = Uri.EMPTY;
            d7.a.f(uri, "The uri must be set.");
            throw new m(new c7.l(uri, 1, null, map, 0L, -1L, null, 0), uri, m0.f31547g, 0L, new IllegalStateException("No license URL"));
        }
        HashMap map2 = new HashMap();
        UUID uuid2 = c5.f.f4989e;
        if (uuid2.equals(uuid)) {
            str = "text/xml";
        } else {
            str = c5.f.f4987c.equals(uuid) ? "application/json" : "application/octet-stream";
        }
        map2.put("Content-Type", str);
        if (uuid2.equals(uuid)) {
            map2.put("SOAPAction", "http://schemas.microsoft.com/DRM/2007/03/protocols/AcquireLicense");
        }
        synchronized (this.f9545c) {
            map2.putAll(this.f9545c);
        }
        return c(this.f9543a, str2, aVar.f9535a, map2);
    }

    public final void d(String str, String str2) {
        str.getClass();
        str2.getClass();
        synchronized (this.f9545c) {
            this.f9545c.put(str, str2);
        }
    }
}
