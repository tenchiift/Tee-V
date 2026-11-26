package q9;

import com.huawei.hms.framework.common.ContainerUtils;
import java.util.AbstractMap;
import java.util.Arrays;
import java.util.Map;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public final class m0<K, V> extends t<K, V> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final m0 f31547g = new m0(null, new Object[0], 0);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final transient int[] f31548d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final transient Object[] f31549e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final transient int f31550f;

    public static class a<K, V> extends v<Map.Entry<K, V>> {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final transient m0 f31551d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final transient Object[] f31552e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final transient int f31553f;

        /* JADX INFO: renamed from: q9.m0$a$a, reason: collision with other inner class name */
        public class C0314a extends r<Map.Entry<K, V>> {
            public C0314a() {
            }

            @Override // q9.p
            public final boolean E() {
                return true;
            }

            @Override // java.util.List
            public final Object get(int i10) {
                a aVar = a.this;
                p9.g.b(i10, aVar.f31553f);
                Object[] objArr = aVar.f31552e;
                int i11 = i10 * 2;
                return new AbstractMap.SimpleImmutableEntry(objArr[i11], objArr[i11 + 1]);
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
            public final int size() {
                return a.this.f31553f;
            }
        }

        public a(m0 m0Var, Object[] objArr, int i10) {
            this.f31551d = m0Var;
            this.f31552e = objArr;
            this.f31553f = i10;
        }

        @Override // q9.p
        public final boolean E() {
            return true;
        }

        @Override // q9.p
        /* JADX INFO: renamed from: F */
        public final v0<Map.Entry<K, V>> iterator() {
            return u().listIterator(0);
        }

        @Override // q9.v
        public final r<Map.Entry<K, V>> K() {
            return new C0314a();
        }

        @Override // q9.p, java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean contains(Object obj) {
            if (!(obj instanceof Map.Entry)) {
                return false;
            }
            Map.Entry entry = (Map.Entry) obj;
            Object key = entry.getKey();
            Object value = entry.getValue();
            return value != null && value.equals(this.f31551d.get(key));
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final int size() {
            return this.f31553f;
        }

        @Override // q9.p
        public final int v(int i10, Object[] objArr) {
            return u().v(i10, objArr);
        }
    }

    public static final class b<K> extends v<K> {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final transient m0 f31555d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final transient c f31556e;

        public b(m0 m0Var, c cVar) {
            this.f31555d = m0Var;
            this.f31556e = cVar;
        }

        @Override // q9.p
        public final boolean E() {
            return true;
        }

        @Override // q9.p
        /* JADX INFO: renamed from: F */
        public final v0<K> iterator() {
            return this.f31556e.listIterator(0);
        }

        @Override // q9.p, java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final boolean contains(@NullableDecl Object obj) {
            return this.f31555d.get(obj) != null;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public final int size() {
            return this.f31555d.f31550f;
        }

        @Override // q9.v, q9.p
        public final r<K> u() {
            return this.f31556e;
        }

        @Override // q9.p
        public final int v(int i10, Object[] objArr) {
            return this.f31556e.v(i10, objArr);
        }
    }

    public static final class c extends r<Object> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final transient Object[] f31557c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final transient int f31558d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final transient int f31559e;

        public c(Object[] objArr, int i10, int i11) {
            this.f31557c = objArr;
            this.f31558d = i10;
            this.f31559e = i11;
        }

        @Override // q9.p
        public final boolean E() {
            return true;
        }

        @Override // java.util.List
        public final Object get(int i10) {
            p9.g.b(i10, this.f31559e);
            return this.f31557c[(i10 * 2) + this.f31558d];
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public final int size() {
            return this.f31559e;
        }
    }

    public m0(int[] iArr, Object[] objArr, int i10) {
        this.f31548d = iArr;
        this.f31549e = objArr;
        this.f31550f = i10;
    }

    public static <K, V> m0<K, V> r(int i10, Object[] objArr) {
        int i11;
        if (i10 == 0) {
            return f31547g;
        }
        int[] iArr = null;
        if (i10 == 1) {
            a4.b.f(objArr[0], objArr[1]);
            return new m0<>(null, objArr, 1);
        }
        p9.g.c(i10, objArr.length >> 1);
        int iG = v.G(i10);
        if (i10 == 1) {
            a4.b.f(objArr[0], objArr[1]);
        } else {
            int i12 = iG - 1;
            int[] iArr2 = new int[iG];
            Arrays.fill(iArr2, -1);
            for (int i13 = 0; i13 < i10; i13++) {
                int i14 = i13 * 2;
                Object obj = objArr[i14];
                Object obj2 = objArr[i14 + 1];
                a4.b.f(obj, obj2);
                int iP = a4.c.p(obj.hashCode());
                while (true) {
                    i11 = iP & i12;
                    int i15 = iArr2[i11];
                    if (i15 == -1) {
                        break;
                    }
                    if (objArr[i15].equals(obj)) {
                        throw new IllegalArgumentException("Multiple entries with same key: " + obj + ContainerUtils.KEY_VALUE_DELIMITER + obj2 + " and " + objArr[i15] + ContainerUtils.KEY_VALUE_DELIMITER + objArr[i15 ^ 1]);
                    }
                    iP = i11 + 1;
                }
                iArr2[i11] = i14;
            }
            iArr = iArr2;
        }
        return new m0<>(iArr, objArr, i10);
    }

    @Override // q9.t, java.util.Map
    @NullableDecl
    public final V get(@NullableDecl Object obj) {
        if (obj == null) {
            return null;
        }
        Object[] objArr = this.f31549e;
        if (this.f31550f == 1) {
            if (objArr[0].equals(obj)) {
                return (V) objArr[1];
            }
            return null;
        }
        int[] iArr = this.f31548d;
        if (iArr == null) {
            return null;
        }
        int length = iArr.length - 1;
        int iP = a4.c.p(obj.hashCode());
        while (true) {
            int i10 = iP & length;
            int i11 = iArr[i10];
            if (i11 == -1) {
                return null;
            }
            if (objArr[i11].equals(obj)) {
                return (V) objArr[i11 ^ 1];
            }
            iP = i10 + 1;
        }
    }

    @Override // q9.t
    public final a k() {
        return new a(this, this.f31549e, this.f31550f);
    }

    @Override // q9.t
    public final b p() {
        return new b(this, new c(this.f31549e, 0, this.f31550f));
    }

    @Override // q9.t
    public final c q() {
        return new c(this.f31549e, 1, this.f31550f);
    }

    @Override // java.util.Map
    public final int size() {
        return this.f31550f;
    }
}
