package com.huawei.openalliance.ad.utils;

import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class aq {
    private static final String Code = "ReflectAPI";

    public static Class Code(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException unused) {
            ex.I(Code, "classNoFound %s", str);
            return null;
        }
    }

    public static Class Code(Field field) {
        int i10;
        if (Map.class.isAssignableFrom(field.getType())) {
            i10 = 1;
        } else {
            if (!List.class.isAssignableFrom(field.getType())) {
                return null;
            }
            i10 = 0;
        }
        return Code(field, i10);
    }

    public static Class Code(Field field, int i10) {
        Type[] actualTypeArguments;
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
        } catch (ClassNotFoundException e10) {
            e = e10;
            ex.I(Code, "getType ".concat(e.getClass().getSimpleName()));
            return null;
        } catch (Exception e11) {
            e = e11;
            ex.I(Code, "getType ".concat(e.getClass().getSimpleName()));
            return null;
        }
    }

    public static Object Code(Class cls, String str) {
        String strConcat;
        Field fieldV = V(cls, str);
        if (fieldV == null) {
            return null;
        }
        Code(fieldV, true);
        try {
            return fieldV.get(null);
        } catch (IllegalAccessException unused) {
            strConcat = "getFieldValue IllegalAccessException";
            ex.I(Code, strConcat);
            return null;
        } catch (Exception e10) {
            strConcat = "getFieldValue ".concat(e10.getClass().getSimpleName());
            ex.I(Code, strConcat);
            return null;
        }
    }

    public static Object Code(Object obj, Class cls, String str, Class<?>[] clsArr, Object[] objArr) {
        if (cls != null && !TextUtils.isEmpty(str)) {
            try {
                Method method = cls.getMethod(str, clsArr);
                method.setAccessible(true);
                return method.invoke(obj, objArr);
            } catch (NoSuchMethodException e10) {
                ex.I(Code, "invokeMethod ".concat(e10.getClass().getSimpleName()));
            } catch (Throwable th2) {
                androidx.appcompat.widget.x.g("invokeMethod ", Code, th2);
            }
        }
        return null;
    }

    public static Field Code(Field field, boolean z10) {
        field.setAccessible(z10);
        return field;
    }

    public static boolean Code(String str, String str2, Class<?>[] clsArr) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
            try {
                Class.forName(str).getDeclaredMethod(str2, clsArr);
                return true;
            } catch (ClassNotFoundException unused) {
                ex.I(Code, "class not found for %s", str);
            } catch (NoSuchMethodException unused2) {
                ex.I(Code, "method not found for %s", str2);
            } catch (Throwable th2) {
                ex.I(Code, "isMethodAvailable %s", th2.getClass().getSimpleName());
            }
        }
        return false;
    }

    public static Field[] Code(Class cls) {
        Field[] fieldArrCode = cls.getSuperclass() != null ? Code(cls.getSuperclass()) : null;
        Field[] declaredFields = cls.getDeclaredFields();
        if (fieldArrCode == null || fieldArrCode.length <= 0) {
            return declaredFields;
        }
        Field[] fieldArr = new Field[declaredFields.length + fieldArrCode.length];
        System.arraycopy(fieldArrCode, 0, fieldArr, 0, fieldArrCode.length);
        System.arraycopy(declaredFields, 0, fieldArr, fieldArrCode.length, declaredFields.length);
        return fieldArr;
    }

    public static boolean I(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            Class.forName(str);
            return true;
        } catch (ClassNotFoundException unused) {
            ex.I(Code, "class not found for %s", str);
            return false;
        }
    }

    public static Object V(String str) {
        try {
            return Class.forName(str).newInstance();
        } catch (ClassNotFoundException | Exception e10) {
            ex.I(Code, "createInstance ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    public static Field V(Class cls, String str) {
        String str2;
        if (!TextUtils.isEmpty(str) && cls != null) {
            try {
                return cls.getDeclaredField(str);
            } catch (NoSuchFieldException unused) {
                str2 = "getDeclaredField NoSuchFieldException";
                ex.I(Code, str2);
                return null;
            } catch (SecurityException unused2) {
                str2 = "getDeclaredField SecurityException";
                ex.I(Code, str2);
                return null;
            }
        }
        return null;
    }
}
