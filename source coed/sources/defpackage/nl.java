package defpackage;

import androidx.annotation.Keep;
import studio.scillarium.ottnavigator.b;

/* JADX INFO: loaded from: classes.dex */
public final class nl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final nl f29247a = new nl();

    static {
        System.loadLibrary("chelper");
    }

    public static String a(int i10) {
        return f29247a.s(i10);
    }

    @Keep
    private final native void a(String str, String str2);

    @Keep
    private final native String b(String str);

    @Keep
    private final native int c();

    @Keep
    private final native String d(String str);

    @Keep
    private final native String g(String str);

    @Keep
    private final native int i();

    @Keep
    private final native String j(String str);

    @Keep
    private final native boolean k();

    @Keep
    private final native String s(int i10);

    @Keep
    private final native byte[] y();

    @Keep
    private final native void z();

    public final byte[] e() {
        return y();
    }

    public final boolean f() {
        return k();
    }

    public final void h(b bVar) {
        String packageName = bVar.getPackageName();
        a(packageName, bVar.getPackageManager().getInstallerPackageName(packageName));
    }

    public final void l() {
        z();
    }

    public final int m() {
        return c();
    }

    public final int n() {
        return i() & 15790320;
    }

    public final String o(String str) {
        return j(str);
    }

    public final String p(String str) {
        return g(str);
    }

    public final String q(String str) {
        return b(str);
    }

    public final String r(String str) {
        return d(str);
    }
}
