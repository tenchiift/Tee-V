package qf;

import android.content.Context;
import android.net.Uri;
import cc.r;
import dc.s;
import dc.u;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import nc.d;
import xc.l;
import xc.o;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f31793a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f31794b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile b f31795c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f31796d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f31797e;

    public static final class a {
        public static boolean a(String str, String str2, List list) {
            if (str2 == null) {
                String strR0 = o.r0(31, str);
                int length = strR0.length();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    String str3 = (String) it.next();
                    if (l.w(str3, strR0, false) && str3.length() > length && str3.charAt(length) == '=') {
                        it.remove();
                        return true;
                    }
                }
                return false;
            }
            String strR1 = o.r0(31, str);
            int length2 = strR1.length();
            String strR2 = o.r0(31, str2);
            Iterator it2 = list.iterator();
            while (it2.hasNext()) {
                String str4 = (String) it2.next();
                if (l.w(str4, strR1, false) && str4.length() > length2 && str4.charAt(length2) == '=') {
                    it2.remove();
                    if (!l.q(str4, strR2, false) || str4.length() != strR2.length() + length2 + 1) {
                        break;
                        break;
                    }
                    list.add(str4);
                    return false;
                }
            }
            list.add(strR1 + '=' + strR2);
            while (list.size() > 30) {
                list.remove(0);
            }
            return true;
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f31798a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f31799b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f31800c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ b[] f31801d;

        static {
            b bVar = new b("NONE", 0);
            f31798a = bVar;
            b bVar2 = new b("LOADED", 1);
            f31799b = bVar2;
            b bVar3 = new b("CLEAN", 2);
            f31800c = bVar3;
            f31801d = new b[]{bVar, bVar2, bVar3};
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f31801d.clone();
        }
    }

    /* JADX INFO: renamed from: qf.c$c, reason: collision with other inner class name */
    public /* synthetic */ class C0320c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f31802a;

        static {
            int[] iArr = new int[b.values().length];
            try {
                iArr[1] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[2] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[0] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            f31802a = iArr;
        }
    }

    public c(Context context) {
        Context applicationContext = context.getApplicationContext();
        if (applicationContext == null) {
            throw new IllegalArgumentException("Required value was null.");
        }
        this.f31793a = applicationContext;
        this.f31794b = new Object();
        this.f31795c = b.f31798a;
        this.f31797e = new ArrayList();
    }

    public final void a(b bVar) throws IOException {
        String str;
        Object objZ;
        if (this.f31795c.compareTo(bVar) >= 0) {
            return;
        }
        synchronized (this.f31794b) {
            try {
                b bVar2 = this.f31795c;
                if (bVar2.compareTo(bVar) >= 0) {
                    return;
                }
                Context context = this.f31793a;
                String strA = jf.a.a();
                if (strA.equals(context.getPackageName())) {
                    str = "tracer";
                } else {
                    str = "tracer-" + Uri.encode(strA.replace(':', '-'));
                }
                File fileB = d.B(new File(context.getCacheDir(), str), "tags");
                int iOrdinal = bVar2.ordinal();
                if (iOrdinal == 0) {
                    int iOrdinal2 = bVar.ordinal();
                    if (iOrdinal2 == 1) {
                        if (fileB.exists()) {
                            try {
                                objZ = d.z(fileB);
                            } catch (IOException unused) {
                                fileB.toString();
                                objZ = u.f21755a;
                            }
                        } else {
                            objZ = u.f21755a;
                        }
                        this.f31796d = objZ;
                    } else {
                        if (iOrdinal2 != 2) {
                            throw new AssertionError("Unreachable code");
                        }
                        if (fileB.exists()) {
                            try {
                                gf.a.a(fileB);
                            } catch (IOException unused2) {
                                fileB.toString();
                            }
                        }
                    }
                } else {
                    if (iOrdinal != 1) {
                        throw new AssertionError("Unreachable code");
                    }
                    if (C0320c.f31802a[bVar.ordinal()] != 2) {
                        throw new AssertionError("Unreachable code");
                    }
                    if (fileB.exists()) {
                        try {
                            gf.a.a(fileB);
                        } catch (IOException unused3) {
                            fileB.toString();
                        }
                    }
                    this.f31796d = null;
                }
                r rVar = r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.List<java.lang.String>] */
    public final List<String> b() throws IOException {
        a(b.f31799b);
        ?? r10 = this.f31796d;
        if (r10 != 0) {
            return r10;
        }
        throw new IllegalStateException("Cannot get prev tags after clear");
    }

    public final List<String> c() {
        List<String> listX0;
        synchronized (this.f31797e) {
            listX0 = s.x0(this.f31797e);
        }
        return listX0;
    }
}
