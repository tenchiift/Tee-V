package lc;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes3.dex */
public class a extends kc.a {

    /* JADX INFO: renamed from: lc.a$a, reason: collision with other inner class name */
    public static final class C0271a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final Integer f27666a;

        static {
            Integer num;
            Integer num2 = null;
            try {
                Object obj = Class.forName("android.os.Build$VERSION").getField("SDK_INT").get(null);
                num = obj instanceof Integer ? (Integer) obj : null;
            } catch (Throwable unused) {
            }
            if (num != null && num.intValue() > 0) {
                num2 = num;
            }
            f27666a = num2;
        }
    }

    @Override // kc.a
    public final void a(Throwable th2, Throwable th3) throws IllegalAccessException, InvocationTargetException {
        Integer num = C0271a.f27666a;
        if (num == null || num.intValue() >= 19) {
            th2.addSuppressed(th3);
        } else {
            super.a(th2, th3);
        }
    }
}
