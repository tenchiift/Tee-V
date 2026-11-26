package com.huawei.openalliance.ad.ppskit.db.bean;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.text.TextUtils;
import androidx.appcompat.app.r;
import androidx.appcompat.widget.q;
import androidx.appcompat.widget.z;
import com.huawei.openalliance.ad.ppskit.annotations.b;
import com.huawei.openalliance.ad.ppskit.annotations.c;
import com.huawei.openalliance.ad.ppskit.annotations.e;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import com.huawei.openalliance.ad.ppskit.utils.cw;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    private static final boolean DEBUG = false;
    public static final String ID = "_id";
    public static final String TAG = "RecordBean";
    private static Map<Class, String> dbTypeMap;

    @e
    private byte[] key;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.db.bean.a$a, reason: collision with other inner class name */
    public interface InterfaceC0150a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final String f15248a = "TEXT";

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final String f15249b = "INTEGER";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final String f15250c = "REAL";
    }

    static {
        HashMap map = new HashMap(4);
        dbTypeMap = map;
        map.put(String.class, InterfaceC0150a.f15248a);
        dbTypeMap.put(Long.TYPE, InterfaceC0150a.f15249b);
        dbTypeMap.put(Integer.TYPE, InterfaceC0150a.f15249b);
        dbTypeMap.put(Float.TYPE, InterfaceC0150a.f15250c);
        dbTypeMap.put(EncryptionField.class, InterfaceC0150a.f15248a);
    }

    private String a(String str) {
        return str.endsWith("_") ? z.d(1, 0, str) : str;
    }

    private void a(String str, Field field) throws IllegalAccessException {
        Class<?> clsA;
        Type genericType = field.getGenericType();
        Class<?> cls = null;
        if (genericType instanceof ParameterizedType) {
            Type typeA = cs.a(0, (ParameterizedType) genericType);
            Class<?> clsA2 = cs.a(typeA);
            clsA = typeA instanceof ParameterizedType ? cs.a(cs.a(0, (ParameterizedType) typeA)) : null;
            cls = clsA2;
        } else {
            clsA = null;
        }
        if (cls != null) {
            EncryptionField encryptionField = new EncryptionField(cls, clsA);
            encryptionField.a(str);
            field.set(this, encryptionField);
        } else {
            lw.c(TAG, "Cannot find member class from " + field);
        }
    }

    private void a(String str, Field field, Class cls) {
        try {
            field.set(this, bq.a(str, cls, cs.a(field)));
        } catch (JSONException unused) {
        } catch (Exception unused2) {
            lw.c(TAG, "toBean - other field injection Exception");
        }
    }

    private boolean a(Field field) {
        return !b(field) || c(field);
    }

    private boolean b(Field field) {
        if (field != null) {
            String name = field.getName();
            if (!Modifier.isStatic(field.getModifiers()) && name != null && !name.contains("$") && !field.isAnnotationPresent(e.class)) {
                return true;
            }
        }
        return false;
    }

    private boolean c(Field field) {
        if (field != null) {
            String name = field.getName();
            if (!Modifier.isStatic(field.getModifiers()) && name != null && !name.contains("$") && field.isAnnotationPresent(c.class)) {
                return true;
            }
        }
        return false;
    }

    private String d(Field field) {
        b bVar = (b) field.getAnnotation(b.class);
        return (bVar == null || TextUtils.isEmpty(bVar.a())) ? a(field.getName()) : bVar.a();
    }

    public String A() {
        return "";
    }

    public String Y(String str) {
        Field[] fieldArrA = cs.a((Class) getClass());
        StringBuilder sbB = r.b("create table ", str, " ( _id INTEGER primary key autoincrement ");
        int length = fieldArrA.length;
        for (int i10 = 0; i10 < length; i10++) {
            Field fieldA = cs.a(fieldArrA[i10], true);
            fieldArrA[i10] = fieldA;
            if (!a(fieldA)) {
                String str2 = dbTypeMap.get(fieldArrA[i10].getType());
                if (str2 == null) {
                    str2 = InterfaceC0150a.f15248a;
                }
                String strD = d(fieldArrA[i10]);
                sbB.append(" , ");
                sbB.append(strD);
                sbB.append(' ');
                sbB.append(str2);
                if (A() != null && A().equals(strD)) {
                    sbB.append(" unique");
                }
            }
        }
        sbB.append(" ) ");
        return sbB.toString();
    }

    public ContentValues a(Context context) {
        String strB;
        Field[] fieldArrA = cs.a((Class) getClass());
        ContentValues contentValues = new ContentValues();
        int length = fieldArrA.length;
        for (int i10 = 0; i10 < length; i10++) {
            try {
                Field fieldA = cs.a(fieldArrA[i10], true);
                fieldArrA[i10] = fieldA;
                if (!a(fieldA)) {
                    Object obj = fieldArrA[i10].get(this);
                    String strD = d(fieldArrA[i10]);
                    if (obj instanceof String) {
                        strB = (String) obj;
                    } else if (obj instanceof Integer) {
                        contentValues.put(strD, (Integer) obj);
                    } else if (obj instanceof Long) {
                        contentValues.put(strD, (Long) obj);
                    } else if (obj instanceof Float) {
                        contentValues.put(strD, (Float) obj);
                    } else if (obj instanceof EncryptionField) {
                        EncryptionField encryptionField = (EncryptionField) obj;
                        if (this.key == null) {
                            this.key = cw.c(context);
                        }
                        strB = encryptionField.b(this.key);
                    } else {
                        strB = bq.b(obj);
                    }
                    contentValues.put(strD, strB);
                }
            } catch (IllegalAccessException unused) {
                lw.c(TAG, "toRecord IllegalAccessException");
            }
        }
        return contentValues;
    }

    public void a(Cursor cursor) {
        Field field;
        Object objValueOf;
        Field[] fieldArrA = cs.a((Class) getClass());
        int length = fieldArrA.length;
        for (int i10 = 0; i10 < length; i10++) {
            try {
                Field fieldA = cs.a(fieldArrA[i10], true);
                fieldArrA[i10] = fieldA;
                String name = fieldA.getName();
                if (!Modifier.isStatic(fieldArrA[i10].getModifiers()) && ID.equals(name)) {
                    int columnIndex = cursor.getColumnIndex(name);
                    if (columnIndex != -1) {
                        fieldArrA[i10].set(this, cursor.getString(columnIndex));
                    }
                } else if (b(fieldArrA[i10])) {
                    Class<?> type = fieldArrA[i10].getType();
                    int columnIndex2 = cursor.getColumnIndex(d(fieldArrA[i10]));
                    if (columnIndex2 != -1) {
                        if (String.class == type) {
                            field = fieldArrA[i10];
                            objValueOf = cursor.getString(columnIndex2);
                        } else if (Integer.TYPE == type) {
                            field = fieldArrA[i10];
                            objValueOf = Integer.valueOf(cursor.getInt(columnIndex2));
                        } else if (Long.TYPE == type) {
                            field = fieldArrA[i10];
                            objValueOf = Long.valueOf(cursor.getLong(columnIndex2));
                        } else if (Float.TYPE == type) {
                            field = fieldArrA[i10];
                            objValueOf = Float.valueOf(cursor.getFloat(columnIndex2));
                        } else if (EncryptionField.class == type) {
                            a(cursor.getString(columnIndex2), fieldArrA[i10]);
                        } else {
                            a(cursor.getString(columnIndex2), fieldArrA[i10], type);
                        }
                        field.set(this, objValueOf);
                    }
                }
            } catch (Throwable th2) {
                q.e("toBean ", TAG, th2);
            }
        }
    }

    public void a(byte[] bArr) {
        if (bArr == null) {
            this.key = null;
            return;
        }
        byte[] bArr2 = new byte[bArr.length];
        System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
        this.key = bArr2;
    }

    public byte[] bm() {
        return this.key;
    }

    public List<String> bn() {
        Field[] fieldArrA = cs.a((Class) getClass());
        ArrayList arrayList = new ArrayList();
        int length = fieldArrA.length;
        for (int i10 = 0; i10 < length; i10++) {
            Field fieldA = cs.a(fieldArrA[i10], true);
            fieldArrA[i10] = fieldA;
            if (!a(fieldA)) {
                arrayList.add(d(fieldArrA[i10]));
            }
        }
        return arrayList;
    }

    public String bo() {
        return Y(bp());
    }

    public String bp() {
        return getClass().getSimpleName();
    }
}
