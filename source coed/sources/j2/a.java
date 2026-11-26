package j2;

import android.os.Build;
import java.util.Arrays;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements j2.i {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final HashSet f25490c = new HashSet();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f25491a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f25492b;

    /* JADX INFO: renamed from: j2.a$a, reason: collision with other inner class name */
    public static class C0254a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final HashSet f25493a = new HashSet(Arrays.asList(s.b.f25512a.a()));
    }

    public static class b extends a {
        @Override // j2.a
        public final boolean b() {
            return Build.VERSION.SDK_INT >= 23;
        }
    }

    public static class c extends a {
        @Override // j2.a
        public final boolean b() {
            return Build.VERSION.SDK_INT >= 24;
        }
    }

    public static class d extends a {
        @Override // j2.a
        public final boolean b() {
            return false;
        }
    }

    public static class e extends a {
        @Override // j2.a
        public final boolean b() {
            return Build.VERSION.SDK_INT >= 26;
        }
    }

    public static class f extends a {
        @Override // j2.a
        public final boolean b() {
            return Build.VERSION.SDK_INT >= 27;
        }
    }

    public static class g extends a {
        @Override // j2.a
        public final boolean b() {
            return Build.VERSION.SDK_INT >= 28;
        }
    }

    public static class h extends a {
        @Override // j2.a
        public final boolean b() {
            return Build.VERSION.SDK_INT >= 29;
        }
    }

    public static class i extends a {
        @Override // j2.a
        public final boolean b() {
            return Build.VERSION.SDK_INT >= 33;
        }
    }

    public a(String str, String str2) {
        this.f25491a = str;
        this.f25492b = str2;
        f25490c.add(this);
    }

    @Override // j2.i
    public final String a() {
        return this.f25491a;
    }

    public abstract boolean b();

    public boolean c() {
        HashSet hashSet = C0254a.f25493a;
        String str = this.f25492b;
        if (hashSet.contains(str)) {
            return true;
        }
        String str2 = Build.TYPE;
        return ("eng".equals(str2) || "userdebug".equals(str2)) && hashSet.contains(str.concat(":dev"));
    }

    @Override // j2.i
    public final boolean isSupported() {
        return b() || c();
    }
}
