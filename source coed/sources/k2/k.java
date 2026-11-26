package k2;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static a f26173a;

    public static class a extends k {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f26174b;

        public a(int i10) {
            this.f26174b = i10;
        }

        @Override // k2.k
        public final void a(Throwable... thArr) {
            if (this.f26174b > 3 || thArr.length < 1) {
                return;
            }
            Throwable th2 = thArr[0];
        }

        @Override // k2.k
        public final void b(String str, String str2, Throwable... thArr) {
            if (this.f26174b <= 6) {
                if (thArr.length >= 1) {
                    Log.e(str, str2, thArr[0]);
                } else {
                    Log.e(str, str2);
                }
            }
        }

        @Override // k2.k
        public final void d(String str, String str2, Throwable... thArr) {
            if (this.f26174b <= 4) {
                if (thArr.length >= 1) {
                    Log.i(str, str2, thArr[0]);
                } else {
                    Log.i(str, str2);
                }
            }
        }

        @Override // k2.k
        public final void f(String str, String str2, Throwable... thArr) {
            if (this.f26174b <= 5) {
                if (thArr.length >= 1) {
                    Log.w(str, str2, thArr[0]);
                } else {
                    Log.w(str, str2);
                }
            }
        }
    }

    public static synchronized k c() {
        try {
            if (f26173a == null) {
                f26173a = new a(3);
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return f26173a;
    }

    public static String e(String str) {
        int length = str.length();
        StringBuilder sb2 = new StringBuilder(23);
        sb2.append("WM-");
        if (length >= 20) {
            sb2.append(str.substring(0, 20));
        } else {
            sb2.append(str);
        }
        return sb2.toString();
    }

    public abstract void a(Throwable... thArr);

    public abstract void b(String str, String str2, Throwable... thArr);

    public abstract void d(String str, String str2, Throwable... thArr);

    public abstract void f(String str, String str2, Throwable... thArr);
}
