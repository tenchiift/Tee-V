package ag;

import com.huawei.hms.framework.common.ContainerUtils;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class z<Key, Value> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile int f627a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile Object f628b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public HashMap f629c;

    public final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Key f630a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Value f631b;

        /* JADX WARN: Multi-variable type inference failed */
        public a(Object obj, Object obj2) {
            this.f630a = obj;
            this.f631b = obj2;
        }

        public final String toString() {
            return this.f630a + ContainerUtils.KEY_VALUE_DELIMITER + this.f631b;
        }
    }

    public z(int i10) {
        this.f628b = dc.v.f21756a;
    }

    public z(Map<Key, ? extends Value> map) {
        this(3);
        g(map);
    }

    public final synchronized void a() {
        if (this.f627a == 0) {
            return;
        }
        this.f628b = dc.v.f21756a;
        this.f629c = null;
        this.f627a = 0;
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.Map] */
    public final List<Value> b(pc.l<? super Value, Boolean> lVar) {
        ArrayList arrayList;
        if (this.f627a == 0) {
            return dc.u.f21755a;
        }
        ?? r10 = this.f628b;
        if (r10 != 0) {
            Collection collectionValues = r10.values();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : collectionValues) {
                if (((Boolean) lVar.invoke(obj)).booleanValue()) {
                    arrayList2.add(obj);
                }
            }
            return arrayList2;
        }
        synchronized (this) {
            Collection collectionValues2 = this.f629c.values();
            arrayList = new ArrayList();
            for (Object obj2 : collectionValues2) {
                if (((Boolean) lVar.invoke(obj2)).booleanValue()) {
                    arrayList.add(obj2);
                }
            }
        }
        return arrayList;
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.Map] */
    public final void c(pc.l<? super z<Key, Value>.a, cc.r> lVar) {
        if (this.f627a == 0) {
            return;
        }
        ?? r10 = this.f628b;
        if (r10 != 0) {
            for (Map.Entry entry : r10.entrySet()) {
                lVar.invoke(new a(entry.getKey(), entry.getValue()));
            }
            return;
        }
        synchronized (this) {
            try {
                for (Map.Entry entry2 : this.f629c.entrySet()) {
                    lVar.invoke(new a(entry2.getKey(), entry2.getValue()));
                }
                cc.r rVar = cc.r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.Map] */
    public final Value d(Key key) {
        Value value;
        if (this.f627a == 0) {
            return null;
        }
        ?? r10 = this.f628b;
        if (r10 != 0) {
            return (Value) r10.get(key);
        }
        synchronized (this) {
            value = (Value) this.f629c.get(key);
        }
        return value;
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.Map] */
    public final List<z<Key, Value>.a> e() {
        ArrayList arrayList;
        if (this.f627a == 0) {
            return dc.u.f21755a;
        }
        ?? r10 = this.f628b;
        if (r10 != 0) {
            Set<Map.Entry> setEntrySet = r10.entrySet();
            ArrayList arrayList2 = new ArrayList(dc.m.O(setEntrySet));
            for (Map.Entry entry : setEntrySet) {
                arrayList2.add(new a(entry.getKey(), entry.getValue()));
            }
            return arrayList2;
        }
        synchronized (this) {
            Set<Map.Entry> setEntrySet2 = this.f629c.entrySet();
            arrayList = new ArrayList(dc.m.O(setEntrySet2));
            for (Map.Entry entry2 : setEntrySet2) {
                arrayList.add(new a(entry2.getKey(), entry2.getValue()));
            }
        }
        return arrayList;
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.Object, java.util.Map] */
    public final synchronized Value f(Key key, pc.a<? extends Value> aVar) {
        HashMap map;
        try {
            ?? r10 = this.f628b;
            if (r10 == 0) {
                HashMap map2 = this.f629c;
                Value value = (Value) map2.get(key);
                if (value != null) {
                    return value;
                }
                Value value2 = (Value) aVar.invoke();
                map2.put(key, value2);
                this.f627a = map2.size();
                return value2;
            }
            Value value3 = (Value) r10.get(key);
            if (value3 != null) {
                return value3;
            }
            Value value4 = (Value) aVar.invoke();
            if (r10.isEmpty()) {
                map = new HashMap(4);
            } else {
                HashMap map3 = new HashMap(r10.size() + 1);
                map3.putAll(r10);
                map = map3;
            }
            map.put(key, value4);
            this.f627a = map.size();
            if (this.f627a > 16) {
                this.f629c = map;
                this.f628b = null;
            } else {
                this.f628b = map;
            }
            return value4;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.Map] */
    public final synchronized void g(Map<Key, ? extends Value> map) {
        try {
            if (map.isEmpty()) {
                return;
            }
            ?? r10 = this.f628b;
            if (r10 != 0) {
                HashMap map2 = new HashMap(r10.size() + map.size());
                map2.putAll(r10);
                map2.putAll(map);
                this.f627a = map2.size();
                if (this.f627a > 16) {
                    this.f629c = map2;
                    this.f628b = null;
                } else {
                    this.f628b = map2;
                }
            } else {
                HashMap map3 = this.f629c;
                for (Map.Entry<Key, ? extends Value> entry : map.entrySet()) {
                    map3.put(entry.getKey(), entry.getValue());
                }
                this.f627a = map3.size();
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.Map] */
    public final synchronized void h(ArrayList arrayList) {
        try {
            if (arrayList.isEmpty()) {
                return;
            }
            ?? r10 = this.f628b;
            int i10 = 0;
            if (r10 != 0) {
                HashMap map = new HashMap(r10.size());
                map.putAll(r10);
                int size = arrayList.size();
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    map.remove(obj);
                }
                this.f627a = map.size();
                this.f628b = map;
            } else {
                HashMap map2 = this.f629c;
                int size2 = arrayList.size();
                while (i10 < size2) {
                    Object obj2 = arrayList.get(i10);
                    i10++;
                    map2.remove(obj2);
                }
                this.f627a = map2.size();
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, java.util.Map] */
    public final synchronized void i(Key key, Value value) {
        HashMap map;
        if (value == null) {
            if (this.f627a == 0) {
                return;
            }
        }
        ?? r10 = this.f628b;
        if (r10 != 0) {
            if (r10.isEmpty()) {
                map = new HashMap(4);
            } else {
                HashMap map2 = new HashMap(r10.size() + 1);
                map2.putAll(r10);
                map = map2;
            }
            if (value == null) {
                map.remove(key);
            } else {
                map.put(key, value);
            }
            this.f627a = map.size();
            if (this.f627a > 16) {
                this.f629c = map;
                this.f628b = null;
            } else {
                this.f628b = map;
            }
        } else {
            HashMap map3 = this.f629c;
            if (value == null) {
                map3.remove(key);
            } else {
                map3.put(key, value);
            }
            this.f627a = map3.size();
        }
    }
}
