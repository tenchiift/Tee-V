package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v.g<ClassLoader, v.g<String, Class<?>>> f2848a = new v.g();

    public static Class<?> b(ClassLoader classLoader, String str) throws ClassNotFoundException {
        v.g<ClassLoader, v.g<String, Class<?>>> gVar = f2848a;
        v.g gVar2 = (v.g) gVar.get(classLoader);
        if (gVar2 == null) {
            gVar2 = new v.g();
            gVar.put(classLoader, gVar2);
        }
        Class<?> cls = (Class) gVar2.get(str);
        if (cls != null) {
            return cls;
        }
        Class<?> cls2 = Class.forName(str, false, classLoader);
        gVar2.put(str, cls2);
        return cls2;
    }

    public static Class<? extends c> c(ClassLoader classLoader, String str) {
        try {
            return b(classLoader, str);
        } catch (ClassCastException e10) {
            throw new c.e(a0.a.b("Unable to instantiate fragment ", str, ": make sure class is a valid subclass of Fragment"), e10);
        } catch (ClassNotFoundException e11) {
            throw new c.e(a0.a.b("Unable to instantiate fragment ", str, ": make sure class name exists"), e11);
        }
    }

    public c a(String str) {
        throw null;
    }
}
