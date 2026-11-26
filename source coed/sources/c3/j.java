package c3;

import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Looper;
import android.os.NetworkOnMainThreadException;
import android.webkit.MimeTypeMap;
import androidx.appcompat.view.menu.r;
import cc.n;
import com.unity3d.services.core.network.model.HttpRequest;
import java.io.IOException;
import java.util.Map;
import okhttp3.CacheControl;
import okhttp3.Call;
import okhttp3.MediaType;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import rh.v;
import vd.b0;
import vd.c0;
import vd.z;
import z2.t;

/* JADX INFO: loaded from: classes.dex */
public final class j implements h {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final CacheControl f4721f = new CacheControl.Builder().noCache().noStore().build();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final CacheControl f4722g = new CacheControl.Builder().noCache().onlyIfCached().build();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f4723a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f4724b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f4725c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f4726d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f4727e;

    public static final class a implements h.a<Uri> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Object f4728a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final n f4729b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f4730c;

        public a(cc.e eVar, n nVar, boolean z10) {
            this.f4728a = eVar;
            this.f4729b = nVar;
            this.f4730c = z10;
        }

        /* JADX WARN: Type inference failed for: r3v0, types: [cc.e, java.lang.Object] */
        @Override // c3.h.a
        public final h a(Object obj, h3.l lVar) {
            Uri uri = (Uri) obj;
            if (!kotlin.jvm.internal.l.a(uri.getScheme(), "http") && !kotlin.jvm.internal.l.a(uri.getScheme(), HttpRequest.DEFAULT_SCHEME)) {
                return null;
            }
            return new j(uri.toString(), lVar, this.f4728a, this.f4729b, this.f4730c);
        }
    }

    @ic.e(c = "coil.fetch.HttpUriFetcher", f = "HttpUriFetcher.kt", l = {77, 106}, m = "fetch")
    public static final class b extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public j f4731a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public a3.a.b f4732b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Object f4733c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public /* synthetic */ Object f4734d;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f4736f;

        public b(ic.c cVar) {
            super(cVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f4734d = obj;
            this.f4736f |= Integer.MIN_VALUE;
            return j.this.a(this);
        }
    }

    public j(String str, h3.l lVar, cc.e eVar, n nVar, boolean z10) {
        this.f4723a = str;
        this.f4724b = lVar;
        this.f4725c = eVar;
        this.f4726d = nVar;
        this.f4727e = z10;
    }

    public static String d(String str, MediaType mediaType) {
        String strB;
        String string = mediaType != null ? mediaType.toString() : null;
        if ((string == null || xc.l.w(string, com.huawei.openalliance.ad.ppskit.net.http.c.f17101l, false)) && (strB = m3.j.b(MimeTypeMap.getSingleton(), str)) != null) {
            return strB;
        }
        if (string != null) {
            return xc.n.h0(string, ';');
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:109:0x0206  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Code duplicated, block: B:90:0x01bc A[Catch: Exception -> 0x01ea, TryCatch #4 {Exception -> 0x01ea, blocks: (B:88:0x01b4, B:90:0x01bc, B:94:0x01e6, B:98:0x01ed, B:99:0x01f2), top: B:117:0x01b4 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x01e4  */
    /* JADX WARN: Code duplicated, block: B:93:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:98:0x01ed A[Catch: Exception -> 0x01ea, TryCatch #4 {Exception -> 0x01ea, blocks: (B:88:0x01b4, B:90:0x01bc, B:94:0x01e6, B:98:0x01ed, B:99:0x01f2), top: B:117:0x01b4 }] */
    /* JADX WARN: Type inference failed for: r4v14, types: [cc.e, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r4v4, types: [cc.e, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r4v6, types: [cc.e, java.lang.Object] */
    @Override // c3.h
    public final Object a(gc.d<? super g> dVar) throws Exception {
        b bVar;
        a3.g.b bVarB;
        a3.a.b bVar2;
        g3.b bVarA;
        g3.b bVar3;
        j jVar;
        a3.a aVar;
        a3.a.b bVar4;
        Response response;
        j jVar2;
        Response response2;
        ResponseBody responseBodyBody;
        if (dVar instanceof b) {
            bVar = (b) dVar;
            int i10 = bVar.f4736f;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                bVar.f4736f = i10 - Integer.MIN_VALUE;
            } else {
                bVar = new b((ic.c) dVar);
            }
        } else {
            bVar = new b((ic.c) dVar);
        }
        Object objB = bVar.f4734d;
        int i11 = bVar.f4736f;
        z2.d dVar2 = z2.d.f37283d;
        z2.d dVar3 = z2.d.f37282c;
        hc.a aVar2 = hc.a.f23978a;
        if (i11 == 0) {
            cc.l.a(objB);
            h3.l lVar = this.f4724b;
            boolean zB = r.b(lVar.f23798n);
            String str = this.f4723a;
            if (!zB || (aVar = (a3.a) this.f4726d.getValue()) == null) {
                bVarB = null;
            } else {
                String str2 = lVar.f23794i;
                if (str2 == null) {
                    str2 = str;
                }
                bVarB = aVar.b(str2);
            }
            try {
                if (bVarB != null) {
                    Long l10 = c().g(bVarB.n()).f35431d;
                    if (l10 != null && l10.longValue() == 0) {
                        return new m(g(bVarB), d(str, null), dVar3);
                    }
                    if (!this.f4727e) {
                        z2.l lVarG = g(bVarB);
                        g3.a aVarF = f(bVarB);
                        return new m(lVarG, d(str, aVarF != null ? (MediaType) aVarF.f23090b.getValue() : null), dVar3);
                    }
                    bVarA = new g3.b.C0231b(e(), f(bVarB)).a();
                    g3.a aVar3 = bVarA.f23096b;
                    if (bVarA.f23095a == null && aVar3 != null) {
                        return new m(g(bVarB), d(str, (MediaType) aVar3.f23090b.getValue()), dVar3);
                    }
                } else {
                    bVarA = new g3.b.C0231b(e(), null).a();
                }
                Request request = bVarA.f23095a;
                bVar.f4731a = this;
                bVar.f4732b = bVarB;
                bVar.f4733c = bVarA;
                bVar.f4736f = 1;
                Object objB2 = b(request, bVar);
                if (objB2 == aVar2) {
                    return aVar2;
                }
                a3.g.b bVar5 = bVarB;
                bVar3 = bVarA;
                objB = objB2;
                bVar2 = bVar5;
                jVar = this;
            } catch (Exception e10) {
                e = e10;
                bVar2 = bVarB;
                if (bVar2 != null) {
                    m3.j.a(bVar2);
                }
                throw e;
            }
        } else {
            if (i11 != 1) {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                response = (Response) bVar.f4733c;
                bVar4 = bVar.f4732b;
                jVar2 = bVar.f4731a;
                try {
                    cc.l.a(objB);
                    response2 = (Response) objB;
                    try {
                        Bitmap.Config[] configArr = m3.j.f28036a;
                        responseBodyBody = response2.body();
                        if (responseBodyBody != null) {
                            throw new IllegalStateException("response body == null");
                        }
                        jVar2.getClass();
                        t tVar = new t(responseBodyBody.source(), new v(jVar2.f4724b.f23786a, 1), null);
                        String strD = d(jVar2.f4723a, responseBodyBody.contentType());
                        if (response2.networkResponse() != null) {
                            dVar2 = dVar3;
                        }
                        return new m(tVar, strD, dVar2);
                    } catch (Exception e11) {
                        e = e11;
                        response = response2;
                        try {
                            m3.j.a(response);
                            throw e;
                        } catch (Exception e12) {
                            e = e12;
                            bVar2 = bVar4;
                            if (bVar2 != null) {
                                m3.j.a(bVar2);
                            }
                            throw e;
                        }
                    }
                } catch (Exception e13) {
                    e = e13;
                    m3.j.a(response);
                    throw e;
                }
            }
            bVar3 = (g3.b) bVar.f4733c;
            bVar2 = bVar.f4732b;
            jVar = bVar.f4731a;
            try {
                cc.l.a(objB);
            } catch (Exception e14) {
                e = e14;
                if (bVar2 != null) {
                    m3.j.a(bVar2);
                }
                throw e;
            }
        }
        Response response3 = (Response) objB;
        Bitmap.Config[] configArr2 = m3.j.f28036a;
        ResponseBody responseBodyBody2 = response3.body();
        if (responseBodyBody2 == null) {
            throw new IllegalStateException("response body == null");
        }
        try {
            a3.a.b bVarH = jVar.h(bVar2, bVar3.f23095a, response3, bVar3.f23096b);
            String str3 = jVar.f4723a;
            try {
                if (bVarH != null) {
                    z2.l lVarG2 = jVar.g(bVarH);
                    g3.a aVarF2 = jVar.f(bVarH);
                    return new m(lVarG2, d(str3, aVarF2 != null ? (MediaType) aVarF2.f23090b.getValue() : null), dVar2);
                }
                if (responseBodyBody2.source().request(1L)) {
                    t tVar2 = new t(responseBodyBody2.source(), new v(jVar.f4724b.f23786a, 1), null);
                    String strD2 = d(str3, responseBodyBody2.contentType());
                    if (response3.networkResponse() == null) {
                        dVar2 = dVar3;
                    }
                    return new m(tVar2, strD2, dVar2);
                }
                m3.j.a(response3);
                Request requestE = jVar.e();
                bVar.f4731a = jVar;
                bVar.f4732b = bVarH;
                bVar.f4733c = response3;
                bVar.f4736f = 2;
                objB = jVar.b(requestE, bVar);
                if (objB == aVar2) {
                    return aVar2;
                }
                bVar4 = bVarH;
                jVar2 = jVar;
                response = response3;
                response2 = (Response) objB;
                Bitmap.Config[] configArr3 = m3.j.f28036a;
                responseBodyBody = response2.body();
                if (responseBodyBody != null) {
                    throw new IllegalStateException("response body == null");
                }
                jVar2.getClass();
                t tVar3 = new t(responseBodyBody.source(), new v(jVar2.f4724b.f23786a, 1), null);
                String strD3 = d(jVar2.f4723a, responseBodyBody.contentType());
                if (response2.networkResponse() != null) {
                    dVar2 = dVar3;
                }
                return new m(tVar3, strD3, dVar2);
            } catch (Exception e15) {
                e = e15;
                bVar4 = bVarH;
                response = response3;
                m3.j.a(response);
                throw e;
            }
        } catch (Exception e16) {
            e = e16;
            bVar4 = bVar2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Type inference failed for: r1v2, types: [cc.e, java.lang.Object] */
    public final Object b(Request request, ic.c cVar) throws IOException {
        k kVar;
        Response responseExecute;
        if (cVar instanceof k) {
            kVar = (k) cVar;
            int i10 = kVar.f4739c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                kVar.f4739c = i10 - Integer.MIN_VALUE;
            } else {
                kVar = new k(this, cVar);
            }
        } else {
            kVar = new k(this, cVar);
        }
        Object objR = kVar.f4737a;
        int i11 = kVar.f4739c;
        if (i11 == 0) {
            cc.l.a(objR);
            Bitmap.Config[] configArr = m3.j.f28036a;
            boolean zA = kotlin.jvm.internal.l.a(Looper.myLooper(), Looper.getMainLooper());
            ?? r10 = this.f4725c;
            if (!zA) {
                Call callNewCall = ((Call.Factory) r10.getValue()).newCall(request);
                kVar.f4739c = 1;
                zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(kVar));
                iVar.s();
                m3.k kVar2 = new m3.k(callNewCall, iVar);
                callNewCall.enqueue(kVar2);
                iVar.u(kVar2);
                objR = iVar.r();
                hc.a aVar = hc.a.f23978a;
                if (objR == aVar) {
                    return aVar;
                }
            } else {
                if (r.b(this.f4724b.f23799o)) {
                    throw new NetworkOnMainThreadException();
                }
                responseExecute = ((Call.Factory) r10.getValue()).newCall(request).execute();
            }
            if (!responseExecute.isSuccessful() || responseExecute.code() == 304) {
                return responseExecute;
            }
            ResponseBody responseBodyBody = responseExecute.body();
            if (responseBodyBody != null) {
                m3.j.a(responseBodyBody);
            }
            throw new g3.c("HTTP " + responseExecute.code() + ": " + responseExecute.message());
        }
        if (i11 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        cc.l.a(objR);
        responseExecute = (Response) objR;
        if (responseExecute.isSuccessful()) {
        }
        return responseExecute;
    }

    public final vd.l c() {
        return ((a3.a) this.f4726d.getValue()).getFileSystem();
    }

    public final Request e() {
        Request.Builder builderUrl = new Request.Builder().url(this.f4723a);
        h3.l lVar = this.f4724b;
        Request.Builder builderHeaders = builderUrl.headers(lVar.j);
        for (Map.Entry<Class<?>, Object> entry : lVar.f23795k.f23814a.entrySet()) {
            builderHeaders.tag(entry.getKey(), entry.getValue());
        }
        int i10 = lVar.f23798n;
        boolean zB = r.b(i10);
        boolean zB2 = r.b(lVar.f23799o);
        if (!zB2 && zB) {
            builderHeaders.cacheControl(CacheControl.FORCE_CACHE);
        } else if (!zB2 || zB) {
            if (!zB2 && !zB) {
                builderHeaders.cacheControl(f4722g);
            }
        } else if (r.c(i10)) {
            builderHeaders.cacheControl(CacheControl.FORCE_NETWORK);
        } else {
            builderHeaders.cacheControl(f4721f);
        }
        return builderHeaders.build();
    }

    public final g3.a f(a3.a.b bVar) throws Throwable {
        Throwable th2;
        g3.a aVar;
        try {
            c0 c0Var = new c0(c().k(bVar.n()));
            try {
                aVar = new g3.a(c0Var);
                try {
                    c0Var.close();
                    th2 = null;
                } catch (Throwable th3) {
                    th2 = th3;
                }
            } catch (Throwable th4) {
                try {
                    c0Var.close();
                } catch (Throwable th5) {
                    a1.h.b(th4, th5);
                }
                th2 = th4;
                aVar = null;
            }
            if (th2 == null) {
                return aVar;
            }
            throw th2;
        } catch (IOException unused) {
            return null;
        }
    }

    public final z2.l g(a3.a.b bVar) {
        z data = bVar.getData();
        vd.l lVarC = c();
        String str = this.f4724b.f23794i;
        if (str == null) {
            str = this.f4723a;
        }
        return new z2.l(data, lVarC, str, bVar);
    }

    public final a3.a.b h(a3.a.b bVar, Request request, Response response, g3.a aVar) {
        a3.g.a aVarA;
        h3.l lVar = this.f4724b;
        Throwable th2 = null;
        if (r.c(lVar.f23798n) && (!this.f4727e || (!request.cacheControl().noStore() && !response.cacheControl().noStore() && !kotlin.jvm.internal.l.a(response.headers().get("Vary"), "*")))) {
            if (bVar != null) {
                aVarA = bVar.H();
            } else {
                a3.a aVar2 = (a3.a) this.f4726d.getValue();
                if (aVar2 != null) {
                    String str = lVar.f23794i;
                    if (str == null) {
                        str = this.f4723a;
                    }
                    aVarA = aVar2.a(str);
                } else {
                    aVarA = null;
                }
            }
            try {
                if (aVarA != null) {
                    try {
                        if (response.code() != 304 || aVar == null) {
                            b0 b0Var = new b0(c().j(aVarA.b()));
                            try {
                                new g3.a(response).a(b0Var);
                                cc.r rVar = cc.r.f5602a;
                                try {
                                    b0Var.close();
                                    th = null;
                                } catch (Throwable th3) {
                                    th = th3;
                                }
                            } catch (Throwable th4) {
                                th = th4;
                                try {
                                    b0Var.close();
                                } catch (Throwable th5) {
                                    a1.h.b(th, th5);
                                }
                            }
                            if (th != null) {
                                throw th;
                            }
                            b0 b0Var2 = new b0(c().j(aVarA.f325a.b(1)));
                            try {
                                response.body().source().C(b0Var2);
                                try {
                                    b0Var2.close();
                                } catch (Throwable th6) {
                                    th2 = th6;
                                }
                            } catch (Throwable th7) {
                                th2 = th7;
                                try {
                                    b0Var2.close();
                                } catch (Throwable th8) {
                                    a1.h.b(th2, th8);
                                }
                            }
                            if (th2 != null) {
                                throw th2;
                            }
                        } else {
                            Response responseBuild = response.newBuilder().headers(g3.b.a.a(aVar.f23094f, response.headers())).build();
                            b0 b0Var3 = new b0(c().j(aVarA.b()));
                            try {
                                new g3.a(responseBuild).a(b0Var3);
                                cc.r rVar2 = cc.r.f5602a;
                                try {
                                    b0Var3.close();
                                } catch (Throwable th9) {
                                    th2 = th9;
                                }
                            } catch (Throwable th10) {
                                th2 = th10;
                                try {
                                    b0Var3.close();
                                } catch (Throwable th11) {
                                    a1.h.b(th2, th11);
                                }
                            }
                            if (th2 != null) {
                                throw th2;
                            }
                        }
                        a3.g.b bVarA = aVarA.a();
                        m3.j.a(response);
                        return bVarA;
                    } catch (Exception e10) {
                        Bitmap.Config[] configArr = m3.j.f28036a;
                        try {
                            aVarA.f325a.a(false);
                        } catch (Exception unused) {
                        }
                        throw e10;
                    }
                }
            } catch (Throwable th12) {
                m3.j.a(response);
                throw th12;
            }
        } else if (bVar != null) {
            m3.j.a(bVar);
        }
        return null;
    }
}
