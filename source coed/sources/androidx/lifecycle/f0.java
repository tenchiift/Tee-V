package androidx.lifecycle;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcelable;
import android.util.Size;
import android.util.SizeF;
import android.util.SparseArray;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class f0 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Class<? extends Object>[] f2934f = {Boolean.TYPE, boolean[].class, Double.TYPE, double[].class, Integer.TYPE, int[].class, Long.TYPE, long[].class, String.class, String[].class, Binder.class, Bundle.class, Byte.TYPE, byte[].class, Character.TYPE, char[].class, CharSequence.class, CharSequence[].class, ArrayList.class, Float.TYPE, float[].class, Parcelable.class, Parcelable[].class, Serializable.class, Short.TYPE, short[].class, SparseArray.class, Size.class, SizeF.class};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap f2935a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedHashMap f2936b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LinkedHashMap f2937c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedHashMap f2938d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final y1.c.b f2939e;

    public static final class a {
        public static f0 a(Bundle bundle, Bundle bundle2) {
            if (bundle == null) {
                if (bundle2 == null) {
                    return new f0();
                }
                HashMap map = new HashMap();
                for (String str : bundle2.keySet()) {
                    map.put(str, bundle2.get(str));
                }
                return new f0(map);
            }
            bundle.setClassLoader(f0.class.getClassLoader());
            ArrayList parcelableArrayList = bundle.getParcelableArrayList("keys");
            ArrayList parcelableArrayList2 = bundle.getParcelableArrayList("values");
            if (parcelableArrayList == null || parcelableArrayList2 == null || parcelableArrayList.size() != parcelableArrayList2.size()) {
                throw new IllegalStateException("Invalid bundle passed as restored state");
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            int size = parcelableArrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                linkedHashMap.put((String) parcelableArrayList.get(i10), parcelableArrayList2.get(i10));
            }
            return new f0(linkedHashMap);
        }
    }

    public f0() {
        this.f2935a = new LinkedHashMap();
        this.f2936b = new LinkedHashMap();
        this.f2937c = new LinkedHashMap();
        this.f2938d = new LinkedHashMap();
        this.f2939e = new y1.c.b() { // from class: androidx.lifecycle.e0
            @Override // y1.c.b
            public final Bundle a() {
                return f0.a(this.f2933a);
            }
        };
    }

    public f0(HashMap map) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        this.f2935a = linkedHashMap;
        this.f2936b = new LinkedHashMap();
        this.f2937c = new LinkedHashMap();
        this.f2938d = new LinkedHashMap();
        this.f2939e = new y1.c.b() { // from class: androidx.lifecycle.e0
            @Override // y1.c.b
            public final Bundle a() {
                return f0.a(this.f2933a);
            }
        };
        linkedHashMap.putAll(map);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static Bundle a(f0 f0Var) {
        LinkedHashMap linkedHashMap = f0Var.f2936b;
        LinkedHashMap linkedHashMap2 = f0Var.f2935a;
        Iterator it = dc.b0.o(linkedHashMap).entrySet().iterator();
        while (true) {
            int i10 = 0;
            if (it.hasNext()) {
                Map.Entry entry = (Map.Entry) it.next();
                String str = (String) entry.getKey();
                Bundle bundleA = ((y1.c.b) entry.getValue()).a();
                if (bundleA != null) {
                    while (true) {
                        if (i10 >= 29) {
                            throw new IllegalArgumentException("Can't put value with type " + bundleA.getClass() + " into saved state");
                        }
                        if (f2934f[i10].isInstance(bundleA)) {
                            break;
                        }
                        i10++;
                    }
                }
                Object obj = f0Var.f2937c.get(str);
                x xVar = obj instanceof x ? (x) obj : null;
                if (xVar != null) {
                    xVar.i(bundleA);
                } else {
                    linkedHashMap2.put(str, bundleA);
                }
                cd.g0 g0Var = (cd.g0) f0Var.f2938d.get(str);
                if (g0Var != null) {
                    g0Var.setValue(bundleA);
                }
            } else {
                Set<String> setKeySet = linkedHashMap2.keySet();
                ArrayList arrayList = new ArrayList(setKeySet.size());
                ArrayList arrayList2 = new ArrayList(arrayList.size());
                for (String str2 : setKeySet) {
                    arrayList.add(str2);
                    arrayList2.add(linkedHashMap2.get(str2));
                }
                cc.j[] jVarArr = {new cc.j("keys", arrayList), new cc.j("values", arrayList2)};
                Bundle bundle = new Bundle(2);
                while (true) {
                    if (i10 >= 2) {
                        return bundle;
                    }
                    cc.j jVar = jVarArr[i10];
                    String str3 = (String) jVar.f5588a;
                    B b10 = jVar.f5589b;
                    if (b10 == 0) {
                        bundle.putString(str3, null);
                    } else if (b10 instanceof Boolean) {
                        bundle.putBoolean(str3, ((Boolean) b10).booleanValue());
                    } else if (b10 instanceof Byte) {
                        bundle.putByte(str3, ((Number) b10).byteValue());
                    } else if (b10 instanceof Character) {
                        bundle.putChar(str3, ((Character) b10).charValue());
                    } else if (b10 instanceof Double) {
                        bundle.putDouble(str3, ((Number) b10).doubleValue());
                    } else if (b10 instanceof Float) {
                        bundle.putFloat(str3, ((Number) b10).floatValue());
                    } else if (b10 instanceof Integer) {
                        bundle.putInt(str3, ((Number) b10).intValue());
                    } else if (b10 instanceof Long) {
                        bundle.putLong(str3, ((Number) b10).longValue());
                    } else if (b10 instanceof Short) {
                        bundle.putShort(str3, ((Number) b10).shortValue());
                    } else if (b10 instanceof Bundle) {
                        bundle.putBundle(str3, (Bundle) b10);
                    } else if (b10 instanceof CharSequence) {
                        bundle.putCharSequence(str3, (CharSequence) b10);
                    } else if (b10 instanceof Parcelable) {
                        bundle.putParcelable(str3, (Parcelable) b10);
                    } else if (b10 instanceof boolean[]) {
                        bundle.putBooleanArray(str3, (boolean[]) b10);
                    } else if (b10 instanceof byte[]) {
                        bundle.putByteArray(str3, (byte[]) b10);
                    } else if (b10 instanceof char[]) {
                        bundle.putCharArray(str3, (char[]) b10);
                    } else if (b10 instanceof double[]) {
                        bundle.putDoubleArray(str3, (double[]) b10);
                    } else if (b10 instanceof float[]) {
                        bundle.putFloatArray(str3, (float[]) b10);
                    } else if (b10 instanceof int[]) {
                        bundle.putIntArray(str3, (int[]) b10);
                    } else if (b10 instanceof long[]) {
                        bundle.putLongArray(str3, (long[]) b10);
                    } else if (b10 instanceof short[]) {
                        bundle.putShortArray(str3, (short[]) b10);
                    } else if (b10 instanceof Object[]) {
                        Class<?> componentType = b10.getClass().getComponentType();
                        if (Parcelable.class.isAssignableFrom(componentType)) {
                            bundle.putParcelableArray(str3, (Parcelable[]) b10);
                        } else if (String.class.isAssignableFrom(componentType)) {
                            bundle.putStringArray(str3, (String[]) b10);
                        } else if (CharSequence.class.isAssignableFrom(componentType)) {
                            bundle.putCharSequenceArray(str3, (CharSequence[]) b10);
                        } else {
                            if (!Serializable.class.isAssignableFrom(componentType)) {
                                throw new IllegalArgumentException("Illegal value array type " + componentType.getCanonicalName() + " for key \"" + str3 + '\"');
                            }
                            bundle.putSerializable(str3, (Serializable) b10);
                        }
                    } else if (b10 instanceof Serializable) {
                        bundle.putSerializable(str3, (Serializable) b10);
                    } else if (b10 instanceof IBinder) {
                        bundle.putBinder(str3, (IBinder) b10);
                    } else if (b10 instanceof Size) {
                        bundle.putSize(str3, (Size) b10);
                    } else {
                        if (!(b10 instanceof SizeF)) {
                            throw new IllegalArgumentException("Illegal value type " + b10.getClass().getCanonicalName() + " for key \"" + str3 + '\"');
                        }
                        bundle.putSizeF(str3, (SizeF) b10);
                    }
                    i10++;
                }
            }
        }
    }
}
