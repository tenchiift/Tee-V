package ze;

import android.content.Context;
import android.net.Uri;
import androidx.appcompat.app.r;
import cc.n;
import dc.v;
import java.io.File;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile boolean f37619b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static k f37620c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static Context f37621d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static qf.b f37622e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static qf.c f37623f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final i f37618a = new i();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final AtomicBoolean f37624g = new AtomicBoolean();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final n f37625h = new n(b.f37628a);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final n f37626i = new n(a.f37627a);
    public static volatile Object j = v.f21756a;

    public static final class a extends kotlin.jvm.internal.m implements pc.a<ef.a> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f37627a = new a(0);

        @Override // pc.a
        public final Object invoke() {
            String str;
            Context context = i.f37621d;
            if (context == null) {
                context = null;
            }
            String strA = jf.a.a();
            if (strA.equals(context.getPackageName())) {
                str = "tracer";
            } else {
                str = "tracer-" + Uri.encode(strA.replace(':', '-'));
            }
            return new ef.a(nc.d.B(new File(context.getCacheDir(), str), "drops.json"));
        }
    }

    public static final class b extends kotlin.jvm.internal.m implements pc.a<ff.b> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f37628a = new b(0);

        @Override // pc.a
        public final Object invoke() {
            Context context = i.f37621d;
            if (context == null) {
                context = null;
            }
            i iVar = i.f37618a;
            Object obj = i.c().get(ze.b.f37592a);
            ze.a aVar = obj instanceof ze.a ? (ze.a) obj : null;
            if (aVar == null) {
                aVar = new ze.a(new ze.a.C0406a());
            }
            int i10 = aVar.f37590b;
            StringBuilder sbB = r.b("TracerSDK/1.1.2 App/", context.getPackageName(), " ");
            String property = System.getProperty("http.agent");
            if (property == null) {
                property = "Dalvik/Unknown (Linux; U; Android Unknown; Device Unknown Build/Unknown)";
            }
            sbB.append(property);
            return new ff.k(context, i10, sbB.toString());
        }
    }

    public static String a() {
        if (f37619b) {
            tf.c cVar = tf.c.f34435a;
            return null;
        }
        Object obj = c().get(ze.b.f37592a);
        if ((obj instanceof ze.a ? (ze.a) obj : null) == null) {
            new ze.a.C0406a().a();
        }
        Context context = f37621d;
        if (context == null) {
            context = null;
        }
        String strA = af.a.a(context, "tracer_app_token");
        if (strA == null) {
            throw new IllegalStateException("Could not find Tracer's appToken. Is Tracer plugin configured properly?");
        }
        if (strA.equals("0000000000000000000000000000000000000000000")) {
            return null;
        }
        return strA;
    }

    public static ef.a b() {
        return (ef.a) f37626i.getValue();
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [java.lang.Object, java.util.Map] */
    public static Map c() {
        if (f37624g.get()) {
            return j;
        }
        throw new IllegalStateException("Tracer is not initialized");
    }
}
