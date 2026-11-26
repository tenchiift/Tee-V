package v9;

import android.util.Base64;
import android.util.JsonWriter;
import java.io.BufferedWriter;
import java.io.IOException;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import u9.f;
import u9.g;

/* JADX INFO: loaded from: classes.dex */
public final class e implements u9.e, g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f35360a = true;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final JsonWriter f35361b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map<Class<?>, u9.d<?>> f35362c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Map<Class<?>, f<?>> f35363d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final u9.d<Object> f35364e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f35365f;

    public e(BufferedWriter bufferedWriter, HashMap map, HashMap map2, a aVar, boolean z10) {
        this.f35361b = new JsonWriter(bufferedWriter);
        this.f35362c = map;
        this.f35363d = map2;
        this.f35364e = aVar;
        this.f35365f = z10;
    }

    @Override // u9.g
    public final e a(String str) throws IOException {
        g();
        this.f35361b.value(str);
        return this;
    }

    @Override // u9.e
    public final e b(u9.c cVar, long j) throws IOException {
        String str = cVar.f34721a;
        g();
        JsonWriter jsonWriter = this.f35361b;
        jsonWriter.name(str);
        g();
        jsonWriter.value(j);
        return this;
    }

    @Override // u9.e
    public final e c(u9.c cVar, Object obj) throws IOException {
        f(obj, cVar.f34721a);
        return this;
    }

    @Override // u9.g
    public final e d(boolean z10) throws IOException {
        g();
        this.f35361b.value(z10);
        return this;
    }

    public final e e(Object obj) throws IOException {
        JsonWriter jsonWriter = this.f35361b;
        if (obj == null) {
            jsonWriter.nullValue();
            return this;
        }
        if (obj instanceof Number) {
            jsonWriter.value((Number) obj);
            return this;
        }
        int i10 = 0;
        if (!obj.getClass().isArray()) {
            if (obj instanceof Collection) {
                jsonWriter.beginArray();
                Iterator it = ((Collection) obj).iterator();
                while (it.hasNext()) {
                    e(it.next());
                }
                jsonWriter.endArray();
                return this;
            }
            if (obj instanceof Map) {
                jsonWriter.beginObject();
                for (Map.Entry entry : ((Map) obj).entrySet()) {
                    Object key = entry.getKey();
                    try {
                        f(entry.getValue(), (String) key);
                    } catch (ClassCastException e10) {
                        throw new u9.b(String.format("Only String keys are currently supported in maps, got %s of type %s instead.", key, key.getClass()), e10);
                    }
                }
                jsonWriter.endObject();
                return this;
            }
            u9.d<?> dVar = this.f35362c.get(obj.getClass());
            if (dVar != null) {
                jsonWriter.beginObject();
                dVar.a(obj, this);
                jsonWriter.endObject();
                return this;
            }
            f<?> fVar = this.f35363d.get(obj.getClass());
            if (fVar != null) {
                fVar.a(obj, this);
                return this;
            }
            if (obj instanceof Enum) {
                String strName = ((Enum) obj).name();
                g();
                jsonWriter.value(strName);
                return this;
            }
            jsonWriter.beginObject();
            this.f35364e.a(obj, this);
            jsonWriter.endObject();
            return this;
        }
        if (obj instanceof byte[]) {
            g();
            jsonWriter.value(Base64.encodeToString((byte[]) obj, 2));
            return this;
        }
        jsonWriter.beginArray();
        if (obj instanceof int[]) {
            int[] iArr = (int[]) obj;
            int length = iArr.length;
            while (i10 < length) {
                jsonWriter.value(iArr[i10]);
                i10++;
            }
        } else if (obj instanceof long[]) {
            long[] jArr = (long[]) obj;
            int length2 = jArr.length;
            while (i10 < length2) {
                long j = jArr[i10];
                g();
                jsonWriter.value(j);
                i10++;
            }
        } else if (obj instanceof double[]) {
            double[] dArr = (double[]) obj;
            int length3 = dArr.length;
            while (i10 < length3) {
                jsonWriter.value(dArr[i10]);
                i10++;
            }
        } else if (obj instanceof boolean[]) {
            boolean[] zArr = (boolean[]) obj;
            int length4 = zArr.length;
            while (i10 < length4) {
                jsonWriter.value(zArr[i10]);
                i10++;
            }
        } else if (obj instanceof Number[]) {
            Number[] numberArr = (Number[]) obj;
            int length5 = numberArr.length;
            while (i10 < length5) {
                e(numberArr[i10]);
                i10++;
            }
        } else {
            Object[] objArr = (Object[]) obj;
            int length6 = objArr.length;
            while (i10 < length6) {
                e(objArr[i10]);
                i10++;
            }
        }
        jsonWriter.endArray();
        return this;
    }

    public final e f(Object obj, String str) throws IOException {
        boolean z10 = this.f35365f;
        JsonWriter jsonWriter = this.f35361b;
        if (z10) {
            if (obj == null) {
                return this;
            }
            g();
            jsonWriter.name(str);
            e(obj);
            return this;
        }
        g();
        jsonWriter.name(str);
        if (obj == null) {
            jsonWriter.nullValue();
            return this;
        }
        e(obj);
        return this;
    }

    public final void g() throws IOException {
        if (!this.f35360a) {
            throw new IllegalStateException("Parent context used since this context was created. Cannot use this context anymore.");
        }
    }
}
