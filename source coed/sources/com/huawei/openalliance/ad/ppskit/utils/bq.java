package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.huawei.openalliance.ad.ppskit.annotations.SecretField;
import com.huawei.openalliance.ad.ppskit.lw;
import java.lang.annotation.Annotation;
import java.lang.reflect.Array;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class bq {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final char f18459c = ',';

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18460d = "__";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final Map<Class, h> f18462f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Class[] f18457a = {String.class, Object.class, Integer.class, Short.class, Long.class, Byte.class, Float.class, Double.class, Character.class, Boolean.class};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Class[] f18458b = {String.class, Object.class, Integer.class, Short.class, Long.class, Byte.class, Float.class, Double.class, Boolean.class};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18461e = "bq";

    public static class a implements h<Boolean, Object> {
        private a() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.bq.h
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Boolean b(Object obj) {
            if (obj instanceof Boolean) {
                return (Boolean) obj;
            }
            if (obj instanceof String) {
                return Boolean.valueOf(Boolean.parseBoolean((String) obj));
            }
            return null;
        }
    }

    public static class b implements h<Byte, Number> {
        private b() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.bq.h
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Byte b(Number number) {
            return Byte.valueOf(number.byteValue());
        }
    }

    public static class c implements h<Double, Number> {
        private c() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.bq.h
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Double b(Number number) {
            return Double.valueOf(number.doubleValue());
        }
    }

    public static class d implements h<Float, Number> {
        private d() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.bq.h
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Float b(Number number) {
            return Float.valueOf(number.floatValue());
        }
    }

    public static class e implements h<Integer, Number> {
        private e() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.bq.h
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Integer b(Number number) {
            return Integer.valueOf(number.intValue());
        }
    }

    public static class f implements h<Long, Number> {
        private f() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.bq.h
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Long b(Number number) {
            return Long.valueOf(number.longValue());
        }
    }

    public static class g implements h<Short, Number> {
        private g() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.bq.h
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Short b(Number number) {
            return Short.valueOf(number.shortValue());
        }
    }

    public interface h<D, S> {
        D b(S s10);
    }

    static {
        HashMap map = new HashMap();
        f18462f = map;
        e eVar = new e();
        map.put(Integer.TYPE, eVar);
        map.put(Integer.class, eVar);
        f fVar = new f();
        map.put(Long.TYPE, fVar);
        map.put(Long.class, fVar);
        d dVar = new d();
        map.put(Float.TYPE, dVar);
        map.put(Float.class, dVar);
        c cVar = new c();
        map.put(Double.TYPE, cVar);
        map.put(Double.class, cVar);
        g gVar = new g();
        map.put(Short.TYPE, gVar);
        map.put(Short.class, gVar);
        b bVar = new b();
        map.put(Byte.TYPE, bVar);
        map.put(Byte.class, bVar);
        a aVar = new a();
        map.put(Boolean.TYPE, aVar);
        map.put(Boolean.class, aVar);
    }

    private static Object a(Context context, Class cls, Class cls2, Object obj) throws JSONException {
        if (b(cls)) {
            return a(cls, obj);
        }
        if (List.class.isAssignableFrom(cls)) {
            return c(context, cls, cls2, obj);
        }
        if (Map.class.isAssignableFrom(cls)) {
            return b(context, cls, cls2, obj);
        }
        if (obj instanceof JSONObject) {
            return c(context, (JSONObject) obj, cls, new Class[]{cls2});
        }
        if (obj instanceof JSONArray) {
            return a(context, (JSONArray) obj, cls, new Class[]{cls2});
        }
        throw a("value from json error, field class: %s", cls);
    }

    public static <T> T a(Context context, String str, Class<T> cls, Class... clsArr) throws JSONException {
        if (TextUtils.isEmpty(str)) {
            throw a(false, "Input json string cannot be empty!", new Object[0]);
        }
        a((Class) cls);
        return (T) c(context, str, cls, clsArr);
    }

    private static <T> T a(Context context, JSONArray jSONArray, Class<T> cls, Class[] clsArr) throws JSONException {
        if (List.class.isAssignableFrom(cls)) {
            return (T) c(context, cls, (clsArr == null || clsArr.length <= 0) ? null : clsArr[0], jSONArray);
        }
        throw a("Obj class (%s) is not List type", cls);
    }

    public static <T> T a(Context context, JSONObject jSONObject, Class<T> cls, Class... clsArr) throws JSONException {
        if (jSONObject == null) {
            throw a(false, "Input json obj cannot be null!", new Object[0]);
        }
        a((Class) cls);
        return (T) c(context, jSONObject, cls, clsArr);
    }

    private static <T> T a(Context context, JSONObject jSONObject, T t10) {
        Object objOpt;
        Field[] fieldArrA = cs.a((Class) t10.getClass());
        int length = fieldArrA.length;
        for (int i10 = 0; i10 < length; i10++) {
            Field fieldA = cs.a(fieldArrA[i10], true);
            if (b(fieldA) && (objOpt = jSONObject.opt(a(fieldA))) != null && JSONObject.NULL != objOpt) {
                if (context != null && fieldArrA[i10].isAnnotationPresent(SecretField.class)) {
                    objOpt = j.b((String) objOpt, cw.c(context));
                }
                a(context, t10, fieldA, objOpt);
            }
        }
        return t10;
    }

    private static Object a(Class cls, Object obj) {
        if (String.class == cls) {
            return de.a(obj);
        }
        if ((cls.isPrimitive() || Number.class.isAssignableFrom(cls)) && (obj instanceof Number)) {
            Number number = (Number) obj;
            h hVar = f18462f.get(cls);
            if (hVar != null) {
                return hVar.b(number);
            }
            lw.c(f18461e, "cannot find value reader for: %s", cls);
            return null;
        }
        if (cls != Boolean.class) {
            return obj;
        }
        h hVar2 = f18462f.get(cls);
        if (hVar2 != null) {
            return hVar2.b(obj);
        }
        lw.c(f18461e, "cannot find value reader for: %s", cls);
        return null;
    }

    public static <T> T a(String str, Class<T> cls, Class... clsArr) {
        return (T) a((Context) null, str, cls, clsArr);
    }

    public static <T> T a(JSONObject jSONObject, String str) {
        if (jSONObject == null || TextUtils.isEmpty(str)) {
            lw.a(f18461e, "%s is not exist or Json object is null", str);
            return null;
        }
        try {
            if (jSONObject.has(str)) {
                return (T) jSONObject.get(str);
            }
            return null;
        } catch (Throwable unused) {
            lw.c(f18461e, "getFromJsonObject JSONException");
            return null;
        }
    }

    public static String a(Context context, Object obj) throws JSONException {
        try {
            return a(context, obj, false);
        } catch (IllegalAccessException unused) {
            throw a("toJson error", new Object[0]);
        }
    }

    private static String a(Context context, Object obj, boolean z10) throws JSONException {
        if (obj == null) {
            return "";
        }
        a((Class) obj.getClass());
        if (obj instanceof List) {
            return a(context, (List) obj, z10);
        }
        return obj instanceof Map ? a(context, (Map) obj, z10) : b(context, obj, z10);
    }

    private static String a(Context context, List list, boolean z10) {
        if (list.size() <= 0) {
            return "[]";
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append('[');
        int size = list.size();
        for (int i10 = 0; i10 < size; i10++) {
            String strC = c(context, list.get(i10), z10);
            if (strC != null) {
                sb2.append(strC);
                sb2.append(f18459c);
            }
        }
        a(sb2);
        sb2.append(']');
        return sb2.toString();
    }

    private static String a(Context context, Map map, boolean z10) {
        if (map.size() <= 0) {
            return JsonUtils.EMPTY_JSON;
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append('{');
        Set<Map.Entry> setEntrySet = map.entrySet();
        int size = setEntrySet.size();
        int i10 = 0;
        for (Map.Entry entry : setEntrySet) {
            i10++;
            String str = (String) entry.getKey();
            String strC = c(context, entry.getValue(), z10);
            if (strC != null) {
                sb2.append('\"');
                sb2.append(str);
                sb2.append("\":");
                sb2.append(strC);
            }
            if (i10 < size && strC != null) {
                sb2.append(f18459c);
            }
        }
        a(sb2);
        sb2.append('}');
        return sb2.toString();
    }

    public static String a(Object obj) {
        return a((Context) null, obj);
    }

    private static String a(Field field) {
        com.huawei.openalliance.ad.ppskit.annotations.d dVar = (com.huawei.openalliance.ad.ppskit.annotations.d) field.getAnnotation(com.huawei.openalliance.ad.ppskit.annotations.d.class);
        if (dVar != null && !TextUtils.isEmpty(dVar.a())) {
            return dVar.a();
        }
        String name = field.getName();
        return name.endsWith(f18460d) ? androidx.appcompat.widget.z.d(2, 0, name) : name;
    }

    public static Map<String, String> a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        String strTrim = str.trim();
        HashMap map = new HashMap();
        try {
            JSONObject jSONObject = new JSONObject(strTrim);
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                map.put(next, jSONObject.get(next).toString().trim());
            }
            return map;
        } catch (JSONException unused) {
            return null;
        }
    }

    private static JSONException a(String str, Object... objArr) {
        return a(true, str, objArr);
    }

    private static JSONException a(boolean z10, String str, Object... objArr) {
        String str2 = String.format(Locale.ENGLISH, str, objArr);
        if (z10) {
            lw.c(f18461e, str2);
        }
        return new JSONException(str2);
    }

    private static void a(Context context, Object obj, Field field, Object obj2) {
        Object objA = null;
        try {
            objA = a(context, field.getType(), cs.a(field), obj2);
            field.set(obj, objA);
        } catch (Exception unused) {
            lw.c(f18461e, obj.getClass().getName() + ".fromJson error, fieldName: " + field.getName() + ", field:" + field);
            a(obj, field, objA);
        } catch (RuntimeException unused2) {
            lw.c(f18461e, obj.getClass().getName() + ".fromJson runtime exception, fieldName: " + field.getName() + ", field: " + field);
        } finally {
            a(obj, field);
        }
    }

    private static void a(Class cls) throws JSONException {
        if (cls.isPrimitive()) {
            throw a("Root obj class (%s) cannot be primitive type!", cls);
        }
        int length = f18457a.length;
        for (int i10 = 0; i10 < length; i10++) {
            if (cls == f18457a[i10]) {
                throw a("Root obj class (%s) is invalid in conversion", cls);
            }
        }
    }

    private static void a(Object obj, Field field) {
        try {
            Annotation[] annotations = field.getAnnotations();
            if (annotations != null) {
                int length = annotations.length;
                for (int i10 = 0; i10 < length; i10++) {
                    com.huawei.openalliance.ad.ppskit.bf bfVarA = com.huawei.openalliance.ad.ppskit.be.a(annotations[i10]);
                    if (bfVarA != null) {
                        bfVarA.a(obj, field, annotations[i10]);
                    }
                }
            }
        } catch (IllegalAccessException unused) {
            lw.c(f18461e, obj.getClass().getName() + "postProcessFieldAnnotation exception, fieldName: " + field.getName() + ", field: " + field);
        } catch (Throwable th2) {
            lw.c(f18461e, obj.getClass().getName() + "postProcessFieldAnnotation " + th2.getClass().getSimpleName() + ", fieldName: " + field.getName() + ", field: " + field);
        }
    }

    private static void a(Object obj, Field field, Object obj2) {
        Object objValueOf;
        if (obj2 == null || !(obj2 instanceof String)) {
            return;
        }
        try {
            Class<?> type = field.getType();
            if (type.isPrimitive()) {
                if (Integer.TYPE == type) {
                    objValueOf = Integer.valueOf(Integer.parseInt((String) obj2));
                } else if (Float.TYPE == type) {
                    objValueOf = Float.valueOf(Float.parseFloat((String) obj2));
                } else if (Long.TYPE == type) {
                    objValueOf = Long.valueOf(Long.parseLong((String) obj2));
                } else if (Boolean.TYPE == type) {
                    objValueOf = Boolean.valueOf(Boolean.parseBoolean((String) obj2));
                } else if (Double.TYPE == type) {
                    objValueOf = Double.valueOf(Double.parseDouble((String) obj2));
                } else if (Short.TYPE == type) {
                    objValueOf = Short.valueOf(Short.parseShort((String) obj2));
                } else if (Byte.TYPE == type) {
                    objValueOf = Byte.valueOf(Byte.parseByte((String) obj2));
                } else if (Character.TYPE != type) {
                    return;
                } else {
                    objValueOf = Character.valueOf(((String) obj2).charAt(0));
                }
                field.set(obj, objValueOf);
            }
        } catch (Throwable unused) {
            lw.d(f18461e, "processValueError");
        }
    }

    private static void a(StringBuilder sb2) {
        int length = sb2.length();
        if (length > 0) {
            int i10 = length - 1;
            if (sb2.charAt(i10) == ',') {
                sb2.delete(i10, length);
            }
        }
    }

    public static <T> T b(Context context, String str, Class<T> cls, Class... clsArr) {
        try {
            return (T) a(context, str, cls, clsArr);
        } catch (Throwable unused) {
            lw.c(f18461e, "toObject error");
            return null;
        }
    }

    public static <T> T b(Context context, JSONObject jSONObject, Class<T> cls, Class... clsArr) {
        try {
            return (T) a(context, jSONObject, cls, clsArr);
        } catch (Throwable unused) {
            lw.c(f18461e, "toObject error");
            return null;
        }
    }

    public static <T> T b(String str, Class<T> cls, Class... clsArr) {
        return (T) b((Context) null, str, cls, clsArr);
    }

    public static String b(Context context, Object obj) {
        try {
            return a(context, obj);
        } catch (JSONException unused) {
            lw.c(f18461e, "toJson JSONException");
            return "";
        }
    }

    private static String b(Context context, Object obj, boolean z10) throws IllegalAccessException {
        Field[] fieldArrA = cs.a((Class) obj.getClass());
        if (fieldArrA.length <= 0) {
            return "";
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append('{');
        int length = fieldArrA.length;
        for (int i10 = 0; i10 < length; i10++) {
            Field fieldA = cs.a(fieldArrA[i10], true);
            fieldArrA[i10] = fieldA;
            if (b(fieldA)) {
                String strA = a(fieldArrA[i10]);
                Object obj2 = fieldArrA[i10].get(obj);
                if (!(obj2 instanceof String) || !TextUtils.isEmpty((String) obj2)) {
                    String strC = null;
                    if (z10 && fieldArrA[i10].isAnnotationPresent(com.huawei.openalliance.ad.ppskit.annotations.a.class)) {
                        if (obj2 != null) {
                            strC = "\"******\"";
                        }
                    } else if (z10 && fieldArrA[i10].isAnnotationPresent(com.huawei.openalliance.ad.ppskit.annotations.g.class)) {
                        if (obj2 != null) {
                            strC = "\"" + de.l((String) obj2) + "\"";
                        }
                    } else if (context == null || !fieldArrA[i10].isAnnotationPresent(SecretField.class)) {
                        strC = c(context, obj2, z10);
                    } else {
                        byte[] bArrC = cw.c(context);
                        if (obj2 != null) {
                            strC = j.a((String) obj2, bArrC);
                        }
                    }
                    if (strC != null) {
                        sb2.append('\"');
                        sb2.append(strA);
                        sb2.append("\":");
                        sb2.append(strC);
                        if (i10 < length - 1) {
                            sb2.append(f18459c);
                        }
                    }
                }
            }
        }
        a(sb2);
        sb2.append('}');
        return sb2.toString();
    }

    public static String b(Object obj) {
        return b(null, obj);
    }

    private static Map b(Context context, Class cls, Class cls2, Object obj) throws JSONException {
        Map linkedHashMap;
        if (cls2 == null) {
            cls2 = String.class;
        }
        if (!(obj instanceof JSONObject)) {
            throw a("jsonValue is not JSONObject", new Object[0]);
        }
        if (Map.class == cls) {
            linkedHashMap = new LinkedHashMap();
        } else {
            if (!Map.class.isAssignableFrom(cls)) {
                throw a("%s is not Map type", cls);
            }
            try {
                linkedHashMap = (Map) cls.newInstance();
            } catch (IllegalAccessException unused) {
                throw a("Fail to initiate %s", cls);
            } catch (InstantiationException unused2) {
                throw a("Fail to initiate %s", cls);
            }
        }
        JSONObject jSONObject = (JSONObject) obj;
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            Object objA = a(context, cls2, (Class) null, jSONObject.get(next));
            if (objA != null) {
                if (cls2.isAssignableFrom(objA.getClass())) {
                    linkedHashMap.put(next, objA);
                } else {
                    lw.d(f18461e, "mapFromJson error, memberClass:" + cls2 + ", valueClass:" + objA.getClass());
                }
            }
        }
        return linkedHashMap;
    }

    private static boolean b(Class cls) {
        if (cls.isPrimitive()) {
            return true;
        }
        int length = f18458b.length;
        for (int i10 = 0; i10 < length; i10++) {
            if (cls == f18458b[i10]) {
                return true;
            }
        }
        return false;
    }

    private static boolean b(Field field) {
        if (field != null) {
            String name = field.getName();
            if (!Modifier.isStatic(field.getModifiers()) && name != null && !name.contains("$") && !field.isAnnotationPresent(com.huawei.openalliance.ad.ppskit.annotations.f.class)) {
                return true;
            }
        }
        return false;
    }

    private static <T> T c(Context context, String str, Class<T> cls, Class[] clsArr) throws JSONException {
        try {
            try {
                return (T) c(context, new JSONObject(str), cls, clsArr);
            } catch (JSONException unused) {
                throw a("Input string is not valid json string!", new Object[0]);
            }
        } catch (JSONException unused2) {
            return (T) a(context, new JSONArray(str), cls, clsArr);
        }
    }

    private static <T> T c(Context context, JSONObject jSONObject, Class<T> cls, Class[] clsArr) throws JSONException {
        if (Collection.class.isAssignableFrom(cls)) {
            throw a("Obj class %s is Collection type which mismatches with JsonObject", cls);
        }
        if (cls.isArray()) {
            throw a("Obj class %s is array type which mismatches with JsonObject", cls);
        }
        Class cls2 = null;
        if (Map.class.isAssignableFrom(cls)) {
            if (clsArr != null && clsArr.length > 0) {
                cls2 = clsArr[0];
            }
            return (T) b(context, cls, cls2, jSONObject);
        }
        try {
            return (T) a(context, jSONObject, cls.getConstructor(null).newInstance(null));
        } catch (IllegalAccessException unused) {
            throw a("New instance failed for %s", cls);
        } catch (InstantiationException unused2) {
            throw a("New instance failed for %s", cls);
        } catch (NoSuchMethodException unused3) {
            throw a("No default constructor for class %s", cls);
        } catch (InvocationTargetException unused4) {
            throw a("New instance failed for %s", cls);
        }
    }

    public static String c(Context context, Object obj) {
        try {
            return a(context, obj, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("toAnonymousJson ", f18461e, th2);
            return "";
        }
    }

    private static String c(Context context, Object obj, boolean z10) {
        if (obj == null) {
            return null;
        }
        if ((obj instanceof String) || (obj instanceof Character)) {
            if (de.a(obj.toString())) {
                return null;
            }
            return "\"" + de.c(obj.toString()) + "\"";
        }
        if (d(obj)) {
            return obj.toString();
        }
        if (obj instanceof List) {
            return a(context, (List) obj, z10);
        }
        if (obj instanceof Map) {
            return a(context, (Map) obj, z10);
        }
        return obj.getClass().isArray() ? d(context, obj, z10) : a(context, obj, z10);
    }

    public static String c(Object obj) {
        return c(null, obj);
    }

    private static List c(Context context, Class cls, Class cls2, Object obj) throws JSONException {
        List arrayList;
        if (cls2 == null) {
            cls2 = String.class;
        }
        if (!(obj instanceof JSONArray)) {
            throw a("jsonobject is not JSONArray", new Object[0]);
        }
        if (cls == List.class) {
            arrayList = new ArrayList();
        } else {
            if (!List.class.isAssignableFrom(cls)) {
                throw a("%s is not List type", cls);
            }
            try {
                arrayList = (List) cls.newInstance();
            } catch (IllegalAccessException unused) {
                throw a("Fail to initiate %s", cls);
            } catch (InstantiationException unused2) {
                throw a("Fail to initiate %s", cls);
            }
        }
        JSONArray jSONArray = (JSONArray) obj;
        int length = jSONArray.length();
        for (int i10 = 0; i10 < length; i10++) {
            Object objA = a(context, cls2, (Class) null, jSONArray.get(i10));
            if (objA != null) {
                if (cls2.isAssignableFrom(objA.getClass())) {
                    arrayList.add(objA);
                } else {
                    lw.d(f18461e, "listFromJson error, memberClass:" + cls2 + ", valueClass:" + objA.getClass());
                }
            }
        }
        return arrayList;
    }

    private static String d(Context context, Object obj, boolean z10) {
        int length = Array.getLength(obj);
        if (length <= 0) {
            return "[]";
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append('[');
        for (int i10 = 0; i10 < length; i10++) {
            String strC = c(context, Array.get(obj, i10), z10);
            if (strC != null) {
                sb2.append(strC);
                sb2.append(f18459c);
            }
        }
        a(sb2);
        sb2.append(']');
        return sb2.toString();
    }

    private static boolean d(Object obj) {
        return (obj instanceof Integer) || (obj instanceof Long) || (obj instanceof Boolean) || (obj instanceof Float) || (obj instanceof Byte) || (obj instanceof Double) || (obj instanceof Short);
    }
}
