package kc;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: kc.a$a, reason: collision with other inner class name */
    public static final class C0261a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final Method f26442a;

        static {
            Method method;
            Method[] methods = Throwable.class.getMethods();
            int length = methods.length;
            int i10 = 0;
            while (true) {
                method = null;
                if (i10 >= length) {
                    break;
                }
                Method method2 = methods[i10];
                if (l.a(method2.getName(), "addSuppressed")) {
                    Class<?>[] parameterTypes = method2.getParameterTypes();
                    if (l.a(parameterTypes.length == 1 ? parameterTypes[0] : null, Throwable.class)) {
                        method = method2;
                        break;
                    }
                }
                i10++;
            }
            f26442a = method;
            int length2 = methods.length;
            for (int i11 = 0; i11 < length2 && !l.a(methods[i11].getName(), "getSuppressed"); i11++) {
            }
        }
    }

    public void a(Throwable th2, Throwable th3) throws IllegalAccessException, InvocationTargetException {
        Method method = C0261a.f26442a;
        if (method != null) {
            method.invoke(th2, th3);
        }
    }
}
