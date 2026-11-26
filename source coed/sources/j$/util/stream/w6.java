package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public class w6 extends c implements Consumer, Iterable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object[] f25360e = new Object[1 << 4];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object[][] f25361f;

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public void n(Object obj) {
        long length;
        int i10 = this.f25061b;
        Object[] objArr = this.f25360e;
        if (i10 == objArr.length) {
            if (this.f25361f == null) {
                Object[][] objArr2 = new Object[8][];
                this.f25361f = objArr2;
                this.f25063d = new long[8];
                objArr2[0] = objArr;
            }
            int i11 = this.f25062c;
            int i12 = i11 + 1;
            Object[][] objArr3 = this.f25361f;
            if (i12 >= objArr3.length || objArr3[i12] == null) {
                if (i11 == 0) {
                    length = objArr.length;
                } else {
                    length = ((long) objArr3[i11].length) + this.f25063d[i11];
                }
                p(length + 1);
            }
            this.f25061b = 0;
            int i13 = this.f25062c + 1;
            this.f25062c = i13;
            this.f25360e = this.f25361f[i13];
        }
        Object[] objArr4 = this.f25360e;
        int i14 = this.f25061b;
        this.f25061b = i14 + 1;
        objArr4[i14] = obj;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.c
    public final void clear() {
        Object[][] objArr = this.f25361f;
        if (objArr != null) {
            this.f25360e = objArr[0];
            int i10 = 0;
            while (true) {
                Object[] objArr2 = this.f25360e;
                if (i10 >= objArr2.length) {
                    break;
                }
                objArr2[i10] = null;
                i10++;
            }
            this.f25361f = null;
            this.f25063d = null;
        } else {
            for (int i11 = 0; i11 < this.f25061b; i11++) {
                this.f25360e[i11] = null;
            }
        }
        this.f25061b = 0;
        this.f25062c = 0;
    }

    @Override // java.lang.Iterable
    public void forEach(Consumer consumer) {
        for (int i10 = 0; i10 < this.f25062c; i10++) {
            for (Object obj : this.f25361f[i10]) {
                consumer.n(obj);
            }
        }
        for (int i11 = 0; i11 < this.f25061b; i11++) {
            consumer.n(this.f25360e[i11]);
        }
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        Spliterator spliterator = spliterator();
        Objects.requireNonNull(spliterator);
        return new j$.util.g1(spliterator);
    }

    public final void p(long j) {
        int i10 = this.f25062c;
        long length = i10 == 0 ? this.f25360e.length : this.f25063d[i10] + ((long) this.f25361f[i10].length);
        if (j > length) {
            if (this.f25361f == null) {
                Object[][] objArr = new Object[8][];
                this.f25361f = objArr;
                this.f25063d = new long[8];
                objArr[0] = this.f25360e;
            }
            int i11 = i10 + 1;
            while (j > length) {
                Object[][] objArr2 = this.f25361f;
                if (i11 >= objArr2.length) {
                    int length2 = objArr2.length * 2;
                    this.f25361f = (Object[][]) Arrays.copyOf(objArr2, length2);
                    this.f25063d = Arrays.copyOf(this.f25063d, length2);
                }
                int iMin = this.f25060a;
                if (i11 != 0 && i11 != 1) {
                    iMin = Math.min((iMin + i11) - 1, 30);
                }
                int i12 = 1 << iMin;
                Object[][] objArr3 = this.f25361f;
                objArr3[i11] = new Object[i12];
                long[] jArr = this.f25063d;
                int i13 = i11 - 1;
                jArr[i11] = jArr[i13] + ((long) objArr3[i13].length);
                length += (long) i12;
                i11++;
            }
        }
    }

    @Override // java.lang.Iterable
    public Spliterator spliterator() {
        return new n6(this, 0, this.f25062c, 0, this.f25061b);
    }

    @Override // java.lang.Iterable
    public final /* synthetic */ java.util.Spliterator spliterator() {
        return Spliterator.Wrapper.convert(spliterator());
    }

    public final String toString() {
        ArrayList arrayList = new ArrayList();
        Objects.requireNonNull(arrayList);
        forEach(new j$.util.q(9, arrayList));
        return "SpinedBuffer:" + arrayList.toString();
    }
}
