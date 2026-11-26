package com.huawei.openalliance.ad.ppskit.net.http;

import android.content.Context;
import android.text.TextUtils;
import androidx.appcompat.widget.q;
import com.huawei.hms.framework.common.ContainerUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.oa;
import com.huawei.openalliance.ad.ppskit.oi;
import com.huawei.openalliance.ad.ppskit.oj;
import com.huawei.openalliance.ad.ppskit.ok;
import com.huawei.openalliance.ad.ppskit.ol;
import com.huawei.openalliance.ad.ppskit.om;
import com.huawei.openalliance.ad.ppskit.on;
import com.huawei.openalliance.ad.ppskit.oo;
import com.huawei.openalliance.ad.ppskit.op;
import com.huawei.openalliance.ad.ppskit.oq;
import com.huawei.openalliance.ad.ppskit.or;
import com.huawei.openalliance.ad.ppskit.os;
import com.huawei.openalliance.ad.ppskit.ot;
import com.huawei.openalliance.ad.ppskit.ou;
import com.huawei.openalliance.ad.ppskit.ov;
import com.huawei.openalliance.ad.ppskit.pa;
import com.huawei.openalliance.ad.ppskit.pf;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.t;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.ppskit.utils.ag;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.cp;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import java.io.ByteArrayOutputStream;
import java.io.UnsupportedEncodingException;
import java.lang.annotation.Annotation;
import java.lang.reflect.Method;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.GZIPOutputStream;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final String f17062a = "[a-zA-Z][a-zA-Z0-9_-]*";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final Pattern f17063b = Pattern.compile("\\{([a-zA-Z][a-zA-Z0-9_-]*)\\}");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f17064n = "AccessMethod";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final Class<?> f17065c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final e f17066d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final String f17067e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final String f17068f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final c f17069g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final String f17070h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    final int f17071i;
    final List<String> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    final byte[] f17072k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    final boolean f17073l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    final pf f17074m;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.net.http.a$a, reason: collision with other inner class name */
    public static class C0159a {

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        private static final String f17075v = "AccessMethod.Builder";

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final d f17076a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final Method f17077b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final Object[] f17078c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final String f17079d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final c f17080e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        Class<?> f17081f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        e f17082g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        String f17083h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        String f17084i;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        byte[] f17086l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        String f17087m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        String f17088n;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        Map<String, String> f17094t;
        pf u;
        final List<String> j = new ArrayList(4);

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        final Set<String> f17085k = new LinkedHashSet();

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        int f17089o = 0;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        int f17090p = 0;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        int f17091q = 0;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        boolean f17092r = false;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        boolean f17093s = false;

        public C0159a(d dVar, Method method, Object[] objArr, c cVar, ou ouVar) {
            this.f17076a = dVar;
            this.f17077b = method;
            this.f17079d = method.getName();
            this.f17078c = objArr == null ? new Object[0] : objArr;
            this.f17080e = cVar;
            a(method);
            this.f17082g = ouVar != null ? new e.a(ouVar.b()).a(b(ouVar.a())).a() : dVar.f17105a;
        }

        private RuntimeException a(String str, Object... objArr) {
            StringBuilder sb2 = new StringBuilder();
            if (objArr != null && objArr.length != 0) {
                str = String.format(Locale.ENGLISH, str, objArr);
            }
            sb2.append(str);
            sb2.append(" (method: ");
            sb2.append(this.f17079d);
            sb2.append(")");
            String string = sb2.toString();
            lw.c(f17075v, string);
            return new IllegalArgumentException(string);
        }

        private String a(Context context) {
            String strA = t.a(context).a();
            cp.a(context).k(strA);
            return strA;
        }

        private Set<String> a(String str) {
            Matcher matcher = a.f17063b.matcher(str);
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            while (matcher.find()) {
                linkedHashSet.add(matcher.group(1));
            }
            return linkedHashSet;
        }

        private void a(ol olVar, Object obj, int i10) {
            if (obj == null) {
                throw a("Argument %d with @Header annotation must not be null!", Integer.valueOf(i10));
            }
            if (!(obj instanceof String)) {
                throw a("Argument %d with @Header annotation can only be String type!", Integer.valueOf(i10));
            }
            this.f17080e.a(olVar.a(), (String) obj);
        }

        private void a(op opVar, Object obj, int i10) {
            this.f17089o++;
            String strA = opVar.a();
            if (!this.f17085k.contains(strA)) {
                throw a("Path name {" + strA + "} (arg " + i10 + ") not existed in path url!", new Object[0]);
            }
            if (this.f17089o > this.f17085k.size()) {
                throw a("@Path argument number is more than the path param elements in url", new Object[0]);
            }
            if (obj == null) {
                throw a(a0.a.b("Path {", strA, "} argument value cannot be null!"), new Object[0]);
            }
            try {
                String strA2 = pa.a.a(obj.getClass()).a(obj, this.f17076a.f17109e);
                this.f17084i = this.f17084i.replace("{" + strA + "}", strA2);
            } catch (Exception unused) {
                throw a("process path annotation error", new Object[0]);
            }
        }

        private void a(oq oqVar, Object obj, int i10) {
            String strA;
            if (obj == null) {
                strA = "null";
            } else {
                try {
                    strA = pa.a.a(obj.getClass()).a(obj, this.f17076a.f17109e);
                } catch (Exception unused) {
                    throw a("process query annotation error", new Object[0]);
                }
            }
            String strA2 = oqVar.a();
            if (TextUtils.isEmpty(strA2)) {
                throw a(q.d(i10, "Query name of ", " arg cannot not be empty!"), new Object[0]);
            }
            this.j.add(strA2 + ContainerUtils.KEY_VALUE_DELIMITER + strA);
        }

        private void a(ou ouVar) {
            this.f17082g = new e.a(ouVar.b()).a(b(ouVar.a())).a();
        }

        private void a(ov ovVar) {
            this.f17091q = ovVar.a();
        }

        private void a(Object obj) {
            byte[] bArr;
            int i10 = this.f17090p + 1;
            this.f17090p = i10;
            if (i10 > 1) {
                throw a("There are more than one @Body arguments in method!", new Object[0]);
            }
            if (obj == null) {
                bArr = null;
            } else {
                if (!(obj instanceof byte[])) {
                    pa paVarA = pa.a.a(obj.getClass());
                    this.f17087m = paVarA.a();
                    try {
                        try {
                            byte[] bytes = paVarA.a(obj, this.f17076a.f17109e).getBytes("UTF-8");
                            this.f17086l = bytes;
                            if (this.f17093s) {
                                this.f17086l = a(bytes);
                            }
                            this.f17092r = this.f17093s;
                            return;
                        } catch (UnsupportedEncodingException unused) {
                            throw a("UEE in get bytes from content", new Object[0]);
                        }
                    } catch (Exception unused2) {
                        throw a("process body annotation error", new Object[0]);
                    }
                }
                bArr = (byte[]) obj;
            }
            this.f17086l = bArr;
        }

        private void a(Object obj, int i10) {
            if (obj == null) {
                throw a("Argument %d with @Gzip annotation must not be null!", Integer.valueOf(i10));
            }
            if (obj.getClass() != Boolean.TYPE && !(obj instanceof Boolean)) {
                throw a("Argument %d with @Gzip annotation must be boolean or Boolean", Integer.valueOf(i10));
            }
            this.f17093s = ((Boolean) obj).booleanValue();
        }

        private void a(Object obj, boolean z10, int i10) {
            if (obj == null) {
                throw a("Argument %d with @Url annotation must not be null!", Integer.valueOf(i10));
            }
            if (!(obj instanceof String)) {
                throw a("Argument %d with @Url annotation can only be String type!", Integer.valueOf(i10));
            }
            if (!TextUtils.isEmpty(this.f17084i)) {
                throw a("Relative path in GET/POST annotation must be empty with @Url annotation as parameter!", new Object[0]);
            }
            this.f17082g = new e.a(z10).a(b((String) obj)).a();
        }

        private void a(String str, String str2) {
            this.f17083h = str;
            this.f17084i = str2;
            if (TextUtils.isEmpty(str2)) {
                return;
            }
            int iIndexOf = str2.indexOf(63);
            if (iIndexOf != -1 && iIndexOf < str2.length() - 1) {
                String strSubstring = str2.substring(iIndexOf + 1);
                if (a.f17063b.matcher(strSubstring).find()) {
                    throw a("URL query \"%s\" must not have replace block. use @Query instead.", strSubstring);
                }
            }
            this.f17085k.addAll(a(str2));
        }

        private void a(Annotation annotation) {
            if (annotation instanceof oj) {
                a("GET", ((oj) annotation).a());
                return;
            }
            if (annotation instanceof oo) {
                a("POST", ((oo) annotation).a());
                return;
            }
            if (annotation instanceof on) {
                e();
            } else if (annotation instanceof ou) {
                a((ou) annotation);
            } else if (annotation instanceof ov) {
                a((ov) annotation);
            }
        }

        private void a(Annotation annotation, int i10) {
            if (annotation instanceof op) {
                a((op) annotation, this.f17078c[i10], i10);
                return;
            }
            if (annotation instanceof oq) {
                a((oq) annotation, this.f17078c[i10], i10);
                return;
            }
            if (annotation instanceof oi) {
                a(this.f17078c[i10]);
                return;
            }
            if (annotation instanceof ol) {
                a((ol) annotation, this.f17078c[i10], i10);
                return;
            }
            if (annotation instanceof om) {
                f(this.f17078c[i10], i10);
                return;
            }
            if (annotation instanceof os) {
                e(this.f17078c[i10], i10);
                return;
            }
            if (annotation instanceof ou) {
                a(this.f17078c[i10], ((ou) annotation).b(), i10);
                return;
            }
            if (annotation instanceof or) {
                d(this.f17078c[i10], i10);
            } else if (annotation instanceof com.huawei.openalliance.ad.ppskit.g) {
                c(this.f17078c[i10], i10);
            } else if (annotation instanceof ok) {
                a(this.f17078c[i10], i10);
            }
        }

        private void a(Method method) {
            Annotation[][] parameterAnnotations = method.getParameterAnnotations();
            int length = parameterAnnotations.length;
            if (length != this.f17078c.length) {
                throw a("Parameter annotation number doesn't equal to parameter number", new Object[0]);
            }
            boolean z10 = false;
            for (int i10 = 0; i10 < length; i10++) {
                Annotation[] annotationArr = parameterAnnotations[i10];
                if (annotationArr == null || annotationArr.length == 0) {
                    throw a(q.d(i10, "Argument ", " doesn't have annotations!"), new Object[0]);
                }
                for (Annotation annotation : annotationArr) {
                    if (annotation instanceof ot) {
                        b(this.f17078c[i10], i10);
                        z10 = true;
                        break;
                    }
                }
                if (z10) {
                    return;
                }
            }
        }

        private static byte[] a(byte[] bArr) {
            GZIPOutputStream gZIPOutputStream;
            lw.b(f17075v, "gzip content");
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
                try {
                    gZIPOutputStream.write(bArr);
                    gZIPOutputStream.finish();
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    dd.a(gZIPOutputStream);
                    dd.a(byteArrayOutputStream);
                    return byteArray;
                } catch (Throwable th2) {
                    th = th2;
                    try {
                        lw.c(f17075v, "gzip fail ".concat(th.getClass().getSimpleName()));
                        return null;
                    } finally {
                        dd.a(gZIPOutputStream);
                        dd.a(byteArrayOutputStream);
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                gZIPOutputStream = null;
            }
        }

        private String b(String str) {
            String strA;
            if (TextUtils.isEmpty(str)) {
                return str;
            }
            lw.a(f17075v, "originalUrl: %s", dp.a(str));
            if (str.startsWith("http")) {
                return str;
            }
            Context context = this.f17076a.f17112h;
            Map<String, String> map = this.f17094t;
            String str2 = map == null ? null : map.get(aw.f14293gg);
            lw.a(f17075v, "callPkg:%s", str2);
            boolean z10 = !TextUtils.isEmpty(str2) && ay.c(context, str2);
            if (z10) {
                strA = af.a(context).aC(str2);
                lw.a(f17075v, "test countryCode:%s", strA);
            } else {
                strA = a(context);
            }
            lw.b(f17075v, "countryCode:" + strA);
            if (TextUtils.isEmpty(strA)) {
                return "";
            }
            String strA2 = ConfigSpHandler.a(context).a(str, a.b(context, strA));
            if (lw.a()) {
                lw.a(f17075v, "app: %s service name: %s original url: %s server url from grs: %s", ServerConfig.a(), ServerConfig.c(), dp.a(str), dp.a(strA2));
            }
            if (!z10 && TextUtils.isEmpty(strA2)) {
                strA2 = oa.a(context, str);
            }
            lw.a(f17075v, "serverUrl=%s", dp.a(strA2));
            return strA2;
        }

        private void b() {
            if (this.f17077b.getReturnType() != Response.class) {
                throw a("Return type must be com.huawei.openplatform.baselibrary.net.http.Response!", new Object[0]);
            }
            Type genericReturnType = this.f17077b.getGenericReturnType();
            if (!(genericReturnType instanceof ParameterizedType)) {
                throw a("Return type must be parameterized, eg. Response<Foo>.", new Object[0]);
            }
            this.f17081f = cs.a(cs.a(0, (ParameterizedType) genericReturnType));
        }

        private void b(Object obj, int i10) {
            Map<String, String> map;
            if (obj == null) {
                map = null;
            } else {
                if (!(obj instanceof Map)) {
                    throw a("Argument %d with @GrsConfig annotation can only be Map type!", Integer.valueOf(i10));
                }
                map = (Map) obj;
            }
            this.f17094t = map;
        }

        private void c() {
            Annotation[][] parameterAnnotations = this.f17077b.getParameterAnnotations();
            int length = parameterAnnotations.length;
            if (length != this.f17078c.length) {
                throw a("Parameter annotation number doesn't equal to parameter number", new Object[0]);
            }
            for (int i10 = 0; i10 < length; i10++) {
                Annotation[] annotationArr = parameterAnnotations[i10];
                if (annotationArr == null || annotationArr.length == 0) {
                    throw a(q.d(i10, "Argument ", " doesn't have annotations!"), new Object[0]);
                }
                for (Annotation annotation : annotationArr) {
                    a(annotation, i10);
                }
            }
        }

        private void c(Object obj, int i10) {
            if (obj == null) {
                throw a("Argument %d with @UserAgentSource annotation must not be null!", Integer.valueOf(i10));
            }
            if (obj.getClass() != Integer.TYPE && !(obj instanceof Integer)) {
                throw a("Argument %d with @UserAgentSource annotation must be int or Integer", Integer.valueOf(i10));
            }
            this.f17091q = ((Integer) obj).intValue();
        }

        private void d() {
            for (Annotation annotation : this.f17077b.getAnnotations()) {
                a(annotation);
            }
        }

        private void d(Object obj, int i10) {
            if (obj == null) {
                throw a("Argument %d with @ResponseConverter annotation must not be null!", Integer.valueOf(i10));
            }
            if (!(obj instanceof pf)) {
                throw a("Argument %d with @Url annotation can only be IResponseConversionInterceptor type!", Integer.valueOf(i10));
            }
            this.u = (pf) obj;
        }

        private void e() {
            this.f17080e.a(this.f17076a.a((on) this.f17077b.getAnnotation(on.class)));
        }

        private void e(Object obj, int i10) {
            if (obj == null) {
                throw a("Argument %d with @ResponseEntity annotation must not be null!", Integer.valueOf(i10));
            }
            if (!(obj instanceof Class)) {
                throw a("Argument %d with @HeaderMap annotation can only be Class type!", Integer.valueOf(i10));
            }
            this.f17081f = (Class) obj;
        }

        private void f(Object obj, int i10) {
            if (obj == null) {
                throw a("Argument %d with @HeaderMap annotation must not be null!", Integer.valueOf(i10));
            }
            if (!(obj instanceof Map)) {
                throw a("Argument %d with @HeaderMap annotation can only be Map type!", Integer.valueOf(i10));
            }
            for (Object obj2 : ((Map) obj).entrySet()) {
                if (!(obj2 instanceof Map.Entry)) {
                    return;
                }
                Map.Entry entry = (Map.Entry) obj2;
                Object key = entry.getKey();
                if (!(key instanceof String)) {
                    throw a("The key in HeaderMap must be String type [Argument %d]!", Integer.valueOf(i10));
                }
                Object value = entry.getValue();
                if (!(value instanceof String)) {
                    throw a("The value in HeaderMap must be String type [Argument %d]!", Integer.valueOf(i10));
                }
                String str = (String) key;
                if (de.d(str, aw.jk)) {
                    String str2 = (String) value;
                    if (!de.a(str2)) {
                        this.f17088n = str2;
                        lw.a(f17075v, "set contentTypeCustom %s", str2);
                    }
                } else {
                    this.f17080e.a(str, (String) value);
                }
            }
        }

        public a a() {
            b();
            d();
            if (TextUtils.isEmpty(this.f17083h)) {
                throw a("Http method annotation is needed! (eg. GET, POST etc.", new Object[0]);
            }
            if (this.f17084i == null) {
                throw a("Url is not specified in @GET or @POST etc.", new Object[0]);
            }
            c();
            if (this.f17082g != null) {
                return new a(this);
            }
            throw a("No url found in the request!", new Object[0]);
        }
    }

    private a(C0159a c0159a) {
        this.f17065c = c0159a.f17081f;
        this.f17066d = c0159a.f17082g;
        this.f17067e = c0159a.f17084i;
        this.f17068f = c0159a.f17083h;
        this.j = c0159a.j;
        this.f17072k = c0159a.f17086l;
        this.f17069g = c0159a.f17080e;
        this.f17074m = c0159a.u;
        this.f17070h = !de.a(c0159a.f17088n) ? c0159a.f17088n : c0159a.f17087m;
        this.f17071i = c0159a.f17091q;
        this.f17073l = c0159a.f17092r;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b(Context context, String str) {
        if (ag.a(context).b()) {
            if (s.a(context).c()) {
                return "CN";
            }
            if (str.equalsIgnoreCase("CN")) {
                lw.b(f17064n, "country code not match device region, reset to UNKNOWN.");
                return "UNKNOWN";
            }
        }
        return str;
    }

    public boolean a() {
        return this.f17066d.a();
    }

    public String b() {
        return this.f17066d.b();
    }

    public String c() {
        StringBuilder sb2 = new StringBuilder(this.f17066d.c());
        if (!TextUtils.isEmpty(this.f17067e)) {
            if (!this.f17067e.startsWith("/")) {
                sb2.append('/');
            }
            sb2.append(this.f17067e);
        }
        return sb2.toString();
    }
}
