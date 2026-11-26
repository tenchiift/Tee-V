package androidx.lifecycle;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f3000a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final HashMap f3001b = new HashMap();

    public static g a(Constructor constructor, q qVar) {
        try {
            return (g) constructor.newInstance(qVar);
        } catch (IllegalAccessException e10) {
            throw new RuntimeException(e10);
        } catch (InstantiationException e11) {
            throw new RuntimeException(e11);
        } catch (InvocationTargetException e12) {
            throw new RuntimeException(e12);
        }
    }

    /* JADX WARN: Code duplicated, block: B:61:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:66:0x0107  */
    /* JADX WARN: Code duplicated, block: B:69:0x010b  */
    /* JADX WARN: Code duplicated, block: B:72:0x0112 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:73:0x0114  */
    /* JADX WARN: Code duplicated, block: B:77:0x0127  */
    /* JADX WARN: Code duplicated, block: B:87:0x012c A[EDGE_INSN: B:87:0x012c->B:78:0x012c BREAK  A[LOOP:0: B:60:0x00f9->B:75:0x0122], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:0x0125 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:90:0x0122 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    public static int b(Class cls) {
        Constructor declaredConstructor;
        boolean zBooleanValue;
        Class<?>[] interfaces;
        int length;
        int i10;
        Class<?> cls2;
        boolean z10;
        HashMap map = f3000a;
        Integer num = (Integer) map.get(cls);
        if (num != null) {
            return num.intValue();
        }
        int i11 = 1;
        if (cls.getCanonicalName() != null) {
            ArrayList arrayList = null;
            try {
                Package r10 = cls.getPackage();
                String canonicalName = cls.getCanonicalName();
                String name = r10 != null ? r10.getName() : "";
                if (name.length() != 0) {
                    canonicalName = canonicalName.substring(name.length() + 1);
                }
                String strC = a0.a.c(new StringBuilder(), xc.l.t(canonicalName, ".", "_", false), "_LifecycleAdapter");
                if (name.length() != 0) {
                    strC = name + '.' + strC;
                }
                declaredConstructor = Class.forName(strC).getDeclaredConstructor(cls);
                if (!declaredConstructor.isAccessible()) {
                    declaredConstructor.setAccessible(true);
                }
            } catch (ClassNotFoundException unused) {
                declaredConstructor = null;
            } catch (NoSuchMethodException e10) {
                throw new RuntimeException(e10);
            }
            HashMap map2 = f3001b;
            if (declaredConstructor == null) {
                b bVar = b.f2918c;
                HashMap map3 = bVar.f2920b;
                Boolean bool = (Boolean) map3.get(cls);
                if (bool != null) {
                    zBooleanValue = bool.booleanValue();
                } else {
                    try {
                        Method[] declaredMethods = cls.getDeclaredMethods();
                        int length2 = declaredMethods.length;
                        int i12 = 0;
                        while (true) {
                            if (i12 >= length2) {
                                map3.put(cls, Boolean.FALSE);
                                zBooleanValue = false;
                                break;
                            }
                            if (((z) declaredMethods[i12].getAnnotation(z.class)) != null) {
                                bVar.a(cls, declaredMethods);
                                zBooleanValue = true;
                                break;
                            }
                            i12++;
                        }
                    } catch (NoClassDefFoundError e11) {
                        throw new IllegalArgumentException("The observer class has some methods that use newer APIs which are not available in the current OS version. Lifecycles cannot access even other methods so you should make sure that your observer classes only access framework classes that are available in your min API level OR use lifecycle:compiler annotation processor.", e11);
                    }
                }
                if (!zBooleanValue) {
                    Class superclass = cls.getSuperclass();
                    if (!(superclass != null && q.class.isAssignableFrom(superclass))) {
                        interfaces = cls.getInterfaces();
                        length = interfaces.length;
                        i10 = 0;
                        while (true) {
                            if (i10 < length) {
                                if (arrayList != null) {
                                    break;
                                }
                                map2.put(cls, arrayList);
                            } else {
                                cls2 = interfaces[i10];
                                if (cls2 == null && q.class.isAssignableFrom(cls2)) {
                                    z10 = true;
                                } else {
                                    z10 = false;
                                }
                                if (z10) {
                                    if (b(cls2) == 1) {
                                        break;
                                    }
                                    if (arrayList == null) {
                                        arrayList = new ArrayList();
                                    }
                                    arrayList.addAll((Collection) map2.get(cls2));
                                }
                                i10++;
                            }
                        }
                    } else if (b(superclass) != 1) {
                        arrayList = new ArrayList((Collection) map2.get(superclass));
                        interfaces = cls.getInterfaces();
                        length = interfaces.length;
                        i10 = 0;
                        while (true) {
                            if (i10 < length) {
                                if (arrayList != null) {
                                    break;
                                }
                                map2.put(cls, arrayList);
                            } else {
                                cls2 = interfaces[i10];
                                if (cls2 == null) {
                                    z10 = false;
                                } else {
                                    z10 = false;
                                }
                                if (z10) {
                                    if (b(cls2) == 1) {
                                        break;
                                        break;
                                    }
                                    if (arrayList == null) {
                                        arrayList = new ArrayList();
                                    }
                                    arrayList.addAll((Collection) map2.get(cls2));
                                }
                                i10++;
                            }
                        }
                    }
                }
            } else {
                map2.put(cls, Collections.singletonList(declaredConstructor));
            }
            i11 = 2;
            break;
        }
        map.put(cls, Integer.valueOf(i11));
        return i11;
    }
}
