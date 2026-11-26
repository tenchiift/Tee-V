package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
public class u0 implements s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static u0 f2999a;

    @Override // androidx.lifecycle.s0
    public p0 a(Class cls, m1.b bVar) {
        return b(cls);
    }

    @Override // androidx.lifecycle.s0
    public <T extends p0> T b(Class<T> cls) {
        try {
            return cls.getDeclaredConstructor(null).newInstance(null);
        } catch (IllegalAccessException e10) {
            throw new RuntimeException("Cannot create an instance of " + cls, e10);
        } catch (InstantiationException e11) {
            throw new RuntimeException("Cannot create an instance of " + cls, e11);
        } catch (NoSuchMethodException e12) {
            throw new RuntimeException("Cannot create an instance of " + cls, e12);
        }
    }
}
