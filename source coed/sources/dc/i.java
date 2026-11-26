package dc;

import java.lang.reflect.Array;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes3.dex */
public final class i extends f {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Object[] f21747d = new Object[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21748a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object[] f21749b = f21747d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21750c;

    public final int A(int i10) {
        return i10 < 0 ? i10 + this.f21749b.length : i10;
    }

    public final void B(int i10, int i11) {
        if (i10 < i11) {
            Arrays.fill(this.f21749b, i10, i11, (Object) null);
            return;
        }
        Object[] objArr = this.f21749b;
        Arrays.fill(objArr, i10, objArr.length, (Object) null);
        Arrays.fill(this.f21749b, 0, i11, (Object) null);
    }

    public final int C(int i10) {
        Object[] objArr = this.f21749b;
        return i10 >= objArr.length ? i10 - objArr.length : i10;
    }

    public final void E() {
        ((AbstractList) this).modCount++;
    }

    @Override // java.util.AbstractList, java.util.List
    public final void add(int i10, E e10) {
        d.a aVar = d.Companion;
        int i11 = this.f21750c;
        aVar.getClass();
        d.a.b(i10, i11);
        if (i10 == this.f21750c) {
            addLast(e10);
            return;
        }
        if (i10 == 0) {
            addFirst(e10);
            return;
        }
        E();
        y(this.f21750c + 1);
        int iC = C(this.f21748a + i10);
        int i12 = this.f21750c;
        if (i10 < ((i12 + 1) >> 1)) {
            int length = iC == 0 ? this.f21749b.length - 1 : iC - 1;
            int i13 = this.f21748a;
            int length2 = i13 == 0 ? this.f21749b.length - 1 : i13 - 1;
            if (length >= i13) {
                Object[] objArr = this.f21749b;
                objArr[length2] = objArr[i13];
                a8.d.b(i13, i13 + 1, length + 1, objArr, objArr);
            } else {
                Object[] objArr2 = this.f21749b;
                a8.d.b(i13 - 1, i13, objArr2.length, objArr2, objArr2);
                Object[] objArr3 = this.f21749b;
                objArr3[objArr3.length - 1] = objArr3[0];
                a8.d.b(0, 1, length + 1, objArr3, objArr3);
            }
            this.f21749b[length] = e10;
            this.f21748a = length2;
        } else {
            int iC2 = C(i12 + this.f21748a);
            if (iC < iC2) {
                Object[] objArr4 = this.f21749b;
                a8.d.b(iC + 1, iC, iC2, objArr4, objArr4);
            } else {
                Object[] objArr5 = this.f21749b;
                a8.d.b(1, 0, iC2, objArr5, objArr5);
                Object[] objArr6 = this.f21749b;
                objArr6[0] = objArr6[objArr6.length - 1];
                a8.d.b(iC + 1, iC, objArr6.length - 1, objArr6, objArr6);
            }
            this.f21749b[iC] = e10;
        }
        this.f21750c++;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(E e10) {
        addLast(e10);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public final boolean addAll(int i10, Collection<? extends E> collection) {
        d.a aVar = d.Companion;
        int i11 = this.f21750c;
        aVar.getClass();
        d.a.b(i10, i11);
        if (collection.isEmpty()) {
            return false;
        }
        if (i10 == this.f21750c) {
            return addAll(collection);
        }
        E();
        y(collection.size() + this.f21750c);
        int iC = C(this.f21750c + this.f21748a);
        int iC2 = C(this.f21748a + i10);
        int size = collection.size();
        if (i10 >= ((this.f21750c + 1) >> 1)) {
            int i12 = iC2 + size;
            if (iC2 < iC) {
                int i13 = size + iC;
                Object[] objArr = this.f21749b;
                if (i13 <= objArr.length) {
                    a8.d.b(i12, iC2, iC, objArr, objArr);
                } else if (i12 >= objArr.length) {
                    a8.d.b(i12 - objArr.length, iC2, iC, objArr, objArr);
                } else {
                    int length = iC - (i13 - objArr.length);
                    a8.d.b(0, length, iC, objArr, objArr);
                    Object[] objArr2 = this.f21749b;
                    a8.d.b(i12, iC2, length, objArr2, objArr2);
                }
            } else {
                Object[] objArr3 = this.f21749b;
                a8.d.b(size, 0, iC, objArr3, objArr3);
                Object[] objArr4 = this.f21749b;
                if (i12 >= objArr4.length) {
                    a8.d.b(i12 - objArr4.length, iC2, objArr4.length, objArr4, objArr4);
                } else {
                    a8.d.b(0, objArr4.length - size, objArr4.length, objArr4, objArr4);
                    Object[] objArr5 = this.f21749b;
                    a8.d.b(i12, iC2, objArr5.length - size, objArr5, objArr5);
                }
            }
            x(iC2, collection);
            return true;
        }
        int i14 = this.f21748a;
        int length2 = i14 - size;
        if (iC2 < i14) {
            Object[] objArr6 = this.f21749b;
            a8.d.b(length2, i14, objArr6.length, objArr6, objArr6);
            if (size >= iC2) {
                Object[] objArr7 = this.f21749b;
                a8.d.b(objArr7.length - size, 0, iC2, objArr7, objArr7);
            } else {
                Object[] objArr8 = this.f21749b;
                a8.d.b(objArr8.length - size, 0, size, objArr8, objArr8);
                Object[] objArr9 = this.f21749b;
                a8.d.b(0, size, iC2, objArr9, objArr9);
            }
        } else if (length2 >= 0) {
            Object[] objArr10 = this.f21749b;
            a8.d.b(length2, i14, iC2, objArr10, objArr10);
        } else {
            Object[] objArr11 = this.f21749b;
            length2 += objArr11.length;
            int i15 = iC2 - i14;
            int length3 = objArr11.length - length2;
            if (length3 >= i15) {
                a8.d.b(length2, i14, iC2, objArr11, objArr11);
            } else {
                a8.d.b(length2, i14, i14 + length3, objArr11, objArr11);
                Object[] objArr12 = this.f21749b;
                a8.d.b(0, this.f21748a + length3, iC2, objArr12, objArr12);
            }
        }
        this.f21748a = length2;
        x(A(iC2 - size), collection);
        return true;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection<? extends E> collection) {
        if (collection.isEmpty()) {
            return false;
        }
        E();
        y(collection.size() + v());
        x(C(v() + this.f21748a), collection);
        return true;
    }

    public final void addFirst(E e10) {
        E();
        y(this.f21750c + 1);
        int length = this.f21748a;
        if (length == 0) {
            length = this.f21749b.length;
        }
        int i10 = length - 1;
        this.f21748a = i10;
        this.f21749b[i10] = e10;
        this.f21750c++;
    }

    public final void addLast(E e10) {
        E();
        y(v() + 1);
        this.f21749b[C(v() + this.f21748a)] = e10;
        this.f21750c = v() + 1;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final void clear() {
        if (!isEmpty()) {
            E();
            B(this.f21748a, C(v() + this.f21748a));
        }
        this.f21748a = 0;
        this.f21750c = 0;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean contains(Object obj) {
        return indexOf(obj) != -1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.AbstractList, java.util.List
    public final E get(int i10) {
        d.a aVar = d.Companion;
        int i11 = this.f21750c;
        aVar.getClass();
        d.a.a(i10, i11);
        return this.f21749b[C(this.f21748a + i10)];
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        int i10;
        int iC = C(v() + this.f21748a);
        int length = this.f21748a;
        if (length < iC) {
            while (length < iC) {
                if (kotlin.jvm.internal.l.a(obj, this.f21749b[length])) {
                    i10 = this.f21748a;
                } else {
                    length++;
                }
            }
            return -1;
        }
        if (length < iC) {
            return -1;
        }
        int length2 = this.f21749b.length;
        while (true) {
            if (length >= length2) {
                for (int i11 = 0; i11 < iC; i11++) {
                    if (kotlin.jvm.internal.l.a(obj, this.f21749b[i11])) {
                        length = i11 + this.f21749b.length;
                        i10 = this.f21748a;
                        break;
                    }
                }
                return -1;
            }
            if (kotlin.jvm.internal.l.a(obj, this.f21749b[length])) {
                i10 = this.f21748a;
                break;
            }
            length++;
        }
        return length - i10;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean isEmpty() {
        return v() == 0;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int lastIndexOf(Object obj) {
        int length;
        int i10;
        int iC = C(v() + this.f21748a);
        int i11 = this.f21748a;
        if (i11 < iC) {
            length = iC - 1;
            if (i11 <= length) {
                while (!kotlin.jvm.internal.l.a(obj, this.f21749b[length])) {
                    if (length != i11) {
                        length--;
                    }
                }
                i10 = this.f21748a;
                return length - i10;
            }
            return -1;
        }
        if (i11 > iC) {
            for (int i12 = iC - 1; -1 < i12; i12--) {
                if (kotlin.jvm.internal.l.a(obj, this.f21749b[i12])) {
                    length = i12 + this.f21749b.length;
                    i10 = this.f21748a;
                    return length - i10;
                }
            }
            length = this.f21749b.length - 1;
            int i13 = this.f21748a;
            if (i13 <= length) {
                while (!kotlin.jvm.internal.l.a(obj, this.f21749b[length])) {
                    if (length != i13) {
                        length--;
                    }
                }
                i10 = this.f21748a;
                return length - i10;
            }
        }
        return -1;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean remove(Object obj) {
        int iIndexOf = indexOf(obj);
        if (iIndexOf == -1) {
            return false;
        }
        w(iIndexOf);
        return true;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean removeAll(Collection<?> collection) {
        int iC;
        boolean z10 = false;
        z10 = false;
        z10 = false;
        if (!isEmpty() && this.f21749b.length != 0) {
            int iC2 = C(v() + this.f21748a);
            int i10 = this.f21748a;
            if (i10 < iC2) {
                iC = i10;
                while (i10 < iC2) {
                    Object obj = this.f21749b[i10];
                    if (collection.contains(obj)) {
                        z10 = true;
                    } else {
                        this.f21749b[iC] = obj;
                        iC++;
                    }
                    i10++;
                }
                Arrays.fill(this.f21749b, iC, iC2, (Object) null);
            } else {
                int length = this.f21749b.length;
                int i11 = i10;
                boolean z11 = false;
                while (i10 < length) {
                    Object[] objArr = this.f21749b;
                    Object obj2 = objArr[i10];
                    objArr[i10] = null;
                    if (collection.contains(obj2)) {
                        z11 = true;
                    } else {
                        this.f21749b[i11] = obj2;
                        i11++;
                    }
                    i10++;
                }
                iC = C(i11);
                for (int i12 = 0; i12 < iC2; i12++) {
                    Object[] objArr2 = this.f21749b;
                    Object obj3 = objArr2[i12];
                    objArr2[i12] = null;
                    if (collection.contains(obj3)) {
                        z11 = true;
                    } else {
                        this.f21749b[iC] = obj3;
                        iC = z(iC);
                    }
                }
                z10 = z11;
            }
            if (z10) {
                E();
                this.f21750c = A(iC - this.f21748a);
            }
        }
        return z10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final E removeFirst() {
        if (isEmpty()) {
            throw new NoSuchElementException("ArrayDeque is empty.");
        }
        E();
        Object[] objArr = this.f21749b;
        int i10 = this.f21748a;
        E e10 = objArr[i10];
        objArr[i10] = 0;
        this.f21748a = z(i10);
        this.f21750c = v() - 1;
        return e10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final E removeLast() {
        if (isEmpty()) {
            throw new NoSuchElementException("ArrayDeque is empty.");
        }
        E();
        int iC = C((size() - 1) + this.f21748a);
        Object[] objArr = this.f21749b;
        E e10 = objArr[iC];
        objArr[iC] = 0;
        this.f21750c = v() - 1;
        return e10;
    }

    @Override // java.util.AbstractList
    public final void removeRange(int i10, int i11) {
        d.a aVar = d.Companion;
        int i12 = this.f21750c;
        aVar.getClass();
        d.a.c(i10, i11, i12);
        int i13 = i11 - i10;
        if (i13 == 0) {
            return;
        }
        if (i13 == this.f21750c) {
            clear();
            return;
        }
        if (i13 == 1) {
            w(i10);
            return;
        }
        E();
        if (i10 < this.f21750c - i11) {
            int iC = C(this.f21748a + (i10 - 1));
            int iC2 = C(this.f21748a + (i11 - 1));
            while (i10 > 0) {
                int i14 = iC + 1;
                int iMin = Math.min(i10, Math.min(i14, iC2 + 1));
                Object[] objArr = this.f21749b;
                int i15 = iC2 - iMin;
                int i16 = iC - iMin;
                a8.d.b(i15 + 1, i16 + 1, i14, objArr, objArr);
                iC = A(i16);
                iC2 = A(i15);
                i10 -= iMin;
            }
            int iC3 = C(this.f21748a + i13);
            B(this.f21748a, iC3);
            this.f21748a = iC3;
        } else {
            int iC4 = C(this.f21748a + i11);
            int iC5 = C(this.f21748a + i10);
            int i17 = this.f21750c;
            while (true) {
                i17 -= i11;
                if (i17 <= 0) {
                    break;
                }
                Object[] objArr2 = this.f21749b;
                i11 = Math.min(i17, Math.min(objArr2.length - iC4, objArr2.length - iC5));
                Object[] objArr3 = this.f21749b;
                int i18 = iC4 + i11;
                a8.d.b(iC5, iC4, i18, objArr3, objArr3);
                iC4 = C(i18);
                iC5 = C(iC5 + i11);
            }
            int iC6 = C(this.f21750c + this.f21748a);
            B(A(iC6 - i13), iC6);
        }
        this.f21750c -= i13;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean retainAll(Collection<?> collection) {
        int iC;
        boolean z10 = false;
        z10 = false;
        z10 = false;
        if (!isEmpty() && this.f21749b.length != 0) {
            int iC2 = C(v() + this.f21748a);
            int i10 = this.f21748a;
            if (i10 < iC2) {
                iC = i10;
                while (i10 < iC2) {
                    Object obj = this.f21749b[i10];
                    if (collection.contains(obj)) {
                        this.f21749b[iC] = obj;
                        iC++;
                    } else {
                        z10 = true;
                    }
                    i10++;
                }
                Arrays.fill(this.f21749b, iC, iC2, (Object) null);
            } else {
                int length = this.f21749b.length;
                int i11 = i10;
                boolean z11 = false;
                while (i10 < length) {
                    Object[] objArr = this.f21749b;
                    Object obj2 = objArr[i10];
                    objArr[i10] = null;
                    if (collection.contains(obj2)) {
                        this.f21749b[i11] = obj2;
                        i11++;
                    } else {
                        z11 = true;
                    }
                    i10++;
                }
                iC = C(i11);
                for (int i12 = 0; i12 < iC2; i12++) {
                    Object[] objArr2 = this.f21749b;
                    Object obj3 = objArr2[i12];
                    objArr2[i12] = null;
                    if (collection.contains(obj3)) {
                        this.f21749b[iC] = obj3;
                        iC = z(iC);
                    } else {
                        z11 = true;
                    }
                }
                z10 = z11;
            }
            if (z10) {
                E();
                this.f21750c = A(iC - this.f21748a);
            }
        }
        return z10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.AbstractList, java.util.List
    public final E set(int i10, E e10) {
        d.a aVar = d.Companion;
        int i11 = this.f21750c;
        aVar.getClass();
        d.a.a(i10, i11);
        int iC = C(this.f21748a + i10);
        Object[] objArr = this.f21749b;
        E e11 = objArr[iC];
        objArr[iC] = e10;
        return e11;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final Object[] toArray() {
        return toArray(new Object[v()]);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final <T> T[] toArray(T[] tArr) {
        int length = tArr.length;
        int i10 = this.f21750c;
        if (length < i10) {
            tArr = (T[]) ((Object[]) Array.newInstance(tArr.getClass().getComponentType(), i10));
        }
        int iC = C(this.f21750c + this.f21748a);
        int i11 = this.f21748a;
        if (i11 < iC) {
            a8.d.d(i11, iC, 2, this.f21749b, tArr);
        } else if (!isEmpty()) {
            Object[] objArr = this.f21749b;
            a8.d.b(0, this.f21748a, objArr.length, objArr, tArr);
            Object[] objArr2 = this.f21749b;
            a8.d.b(objArr2.length - this.f21748a, 0, iC, objArr2, tArr);
        }
        int i12 = this.f21750c;
        if (i12 < tArr.length) {
            tArr[i12] = null;
        }
        return tArr;
    }

    @Override // dc.f
    public final int v() {
        return this.f21750c;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r9v10, types: [E, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r9v9, types: [E, java.lang.Object] */
    @Override // dc.f
    public final E w(int i10) {
        d.a aVar = d.Companion;
        int i11 = this.f21750c;
        aVar.getClass();
        d.a.a(i10, i11);
        if (i10 == v() - 1) {
            return removeLast();
        }
        if (i10 == 0) {
            return removeFirst();
        }
        E();
        int iC = C(this.f21748a + i10);
        Object[] objArr = this.f21749b;
        E e10 = objArr[iC];
        if (i10 < (this.f21750c >> 1)) {
            int i12 = this.f21748a;
            if (iC >= i12) {
                a8.d.b(i12 + 1, i12, iC, objArr, objArr);
            } else {
                a8.d.b(1, 0, iC, objArr, objArr);
                Object[] objArr2 = this.f21749b;
                objArr2[0] = objArr2[objArr2.length - 1];
                int i13 = this.f21748a;
                a8.d.b(i13 + 1, i13, objArr2.length - 1, objArr2, objArr2);
            }
            Object[] objArr3 = this.f21749b;
            int i14 = this.f21748a;
            objArr3[i14] = null;
            this.f21748a = z(i14);
        } else {
            int iC2 = C((v() - 1) + this.f21748a);
            if (iC <= iC2) {
                Object[] objArr4 = this.f21749b;
                a8.d.b(iC, iC + 1, iC2 + 1, objArr4, objArr4);
            } else {
                Object[] objArr5 = this.f21749b;
                a8.d.b(iC, iC + 1, objArr5.length, objArr5, objArr5);
                Object[] objArr6 = this.f21749b;
                objArr6[objArr6.length - 1] = objArr6[0];
                a8.d.b(0, 1, iC2 + 1, objArr6, objArr6);
            }
            this.f21749b[iC2] = null;
        }
        this.f21750c--;
        return e10;
    }

    public final void x(int i10, Collection<? extends E> collection) {
        Iterator it = collection.iterator();
        int length = this.f21749b.length;
        while (i10 < length && it.hasNext()) {
            this.f21749b[i10] = it.next();
            i10++;
        }
        int i11 = this.f21748a;
        for (int i12 = 0; i12 < i11 && it.hasNext(); i12++) {
            this.f21749b[i12] = it.next();
        }
        this.f21750c = collection.size() + this.f21750c;
    }

    public final void y(int i10) {
        if (i10 < 0) {
            throw new IllegalStateException("Deque is too big.");
        }
        Object[] objArr = this.f21749b;
        if (i10 <= objArr.length) {
            return;
        }
        if (objArr == f21747d) {
            if (i10 < 10) {
                i10 = 10;
            }
            this.f21749b = new Object[i10];
            return;
        }
        d.a aVar = d.Companion;
        int length = objArr.length;
        aVar.getClass();
        Object[] objArr2 = new Object[d.a.d(length, i10)];
        Object[] objArr3 = this.f21749b;
        a8.d.b(0, this.f21748a, objArr3.length, objArr3, objArr2);
        Object[] objArr4 = this.f21749b;
        int length2 = objArr4.length;
        int i11 = this.f21748a;
        a8.d.b(length2 - i11, 0, i11, objArr4, objArr2);
        this.f21748a = 0;
        this.f21749b = objArr2;
    }

    public final int z(int i10) {
        if (i10 == this.f21749b.length - 1) {
            return 0;
        }
        return i10 + 1;
    }
}
