package com.huawei.openalliance.ad.utils;

import android.text.TextUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.huawei.hms.ads.ex;
import java.lang.reflect.Array;
import java.lang.reflect.Field;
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
public abstract class aa {
    private static final Map<Class, h> C;
    private static final char I = ',';
    private static final String Z = "__";
    private static final Class[] Code = {String.class, Object.class, Integer.class, Short.class, Long.class, Byte.class, Float.class, Double.class, Character.class, Boolean.class};
    private static final Class[] V = {String.class, Object.class, Integer.class, Short.class, Long.class, Byte.class, Float.class, Double.class, Boolean.class};
    private static final String B = "aa";

    public static class a implements h<Boolean, Object> {
        private a() {
        }

        @Override // com.huawei.openalliance.ad.utils.aa.h
        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public Boolean V(Object obj) {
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

        @Override // com.huawei.openalliance.ad.utils.aa.h
        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public Byte V(Number number) {
            return Byte.valueOf(number.byteValue());
        }
    }

    public static class c implements h<Double, Number> {
        private c() {
        }

        @Override // com.huawei.openalliance.ad.utils.aa.h
        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public Double V(Number number) {
            return Double.valueOf(number.doubleValue());
        }
    }

    public static class d implements h<Float, Number> {
        private d() {
        }

        @Override // com.huawei.openalliance.ad.utils.aa.h
        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public Float V(Number number) {
            return Float.valueOf(number.floatValue());
        }
    }

    public static class e implements h<Integer, Number> {
        private e() {
        }

        @Override // com.huawei.openalliance.ad.utils.aa.h
        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public Integer V(Number number) {
            return Integer.valueOf(number.intValue());
        }
    }

    public static class f implements h<Long, Number> {
        private f() {
        }

        @Override // com.huawei.openalliance.ad.utils.aa.h
        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public Long V(Number number) {
            return Long.valueOf(number.longValue());
        }
    }

    public static class g implements h<Short, Number> {
        private g() {
        }

        @Override // com.huawei.openalliance.ad.utils.aa.h
        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public Short V(Number number) {
            return Short.valueOf(number.shortValue());
        }
    }

    public interface h<D, S> {
        D V(S s10);
    }

