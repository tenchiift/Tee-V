package v;

import com.applovin.impl.sdk.utils.JsonUtils;
import java.util.Arrays;
import java.util.ConcurrentModificationException;
import java.util.Map;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int[] f34881a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object[] f34882b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f34883c;

    public g() {
        this(0);
    }

    public g(int i10) {
        this.f34881a = i10 == 0 ? w.a.f36036a : new int[i10];
        this.f34882b = i10 == 0 ? w.a.f36037b : new Object[i10 << 1];
    }

    public final int a(V v3) {
        int i10 = this.f34883c * 2;
        Object[] objArr = this.f34882b;
        if (v3 == 0) {
            for (int i11 = 1; i11 < i10; i11 += 2) {
                if (objArr[i11] == null) {
                    return i11 >> 1;
                }
            }
            return -1;
        }
        for (int i12 = 1; i12 < i10; i12 += 2) {
            if (v3.equals(objArr[i12])) {
                return i12 >> 1;
            }
        }
        return -1;
    }

    public final void b(int i10) {
        int i11 = this.f34883c;
        int[] iArr = this.f34881a;
        if (iArr.length < i10) {
            this.f34881a = Arrays.copyOf(iArr, i10);
            this.f34882b = Arrays.copyOf(this.f34882b, i10 * 2);
        }
        if (this.f34883c != i11) {
            throw new ConcurrentModificationException();
        }
    }

    public final int c(int i10, Object obj) {
        int i11 = this.f34883c;
        if (i11 == 0) {
            return -1;
        }
        int iA = w.a.a(this.f34881a, i11, i10);
        if (iA < 0 || l.a(obj, this.f34882b[iA << 1])) {
            return iA;
        }
        int i12 = iA + 1;
        while (i12 < i11 && this.f34881a[i12] == i10) {
            if (l.a(obj, this.f34882b[i12 << 1])) {
                return i12;
            }
            i12++;
        }
        for (int i13 = iA - 1; i13 >= 0 && this.f34881a[i13] == i10; i13--) {
            if (l.a(obj, this.f34882b[i13 << 1])) {
                return i13;
            }
        }
        return ~i12;
    }

    public final void clear() {
        if (this.f34883c > 0) {
            this.f34881a = w.a.f36036a;
            this.f34882b = w.a.f36037b;
            this.f34883c = 0;
        }
        if (this.f34883c > 0) {
            throw new ConcurrentModificationException();
        }
    }

    public boolean containsKey(K k10) {
        return d(k10) >= 0;
    }

    public boolean containsValue(V v3) {
        return a(v3) >= 0;
    }

    public final int d(K k10) {
        return k10 == 0 ? e() : c(k10.hashCode(), k10);
    }

    public final int e() {
        int i10 = this.f34883c;
        if (i10 == 0) {
            return -1;
        }
        int iA = w.a.a(this.f34881a, i10, 0);
        if (iA < 0 || this.f34882b[iA << 1] == null) {
            return iA;
        }
        int i11 = iA + 1;
        while (i11 < i10 && this.f34881a[i11] == 0) {
            if (this.f34882b[i11 << 1] == null) {
                return i11;
            }
            i11++;
        }
        for (int i12 = iA - 1; i12 >= 0 && this.f34881a[i12] == 0; i12--) {
            if (this.f34882b[i12 << 1] == null) {
                return i12;
            }
        }
        return ~i11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        try {
            if (obj instanceof g) {
                int i10 = this.f34883c;
                if (i10 != ((g) obj).f34883c) {
                    return false;
                }
                g gVar = (g) obj;
                for (int i11 = 0; i11 < i10; i11++) {
                    Object objF = f(i11);
                    Object objI = i(i11);
                    Object obj2 = gVar.get(objF);
                    if (objI == null) {
                        if (obj2 != null || !gVar.containsKey(objF)) {
                            return false;
                        }
                    } else if (!objI.equals(obj2)) {
                        return false;
                    }
                }
                return true;
            }
            if (!(obj instanceof Map) || this.f34883c != ((Map) obj).size()) {
                return false;
            }
            int i12 = this.f34883c;
            for (int i13 = 0; i13 < i12; i13++) {
                Object objF2 = f(i13);
                Object objI2 = i(i13);
                Object obj3 = ((Map) obj).get(objF2);
                if (objI2 == null) {
                    if (obj3 != null || !((Map) obj).containsKey(objF2)) {
                        return false;
                    }
                } else if (!objI2.equals(obj3)) {
                    return false;
                }
            }
            return true;
        } catch (ClassCastException | NullPointerException unused) {
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final K f(int i10) {
        boolean z10 = false;
        if (i10 >= 0 && i10 < this.f34883c) {
            z10 = true;
        }
        if (z10) {
            return this.f34882b[i10 << 1];
        }
        jd.a.h("Expected index to be within 0..size()-1, but was " + i10);
        throw null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final V g(int i10) {
        int i11;
        if (i10 < 0 || i10 >= (i11 = this.f34883c)) {
            jd.a.h("Expected index to be within 0..size()-1, but was " + i10);
            throw null;
        }
        Object[] objArr = this.f34882b;
        int i12 = i10 << 1;
        V v3 = objArr[i12 + 1];
        if (i11 <= 1) {
            clear();
            return v3;
        }
        int i13 = i11 - 1;
        int[] iArr = this.f34881a;
        if (iArr.length <= 8 || i11 >= iArr.length / 3) {
            if (i10 < i13) {
                int i14 = i10 + 1;
                a8.d.a(i10, i14, i11, iArr, iArr);
                Object[] objArr2 = this.f34882b;
                a8.d.b(i12, i14 << 1, i11 << 1, objArr2, objArr2);
            }
            Object[] objArr3 = this.f34882b;
            int i15 = i13 << 1;
            objArr3[i15] = null;
            objArr3[i15 + 1] = null;
        } else {
            int i16 = i11 > 8 ? i11 + (i11 >> 1) : 8;
            this.f34881a = Arrays.copyOf(iArr, i16);
            this.f34882b = Arrays.copyOf(this.f34882b, i16 << 1);
            if (i11 != this.f34883c) {
                throw new ConcurrentModificationException();
            }
            if (i10 > 0) {
                a8.d.a(0, 0, i10, iArr, this.f34881a);
                a8.d.b(0, 0, i12, objArr, this.f34882b);
            }
            if (i10 < i13) {
                int i17 = i10 + 1;
                a8.d.a(i10, i17, i11, iArr, this.f34881a);
                a8.d.b(i12, i17 << 1, i11 << 1, objArr, this.f34882b);
            }
        }
        if (i11 != this.f34883c) {
            throw new ConcurrentModificationException();
        }
        this.f34883c = i13;
        return v3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public V get(K k10) {
        int iD = d(k10);
        if (iD >= 0) {
            return this.f34882b[(iD << 1) + 1];
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final V getOrDefault(Object obj, V v3) {
        int iD = d(obj);
        return iD >= 0 ? this.f34882b[(iD << 1) + 1] : v3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final V h(int i10, V v3) {
        boolean z10 = false;
        if (i10 >= 0 && i10 < this.f34883c) {
            z10 = true;
        }
        if (!z10) {
            jd.a.h("Expected index to be within 0..size()-1, but was " + i10);
            throw null;
        }
        int i11 = (i10 << 1) + 1;
        Object[] objArr = this.f34882b;
        V v8 = objArr[i11];
        objArr[i11] = v3;
        return v8;
    }

    public final int hashCode() {
        int[] iArr = this.f34881a;
        Object[] objArr = this.f34882b;
        int i10 = this.f34883c;
        int i11 = 1;
        int i12 = 0;
        int iHashCode = 0;
        while (i12 < i10) {
            Object obj = objArr[i11];
            iHashCode += (obj != null ? obj.hashCode() : 0) ^ iArr[i12];
            i12++;
            i11 += 2;
        }
        return iHashCode;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final V i(int i10) {
        boolean z10 = false;
        if (i10 >= 0 && i10 < this.f34883c) {
            z10 = true;
        }
        if (z10) {
            return this.f34882b[(i10 << 1) + 1];
        }
        jd.a.h("Expected index to be within 0..size()-1, but was " + i10);
        throw null;
    }

    public final boolean isEmpty() {
        return this.f34883c <= 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final V put(K k10, V v3) {
        int i10 = this.f34883c;
        int iHashCode = k10 != 0 ? k10.hashCode() : 0;
        int iC = k10 != 0 ? c(iHashCode, k10) : e();
        if (iC >= 0) {
            int i11 = (iC << 1) + 1;
            Object[] objArr = this.f34882b;
            V v8 = objArr[i11];
            objArr[i11] = v3;
            return v8;
        }
        int i12 = ~iC;
        int[] iArr = this.f34881a;
        if (i10 >= iArr.length) {
            int i13 = 8;
            if (i10 >= 8) {
                i13 = (i10 >> 1) + i10;
            } else if (i10 < 4) {
                i13 = 4;
            }
            this.f34881a = Arrays.copyOf(iArr, i13);
            this.f34882b = Arrays.copyOf(this.f34882b, i13 << 1);
            if (i10 != this.f34883c) {
                throw new ConcurrentModificationException();
            }
        }
        if (i12 < i10) {
            int[] iArr2 = this.f34881a;
            int i14 = i12 + 1;
            a8.d.a(i14, i12, i10, iArr2, iArr2);
            Object[] objArr2 = this.f34882b;
            a8.d.b(i14 << 1, i12 << 1, this.f34883c << 1, objArr2, objArr2);
        }
        int i15 = this.f34883c;
        if (i10 == i15) {
            int[] iArr3 = this.f34881a;
            if (i12 < iArr3.length) {
                iArr3[i12] = iHashCode;
                Object[] objArr3 = this.f34882b;
                int i16 = i12 << 1;
                objArr3[i16] = k10;
                objArr3[i16 + 1] = v3;
                this.f34883c = i15 + 1;
                return null;
            }
        }
        throw new ConcurrentModificationException();
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [V, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v1, types: [V, java.lang.Object] */
    public final V putIfAbsent(K k10, V v3) {
        ?? r10 = get(k10);
        return r10 == 0 ? put(k10, v3) : r10;
    }

    /* JADX WARN: Type inference failed for: r1v3, types: [V, java.lang.Object] */
    public V remove(K k10) {
        int iD = d(k10);
        if (iD >= 0) {
            return g(iD);
        }
        return null;
    }

    public final boolean remove(K k10, V v3) {
        int iD = d(k10);
        if (iD < 0 || !l.a(v3, i(iD))) {
            return false;
        }
        g(iD);
        return true;
    }

    /* JADX WARN: Type inference failed for: r1v3, types: [V, java.lang.Object] */
    public final V replace(K k10, V v3) {
        int iD = d(k10);
        if (iD >= 0) {
            return h(iD, v3);
        }
        return null;
    }

    public final boolean replace(K k10, V v3, V v8) {
        int iD = d(k10);
        if (iD < 0 || !l.a(v3, i(iD))) {
            return false;
        }
        h(iD, v8);
        return true;
    }

    public final int size() {
        return this.f34883c;
    }

    public final String toString() {
        if (isEmpty()) {
            return JsonUtils.EMPTY_JSON;
        }
        StringBuilder sb2 = new StringBuilder(this.f34883c * 28);
        sb2.append('{');
        int i10 = this.f34883c;
        for (int i11 = 0; i11 < i10; i11++) {
            if (i11 > 0) {
                sb2.append(", ");
            }
            Object objF = f(i11);
            if (objF != sb2) {
                sb2.append(objF);
            } else {
                sb2.append("(this Map)");
            }
            sb2.append('=');
            Object objI = i(i11);
            if (objI != sb2) {
                sb2.append(objI);
            } else {
                sb2.append("(this Map)");
            }
        }
        sb2.append('}');
        return sb2.toString();
    }
}
