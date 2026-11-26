package mc;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends lc.a {

    /* JADX INFO: renamed from: mc.a$a, reason: collision with other inner class name */
    public static final class C0281a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final Integer f28274a;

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
            f28274a = num2;
        }
    }
}