    static {
        HashMap map = new HashMap();
        C = map;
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

    private static Object Code(Class cls, Class cls2, Object obj) throws JSONException {
        if (V(cls)) {
            return Code(cls, obj);
        }
        if (List.class.isAssignableFrom(cls)) {
            return V(cls, cls2, obj);
        }
        if (Map.class.isAssignableFrom(cls)) {
            return Code(cls, cls2, null, obj);
        }
        if (obj instanceof JSONObject) {
            return Code((JSONObject) obj, cls, new Class[]{cls2});
        }
        if (obj instanceof JSONArray) {
            return Code((JSONArray) obj, cls, new Class[]{cls2});
        }
        throw Code("value from json error, field class: %s", cls);
    }

    private static Object Code(Class cls, Object obj) {
        if (String.class == cls) {
            return ax.Code(obj);
        }
        if ((cls.isPrimitive() || Number.class.isAssignableFrom(cls)) && (obj instanceof Number)) {
            Number number = (Number) obj;
            h hVar = C.get(cls);
            if (hVar != null) {
                return hVar.V(number);
            }
            ex.I(B, "cannot find value reader for: %s", cls);
            return null;
        }
        if (cls != Boolean.class) {
            return obj;
        }
        h hVar2 = C.get(cls);
        if (hVar2 != null) {
            return hVar2.V(obj);
        }
        ex.I(B, "cannot find value reader for: %s", cls);
        return null;
    }

    public static <T> T Code(String str, Class<T> cls, Class... clsArr) throws JSONException {
        if (TextUtils.isEmpty(str)) {
            throw Code(false, "Input json string cannot be empty!", new Object[0]);
        }
        Code((Class) cls);
        return (T) I(str, cls, clsArr);
    }

    private static <T> T Code(JSONArray jSONArray, Class<T> cls, Class[] clsArr) throws JSONException {
        if (List.class.isAssignableFrom(cls)) {
            return (T) V(cls, (clsArr == null || clsArr.length <= 0) ? null : clsArr[0], jSONArray);
        }
        throw Code("Obj class (%s) is not List type", cls);
    }

    private static <T> T Code(JSONObject jSONObject, Class<T> cls, Class[] clsArr) throws JSONException {
        Class cls2;
        if (Collection.class.isAssignableFrom(cls)) {
            throw Code("Obj class %s is Collection type which mismatches with JsonObject", cls);
        }
        if (cls.isArray()) {
            throw Code("Obj class %s is array type which mismatches with JsonObject", cls);
        }
        Class cls3 = null;
        if (!Map.class.isAssignableFrom(cls)) {
            try {
                return (T) Code(jSONObject, cls.getConstructor(null).newInstance(null));
            } catch (Exception unused) {
                throw Code("New instance failed for %s", cls);
            }
        }
        if (clsArr == null || clsArr.length <= 0) {
            cls2 = null;
        } else {
            Class cls4 = clsArr[0];
            cls2 = clsArr.length > 1 ? clsArr[1] : null;
            cls3 = cls4;
        }
        return (T) Code(cls, cls3, cls2, jSONObject);
    }

    private static <T> T Code(JSONObject jSONObject, T t10) {
        Object objOpt;
        for (Field field : aq.Code(t10.getClass())) {
            Field fieldCode = aq.Code(field, true);
            if (V(fieldCode) && (objOpt = jSONObject.opt(Code(fieldCode))) != null && JSONObject.NULL != objOpt) {
                Code(t10, fieldCode, objOpt);
            }
        }
        return t10;
    }

    public static <T> T Code(JSONObject jSONObject, String str) {
        if (jSONObject == null || TextUtils.isEmpty(str)) {
            ex.Code(B, "%s is not exist or Json object is null", str);
            return null;
        }
        try {
            if (jSONObject.has(str)) {
                return (T) jSONObject.get(str);
            }
            return null;
        } catch (Throwable unused) {
            ex.I(B, "getFromJsonObject JSONException");
            return null;
        }
    }

    public static String Code(Object obj) throws JSONException {
        try {
            return Code(obj, false);
        } catch (IllegalAccessException unused) {
            throw Code("toJson error", new Object[0]);
        }
    }

    private static String Code(Object obj, boolean z10) throws JSONException {
        if (obj == null) {
            return "";
        }
        Code((Class) obj.getClass());
        if (obj instanceof List) {
            return Code((List) obj, z10);
        }
        return obj instanceof Map ? Code((Map) obj, z10) : V(obj, z10);
    }

    private static String Code(Field field) {
        com.huawei.openalliance.ad.annotations.c cVar = (com.huawei.openalliance.ad.annotations.c) field.getAnnotation(com.huawei.openalliance.ad.annotations.c.class);
        if (cVar != null && !TextUtils.isEmpty(cVar.Code())) {
            return cVar.Code();
        }
        String name = field.getName();
        return name.endsWith(Z) ? androidx.appcompat.widget.z.d(2, 0, name) : name;
    }

    private static String Code(List list, boolean z10) {
        if (list.size() <= 0) {
            return "[]";
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append('[');
        int size = list.size();
        for (int i10 = 0; i10 < size; i10++) {
            String strI = I(list.get(i10), z10);
            if (strI != null) {
                sb2.append(strI);
                sb2.append(I);
            }
        }
        Code(sb2);
        sb2.append(']');
        return sb2.toString();
    }

    private static String Code(Map map, boolean z10) {
        if (map.size() <= 0) {
            return JsonUtils.EMPTY_JSON;
        }
        StringBuilder sb2 = new StringBuilder("{");
        Set<Map.Entry> setEntrySet = map.entrySet();
        int size = setEntrySet.size();
        int i10 = 0;
        for (Map.Entry entry : setEntrySet) {
            i10++;
            String str = (String) entry.getKey();
            String strI = I(entry.getValue(), z10);
            if (strI != null) {
                sb2.append('\"');
                sb2.append(str);
                sb2.append("\":");
                sb2.append(strI);
            }
            if (i10 < size && strI != null) {
                sb2.append(I);
            }
        }
        sb2.append('}');
        return sb2.toString();
    }

    private static Map Code(Class cls, Class cls2, Class cls3, Object obj) throws JSONException {
        Map linkedHashMap;
        if (cls2 == null) {
            cls2 = String.class;
        }
        if (cls3 == null) {
            cls3 = String.class;
        }
        if (!(obj instanceof JSONObject)) {
            throw Code("jsonVal not JSONObject", new Object[0]);
        }
        if (Map.class == cls) {
            linkedHashMap = new LinkedHashMap();
        } else {
            if (!Map.class.isAssignableFrom(cls)) {
                throw Code("%s is not Map type", cls);
            }
            try {
                linkedHashMap = (Map) cls.newInstance();
            } catch (IllegalAccessException unused) {
                throw Code("Fail to initiate %s", cls);
            } catch (InstantiationException unused2) {
                throw Code("Fail to initiate %s", cls);
            }
        }
        JSONObject jSONObject = (JSONObject) obj;
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            Object objCode = Code(cls2, cls3, jSONObject.get(next));
            if (objCode != null) {
                if (cls2.isAssignableFrom(objCode.getClass())) {
                    linkedHashMap.put(next, objCode);
                } else {
                    ex.Z(B, "mapFromJson err, memberC:" + cls2 + ", valueC:" + objCode.getClass());
                }
            }
        }
        return linkedHashMap;
    }

    public static Map<String, String> Code(String str) {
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

    private static JSONException Code(String str, Object... objArr) {
        return Code(true, str, objArr);
    }

    private static JSONException Code(boolean z10, String str, Object... objArr) {
        String str2 = String.format(Locale.ENGLISH, str, objArr);
        if (z10) {
            ex.I(B, str2);
        }
        return new JSONException(str2);
    }

    private static void Code(Class cls) throws JSONException {
        if (cls.isPrimitive()) {
            throw Code("Root obj class (%s) cannot be primitive type!", cls);
        }
        int length = Code.length;
        for (int i10 = 0; i10 < length; i10++) {
            if (cls == Code[i10]) {
                throw Code("Root obj class (%s) is invalid", cls);
            }
        }
    }

    private static void Code(Object obj, Field field, Object obj2) {
        Object objCode = null;
        try {
            objCode = Code(field.getType(), aq.Code(field), obj2);
            field.set(obj, objCode);
        } catch (RuntimeException unused) {
            ex.I(B, obj.getClass().getName() + ".fromJson error, fieldName: " + field.getName() + ", field:" + field);
        } catch (Exception unused2) {
            ex.I(B, obj.getClass().getName() + ".fromJson error, fieldName: " + field.getName() + ", field:" + field);
            V(obj, field, objCode);
        }
    }

    private static void Code(StringBuilder sb2) {
        int length = sb2.length();
        if (length > 0) {
            int i10 = length - 1;
            if (sb2.charAt(i10) == ',') {
                sb2.delete(i10, length);
            }
        }
    }

    private static <T> T I(String str, Class<T> cls, Class[] clsArr) throws JSONException {
        try {
            try {
                return (T) Code(new JSONObject(str), cls, clsArr);
            } catch (JSONException unused) {
                throw Code("Input string is not valid json string!", new Object[0]);
            }
        } catch (JSONException unused2) {
            return (T) Code(new JSONArray(str), cls, clsArr);
        }
    }

    private static String I(Object obj, boolean z10) {
        if (obj == null) {
            return null;
        }
        if ((obj instanceof String) || (obj instanceof Character)) {
            return "\"" + ax.Z(obj.toString()) + "\"";
        }
        if (I(obj)) {
            return obj.toString();
        }
        if (obj instanceof List) {
            return Code((List) obj, z10);
        }
        if (obj instanceof Map) {
            return Code((Map) obj, z10);
        }
        return obj.getClass().isArray() ? Z(obj, z10) : Code(obj, z10);
    }

    private static boolean I(Object obj) {
        return (obj instanceof Integer) || (obj instanceof Long) || (obj instanceof Boolean) || (obj instanceof Float) || (obj instanceof Byte) || (obj instanceof Double) || (obj instanceof Short);
    }

    public static <T> T V(String str, Class<T> cls, Class... clsArr) {
        try {
            return (T) Code(str, cls, clsArr);
        } catch (JSONException | Exception e10) {
            ex.I(B, "toObject ".concat(e10.getClass().getSimpleName()));
            return null;
        }
    }

    public static String V(Object obj) {
        try {
            return Code(obj);
        } catch (JSONException unused) {
            ex.I(B, "toJson jsex");
            return "";
        }
    }

    private static String V(Object obj, boolean z10) throws IllegalAccessException {
        Field[] fieldArrCode = aq.Code(obj.getClass());
        if (fieldArrCode.length <= 0) {
            return "";
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append('{');
        int length = fieldArrCode.length;
        for (int i10 = 0; i10 < length; i10++) {
            Field fieldCode = aq.Code(fieldArrCode[i10], true);
            fieldArrCode[i10] = fieldCode;
            if (V(fieldCode)) {
                String strCode = Code(fieldArrCode[i10]);
                Object obj2 = fieldArrCode[i10].get(obj);
                String strI = (z10 && fieldArrCode[i10].isAnnotationPresent(com.huawei.openalliance.ad.annotations.a.class)) ? obj2 != null ? "\"******\"" : null : I(obj2, z10);
                if (strI != null) {
                    sb2.append('\"');
                    sb2.append(strCode);
                    sb2.append("\":");
                    sb2.append(strI);
                    if (i10 < length - 1) {
                        sb2.append(I);
                    }
                }
            }
        }
        Code(sb2);
        sb2.append('}');
        return sb2.toString();
    }

    private static List V(Class cls, Class cls2, Object obj) throws JSONException {
        List arrayList;
        if (cls2 == null) {
            cls2 = String.class;
        }
        if (!(obj instanceof JSONArray)) {
            throw Code("jsonobj is not JSONArray", new Object[0]);
        }
        if (cls == List.class) {
            arrayList = new ArrayList();
        } else {
            if (!List.class.isAssignableFrom(cls)) {
                throw Code("%s is not List type", cls);
            }
            try {
                arrayList = (List) cls.newInstance();
            } catch (IllegalAccessException unused) {
                throw Code("Fail to initiate %s", cls);
            } catch (InstantiationException unused2) {
                throw Code("Fail to initiate %s", cls);
            }
        }
        JSONArray jSONArray = (JSONArray) obj;
        int length = jSONArray.length();
        for (int i10 = 0; i10 < length; i10++) {
            Object objCode = Code(cls2, (Class) null, jSONArray.get(i10));
            if (objCode != null) {
                if (cls2.isAssignableFrom(objCode.getClass())) {
                    arrayList.add(objCode);
                } else {
                    ex.Z(B, "listFromJson error, memberC:" + cls2 + ", valueC:" + objCode.getClass());
                }
            }
        }
        return arrayList;
    }

    private static void V(Object obj, Field field, Object obj2) {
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
            ex.Z(B, "processValueError");
        }
    }

    private static boolean V(Class cls) {
        if (cls.isPrimitive()) {
            return true;
        }
        int length = V.length;
        for (int i10 = 0; i10 < length; i10++) {
            if (cls == V[i10]) {
                return true;
            }
        }
        return false;
    }

    private static boolean V(Field field) {
        if (field != null) {
            String name = field.getName();
            if (!Modifier.isStatic(field.getModifiers()) && name != null && !name.contains("$") && !field.isAnnotationPresent(com.huawei.openalliance.ad.annotations.d.class)) {
                return true;
            }
        }
        return false;
    }

    private static String Z(Object obj, boolean z10) {
        int length = Array.getLength(obj);
        if (length <= 0) {
            return "[]";
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append('[');
        for (int i10 = 0; i10 < length; i10++) {
            String strI = I(Array.get(obj, i10), z10);
            if (strI != null) {
                sb2.append(strI);
                sb2.append(I);
            }
        }
        Code(sb2);
        sb2.append(']');
        return sb2.toString();
    }
}
