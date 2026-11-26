package com.huawei.openalliance.ad.ppskit.net.http;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.on;
import com.huawei.openalliance.ad.ppskit.ou;
import com.huawei.openalliance.ad.ppskit.ow;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.net.UnknownHostException;

/* JADX INFO: loaded from: classes3.dex */
public class d {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f17104k = "HttpCall";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final e f17105a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final int f17106b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final int f17107c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final g f17108d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final ow f17109e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final ow f17110f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final boolean f17111g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final Context f17112h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    final boolean f17113i;
    final boolean j;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        Context f17116a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        e f17117b;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        g f17120e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        ow f17121f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        ow f17122g;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        boolean f17124i;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        boolean f17125k;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f17118c = 10000;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f17119d = 10000;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        int f17123h = 1;
        boolean j = true;

        public a(Context context) {
            this.f17116a = context.getApplicationContext();
        }

        public a a(int i10) {
            this.f17118c = i10;
            return this;
        }

        public a a(g gVar) {
            this.f17120e = gVar;
            return this;
        }

        public a a(ow owVar) {
            this.f17121f = owVar;
            return this;
        }

        public a a(String str) {
            if (str == null) {
                throw new NullPointerException("baseUrl is null");
            }
            this.f17117b = new e.a().a(str).a();
            return this;
        }

        public a a(boolean z10) {
            this.f17124i = z10;
            return this;
        }

        public e a() {
            return this.f17117b;
        }

        public int b() {
            return this.f17118c;
        }

        public a b(int i10) {
            this.f17119d = i10;
            return this;
        }

        public a b(ow owVar) {
            this.f17122g = owVar;
            return this;
        }

        public a b(boolean z10) {
            this.j = z10;
            return this;
        }

        public int c() {
            return this.f17119d;
        }

        public a c(int i10) {
            this.f17123h = i10;
            return this;
        }

        public a c(boolean z10) {
            this.f17125k = z10;
            return this;
        }

        public ow d() {
            return this.f17121f;
        }

        public ow e() {
            return this.f17122g;
        }

        public g f() {
            return this.f17120e;
        }

        public int g() {
            return this.f17123h;
        }

        public d h() {
            return new d(this);
        }
    }

    public d(a aVar) {
        this.f17105a = aVar.f17117b;
        this.f17106b = aVar.f17118c;
        this.f17107c = aVar.f17119d;
        g gVar = aVar.f17120e;
        this.f17108d = gVar == null ? HttpCallerFactory.a(aVar.f17116a, aVar.f17123h) : gVar;
        this.f17109e = aVar.f17121f;
        this.f17110f = aVar.f17122g;
        this.f17111g = aVar.f17124i;
        this.f17112h = aVar.f17116a;
        this.f17113i = aVar.j;
        this.j = aVar.f17125k;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public <T> ou b(Class<T> cls) {
        return (ou) cls.getAnnotation(ou.class);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public <T> c c(Class<T> cls) {
        return a((on) cls.getAnnotation(on.class));
    }

    public c a(on onVar) {
        c cVar = new c();
        if (onVar != null) {
            for (String str : onVar.a()) {
                String[] strArrSplit = str.split(":");
                if (strArrSplit.length >= 2) {
                    cVar.a(strArrSplit[0].trim(), strArrSplit[1].trim());
                }
            }
        }
        return cVar;
    }

    public <T> T a(final Class<T> cls) {
        if (cls == null) {
            throw new NullPointerException("service class cannot be null");
        }
        if (cls.isInterface()) {
            return (T) Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, new InvocationHandler() { // from class: com.huawei.openalliance.ad.ppskit.net.http.d.1
                @Override // java.lang.reflect.InvocationHandler
                public Object invoke(Object obj, Method method, Object[] objArr) {
                    if (method.getDeclaringClass() == Object.class) {
                        return method.invoke(this, objArr);
                    }
                    boolean zO = dh.o(d.this.f17112h);
                    lw.b(d.f17104k, "oobe: " + zO);
                    if (zO) {
                        lw.c(d.f17104k, "cannot connect network in oobe");
                        throw new IllegalStateException("cannot connect network in oobe");
                    }
                    com.huawei.openalliance.ad.ppskit.net.http.a aVarA = new com.huawei.openalliance.ad.ppskit.net.http.a.C0159a(d.this, method, objArr, d.this.c(cls), d.this.b(cls)).a();
                    e eVar = aVarA.f17066d;
                    if (eVar == null || TextUtils.isEmpty(eVar.f17126a) || TextUtils.isEmpty(aVarA.f17066d.f17127b)) {
                        throw new IllegalArgumentException("server urls not ready");
                    }
                    Response response = new Response();
                    try {
                        d dVar = d.this;
                        response = dVar.f17108d.b(dVar, aVarA);
                    } catch (IllegalStateException e10) {
                        e = e10;
                        response.a(e);
                    } catch (UnknownHostException e11) {
                        response.b(e11.getClass().getSimpleName());
                    } catch (Exception e12) {
                        e = e12;
                        response.a(e);
                    }
                    lw.b(d.f17104k, "response http code: %d", Integer.valueOf(response.a()));
                    if (lw.a()) {
                        lw.a(d.f17104k, "response exception: %s", response.d());
                    }
                    return response;
                }
            });
        }
        throw new IllegalArgumentException("Service must be interface.");
    }
}
