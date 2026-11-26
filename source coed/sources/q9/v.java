package q9;

import com.google.j2objc.annotations.RetainedWith;
import java.util.Arrays;
import java.util.Set;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public abstract class v extends p implements Set {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f31598c = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @RetainedWith
    @NullableDecl
    public transient r<E> f31599b;

    public static int G(int i10) {
        int iMax = Math.max(i10, 2);
        if (iMax >= 751619276) {
            if (iMax < 1073741824) {
                return 1073741824;
            }
            throw new IllegalArgumentException("collection too large");
        }
        int iHighestOneBit = Integer.highestOneBit(iMax - 1) << 1;
        while (((double) iHighestOneBit) * 0.7d < iMax) {
            iHighestOneBit <<= 1;
        }
        return iHighestOneBit;
    }

    public static <E> v<E> H(int i10, Object... objArr) {
        if (i10 == 0) {
            return n0.f31564i;
        }
        if (i10 == 1) {
            return new t0(objArr[0]);
        }
        int iG = G(i10);
        Object[] objArr2 = new Object[iG];
        int i11 = iG - 1;
        int i12 = 0;
        int i13 = 0;
        for (int i14 = 0; i14 < i10; i14++) {
            Object obj = objArr[i14];
            if (obj == null) {
                throw new NullPointerException(androidx.appcompat.view.menu.r.f(i14, "at index "));
            }
            int iHashCode = obj.hashCode();
            int iP = a4.c.p(iHashCode);
            while (true) {
                int i15 = iP & i11;
                Object obj2 = objArr2[i15];
                if (obj2 == null) {
                    objArr[i13] = obj;
                    objArr2[i15] = obj;
                    i12 += iHashCode;
                    i13++;
                    break;
                }
                if (obj2.equals(obj)) {
                    break;
                }
                iP++;
            }
        }
        Arrays.fill(objArr, i13, i10, (Object) null);
        if (i13 == 1) {
            return new t0(objArr[0], i12);
        }
        if (G(i13) < iG / 2) {
            return H(i13, objArr);
        }
        int length = objArr.length;
        if (i13 < (length >> 1) + (length >> 2)) {
            objArr = Arrays.copyOf(objArr, i13);
        }
        return new n0(i12, i11, i13, objArr, objArr2);
    }

    public r<E> K() {
        Object[] array = toArray(p.f31572a);
        r.b bVar = r.f31581b;
        return r.G(array.length, array);
    }

    public boolean O() {
        return this instanceof n0;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean equals(@NullableDecl Object obj) {
        if (obj == this) {
            return true;
        }
        if ((obj instanceof v) && O() && ((v) obj).O() && hashCode() != obj.hashCode()) {
            return false;
        }
        if (this != obj) {
            if (obj instanceof Set) {
                Set set = (Set) obj;
                try {
                    if (size() != set.size() || !containsAll(set)) {
                    }
                } catch (ClassCastException | NullPointerException unused) {
                }
            }
            return false;
        }
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public int hashCode() {
        return s0.a(this);
    }

    @Override // q9.p
    public r<E> u() {
        r<E> rVar = this.f31599b;
        if (rVar != 0) {
            return rVar;
        }
        r<E> rVarK = K();
        this.f31599b = rVarK;
        return rVarK;
    }
}
