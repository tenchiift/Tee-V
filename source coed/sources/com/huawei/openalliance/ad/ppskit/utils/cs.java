package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;
import android.util.Base64;
import com.huawei.openalliance.ad.ppskit.lw;
import java.lang.reflect.Array;
import java.lang.reflect.Field;
import java.lang.reflect.GenericArrayType;
import java.lang.reflect.Method;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;
import java.lang.reflect.WildcardType;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class cs {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18553a = "ReflectAPI";

    public static Class a(Field field) {
        int i10;
        if (Map.class.isAssignableFrom(field.getType())) {
            i10 = 1;
        } else {
            if (!List.class.isAssignableFrom(field.getType())) {
                return null;
            }
            i10 = 0;
        }
        return a(field, i10);
    }

    public static Class a(Field field, int i10) {
        Type[] actualTypeArguments;
        String str;
        Type genericType = field.getGenericType();
        if (!(genericType instanceof ParameterizedType) || (actualTypeArguments = ((ParameterizedType) genericType).getActualTypeArguments()) == null || actualTypeArguments.length <= i10) {
            return null;
        }
        try {
            Type type = actualTypeArguments[i10];
            if (type instanceof Class) {
                return (Class) type;
            }
            String string = type.toString();
            int iIndexOf = string.indexOf("class ");
            if (iIndexOf < 0) {
                iIndexOf = 0;
            }
            int iIndexOf2 = string.indexOf("<");
            if (iIndexOf2 < 0) {
                iIndexOf2 = string.length();
            }
            return Class.forName(string.substring(iIndexOf, iIndexOf2));
        } catch (ClassNotFoundException unused) {
            str = "getType ClassNotFoundException";
            lw.c(f18553a, str);
            return null;
        } catch (Exception unused2) {
            str = "getType Exception";
            lw.c(f18553a, str);
            return null;
        }
    }

    public static Class<?> a(Type type) {
        if (type instanceof Class) {
            return (Class) type;
        }
        if (type instanceof ParameterizedType) {
            Type rawType = ((ParameterizedType) type).getRawType();
            if (rawType instanceof Class) {
                return (Class) rawType;
            }
            throw new IllegalArgumentException();
        }
        if (type instanceof GenericArrayType) {
            return Array.newInstance(a(((GenericArrayType) type).getGenericComponentType()), 0).getClass();
        }
        if (type instanceof TypeVariable) {
            return Object.class;
        }
        if (type instanceof WildcardType) {
            return a(((WildcardType) type).getUpperBounds()[0]);
        }
        throw new IllegalArgumentException("Expected a Class, ParameterizedType, or GenericArrayType, but <" + type + "> is of type " + type.getClass().getName());
    }

    public static Object a(Object obj, String str, Class<?>[] clsArr, Object[] objArr) {
        return a(obj, str, clsArr, objArr, true);
    }

    public static Object a(Object obj, String str, Class<?>[] clsArr, Object[] objArr, boolean z10) {
        if (obj != null && !TextUtils.isEmpty(str)) {
            try {
                Method method = obj.getClass().getMethod(str, clsArr);
                method.setAccessible(true);
                return method.invoke(obj, objArr);
            } catch (Throwable th2) {
                if (z10) {
                    lw.a(5, f18553a, "invokeMethod fail try again ", th2);
                }
                try {
                    Method declaredMethod = obj.getClass().getDeclaredMethod(str, clsArr);
                    declaredMethod.setAccessible(true);
                    return declaredMethod.invoke(obj, objArr);
                } catch (Throwable th3) {
                    lw.a(5, f18553a, "invokeMethod2 ", th3);
                }
            }
        }
        return null;
    }

    public static Field a(Class cls, String str) {
        String str2;
        if (!TextUtils.isEmpty(str) && cls != null) {
            try {
                return cls.getDeclaredField(str);
            } catch (NoSuchFieldException unused) {
                str2 = "getDeclaredField NoSuchFieldException";
                lw.c(f18553a, str2);
                return null;
            } catch (SecurityException unused2) {
                str2 = "getDeclaredField SecurityException";
                lw.c(f18553a, str2);
                return null;
            }
        }
        return null;
    }

    public static Field a(Field field, boolean z10) {
        field.setAccessible(z10);
        return field;
    }

    public static Type a(int i10, ParameterizedType parameterizedType) {
        Type[] actualTypeArguments = parameterizedType.getActualTypeArguments();
        if (i10 >= 0 && i10 < actualTypeArguments.length) {
            Type type = actualTypeArguments[i10];
            return type instanceof WildcardType ? ((WildcardType) type).getUpperBounds()[0] : type;
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(parameterizedType);
        sb2.append(": index ");
        sb2.append(i10);
        sb2.append(" not in range [0,");
        throw new IllegalArgumentException(a0.g.c(sb2, actualTypeArguments.length, ")"));
    }

    public static void a(Object obj, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            for (String str2 : str.split("\\,")) {
                String[] strArrSplit = str2.split("\\|");
                a(obj, strArrSplit[0], strArrSplit[1], strArrSplit[2]);
            }
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "setBooleanValue RuntimeException:", f18553a);
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "setBooleanValue Exception:", f18553a);
        }
    }

    public static void a(Object obj, String str, int i10) {
        try {
            Method method = obj.getClass().getMethod(str, Integer.TYPE);
            method.setAccessible(true);
            method.invoke(obj, Integer.valueOf(i10));
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "setIntValue RuntimeException:", f18553a);
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "setIntValue Exception:", f18553a);
        }
    }

    public static void a(Object obj, String str, long j) {
        try {
            Method method = obj.getClass().getMethod(str, Long.TYPE);
            method.setAccessible(true);
            method.invoke(obj, Long.valueOf(j));
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "setLongValue RuntimeException:", f18553a);
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "setLongValue Exception:", f18553a);
        }
    }

    public static void a(Object obj, String str, String str2) {
        try {
            Method method = obj.getClass().getMethod(str, String.class);
            method.setAccessible(true);
            method.invoke(obj, str2);
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "setStringValue RuntimeException:", f18553a);
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "setStringValue Exception:", f18553a);
        }
    }

    public static void a(Object obj, String str, String str2, String str3) {
        try {
            if ("boolean".equals(str2)) {
                a(obj, str, Boolean.parseBoolean(str3));
                return;
            }
            if ("int".equals(str2)) {
                a(obj, str, Integer.parseInt(str3));
            } else if ("long".equals(str2)) {
                a(obj, str, Long.parseLong(str3, 10));
            } else if ("String".equals(str2)) {
                a(obj, str, new String(Base64.decode(str3.getBytes("UTF-8"), 0), "UTF-8"));
            }
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "setBooleanValue RuntimeException:", f18553a);
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "setBooleanValue Exception:", f18553a);
        }
    }

    public static void a(Object obj, String str, boolean z10) {
        try {
            Method method = obj.getClass().getMethod(str, Boolean.TYPE);
            method.setAccessible(true);
            method.invoke(obj, Boolean.valueOf(z10));
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "setBooleanValue RuntimeException:", f18553a);
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "setBooleanValue Exception:", f18553a);
        }
    }

    public static boolean a(String str) {
        return c(str) || b(str);
    }

    public static boolean a(String str, String str2, Class<?>[] clsArr) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
            try {
                Class.forName(str).getDeclaredMethod(str2, clsArr);
                return true;
            } catch (ClassNotFoundException unused) {
                lw.c(f18553a, "class not found for %s", str);
            } catch (NoSuchMethodException unused2) {
                lw.c(f18553a, "method not found for %s", str2);
            } catch (Throwable th2) {
                lw.c(f18553a, "isMethodAvailable %s", th2.getClass().getSimpleName());
            }
        }
        return false;
    }

    public static Field[] a(Class cls) {
        Field[] fieldArrA = cls.getSuperclass() != null ? a(cls.getSuperclass()) : null;
        Field[] declaredFields = cls.getDeclaredFields();
        if (fieldArrA == null || fieldArrA.length <= 0) {
            return declaredFields;
        }
        Field[] fieldArr = new Field[declaredFields.length + fieldArrA.length];
        System.arraycopy(fieldArrA, 0, fieldArr, 0, fieldArrA.length);
        System.arraycopy(declaredFields, 0, fieldArr, fieldArrA.length, declaredFields.length);
        return fieldArr;
    }

    public static Object b(Class cls, String str) {
        Field fieldA = a(cls, str);
        if (fieldA == null) {
            return null;
        }
        a(fieldA, true);
        try {
            return fieldA.get(null);
        } catch (IllegalAccessException unused) {
            lw.c(f18553a, "getFieldValue IllegalAccessException");
            return null;
        } catch (Exception e10) {
            com.applovin.impl.mediation.ads.d.e(e10, "getFieldValue ", f18553a);
            return null;
        }
    }

    public static Object b(Object obj, String str, Class<?>[] clsArr, Object[] objArr) {
        return a(obj, str, clsArr, objArr, false);
    }

    public static List<Integer> b(Class<?> cls) {
        if (cls == null) {
            return new ArrayList();
        }
        ArrayList arrayList = new ArrayList();
        try {
            for (Field field : cls.getDeclaredFields()) {
                if (((~field.getModifiers()) & 24) == 0) {
                    arrayList.add(Integer.valueOf(field.getInt(cls)));
                }
            }
            return arrayList;
        } catch (Throwable th2) {
            lw.c(f18553a, "getAllDeclaredIntField ex %s", th2.getClass().getSimpleName());
            return arrayList;
        }
    }

    public static boolean b(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            return ClassLoader.getSystemClassLoader().loadClass(str) != null;
        } catch (ClassNotFoundException unused) {
            lw.c(f18553a, "class not found for %s", str);
        }
    }

    public static boolean c(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            Class.forName(str);
            return true;
        } catch (ClassNotFoundException unused) {
            lw.c(f18553a, "class not found for %s", str);
            return false;
        }
    }

    public static Object d(String str) {
        try {
            return Class.forName(str).newInstance();
        } catch (ClassNotFoundException e10) {
            lw.c(f18553a, "createInstance ".concat(e10.getClass().getSimpleName()));
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("createInstance ", f18553a, th2);
            return null;
        }
    }
}
