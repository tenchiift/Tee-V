package v;

import com.applovin.impl.sdk.utils.JsonUtils;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ boolean f34870a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ long[] f34871b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object[] f34872c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public /* synthetic */ int f34873d;

    public d() {
        int i10;
        int i11 = 4;
        while (true) {
            i10 = 80;
            if (i11 >= 32) {
                break;
            }
            int i12 = (1 << i11) - 12;
            if (80 <= i12) {
                i10 = i12;
                break;
            }
            i11++;
        }
        int i13 = i10 / 8;
        this.f34871b = new long[i13];
        this.f34872c = new Object[i13];
    }

    public final void a(Long l10, long j) {
        int i10 = this.f34873d;
        if (i10 != 0 && j <= this.f34871b[i10 - 1]) {
            g(l10, j);
            return;
        }
        if (this.f34870a) {
            long[] jArr = this.f34871b;
            if (i10 >= jArr.length) {
                Object[] objArr = this.f34872c;
                int i11 = 0;
                for (int i12 = 0; i12 < i10; i12++) {
                    Object obj = objArr[i12];
                    if (obj != e.f34874a) {
                        if (i12 != i11) {
                            jArr[i11] = jArr[i12];
                            objArr[i11] = obj;
                            objArr[i12] = null;
                        }
                        i11++;
                    }
                }
                this.f34870a = false;
                this.f34873d = i11;
            }
        }
        int i13 = this.f34873d;
        if (i13 >= this.f34871b.length) {
            int i14 = (i13 + 1) * 8;
            for (int i15 = 4; i15 < 32; i15++) {
                int i16 = (1 << i15) - 12;
                if (i14 <= i16) {
                    i14 = i16;
                    break;
                }
            }
            int i17 = i14 / 8;
            this.f34871b = Arrays.copyOf(this.f34871b, i17);
            this.f34872c = Arrays.copyOf(this.f34872c, i17);
        }
        this.f34871b[i13] = j;
        this.f34872c[i13] = l10;
        this.f34873d = i13 + 1;
    }

    public final void b() {
        int i10 = this.f34873d;
        Object[] objArr = this.f34872c;
        for (int i11 = 0; i11 < i10; i11++) {
            objArr[i11] = null;
        }
        this.f34873d = 0;
        this.f34870a = false;
    }

    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public final d<E> clone() {
        d<E> dVar = (d) super.clone();
        dVar.f34871b = (long[]) this.f34871b.clone();
        dVar.f34872c = (Object[]) this.f34872c.clone();
        return dVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final E d(long j) {
        E e10;
        int iB = w.a.b(this.f34871b, this.f34873d, j);
        if (iB < 0 || (e10 = this.f34872c[iB]) == e.f34874a) {
            return null;
        }
        return e10;
    }

    public final Object e(long j) {
        Object obj;
        int iB = w.a.b(this.f34871b, this.f34873d, j);
        if (iB < 0 || (obj = this.f34872c[iB]) == e.f34874a) {
            return -1L;
        }
        return obj;
    }

    public final long f(int i10) {
        int i11;
        if (i10 < 0 || i10 >= (i11 = this.f34873d)) {
            jd.a.h("Expected index to be within 0..size()-1, but was " + i10);
            throw null;
        }
        if (this.f34870a) {
            long[] jArr = this.f34871b;
            Object[] objArr = this.f34872c;
            int i12 = 0;
            for (int i13 = 0; i13 < i11; i13++) {
                Object obj = objArr[i13];
                if (obj != e.f34874a) {
                    if (i13 != i12) {
                        jArr[i12] = jArr[i13];
                        objArr[i12] = obj;
                        objArr[i13] = null;
                    }
                    i12++;
                }
            }
            this.f34870a = false;
            this.f34873d = i12;
        }
        return this.f34871b[i10];
    }

    public final void g(Object obj, long j) {
        int iB = w.a.b(this.f34871b, this.f34873d, j);
        if (iB >= 0) {
            this.f34872c[iB] = obj;
            return;
        }
        int i10 = ~iB;
        int i11 = this.f34873d;
        Object obj2 = e.f34874a;
        if (i10 < i11) {
            Object[] objArr = this.f34872c;
            if (objArr[i10] == obj2) {
                this.f34871b[i10] = j;
                objArr[i10] = obj;
                return;
            }
        }
        if (this.f34870a) {
            long[] jArr = this.f34871b;
            if (i11 >= jArr.length) {
                Object[] objArr2 = this.f34872c;
                int i12 = 0;
                for (int i13 = 0; i13 < i11; i13++) {
                    Object obj3 = objArr2[i13];
                    if (obj3 != obj2) {
                        if (i13 != i12) {
                            jArr[i12] = jArr[i13];
                            objArr2[i12] = obj3;
                            objArr2[i13] = null;
                        }
                        i12++;
                    }
                }
                this.f34870a = false;
                this.f34873d = i12;
                i10 = ~w.a.b(this.f34871b, i12, j);
            }
        }
        int i14 = this.f34873d;
        if (i14 >= this.f34871b.length) {
            int i15 = (i14 + 1) * 8;
            for (int i16 = 4; i16 < 32; i16++) {
                int i17 = (1 << i16) - 12;
                if (i15 <= i17) {
                    i15 = i17;
                    break;
                }
            }
            int i18 = i15 / 8;
            this.f34871b = Arrays.copyOf(this.f34871b, i18);
            this.f34872c = Arrays.copyOf(this.f34872c, i18);
        }
        int i19 = this.f34873d - i10;
        if (i19 != 0) {
            long[] jArr2 = this.f34871b;
            int i20 = i10 + 1;
            System.arraycopy(jArr2, i10, jArr2, i20, i19);
            Object[] objArr3 = this.f34872c;
            a8.d.b(i20, i10, this.f34873d, objArr3, objArr3);
        }
        this.f34871b[i10] = j;
        this.f34872c[i10] = obj;
        this.f34873d++;
    }

    public final int h() {
        if (this.f34870a) {
            int i10 = this.f34873d;
            long[] jArr = this.f34871b;
            Object[] objArr = this.f34872c;
            int i11 = 0;
            for (int i12 = 0; i12 < i10; i12++) {
                Object obj = objArr[i12];
                if (obj != e.f34874a) {
                    if (i12 != i11) {
                        jArr[i11] = jArr[i12];
                        objArr[i11] = obj;
                        objArr[i12] = null;
                    }
                    i11++;
                }
            }
            this.f34870a = false;
            this.f34873d = i11;
        }
        return this.f34873d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final E i(int i10) {
        int i11;
        if (i10 < 0 || i10 >= (i11 = this.f34873d)) {
            jd.a.h("Expected index to be within 0..size()-1, but was " + i10);
            throw null;
        }
        if (this.f34870a) {
            long[] jArr = this.f34871b;
            Object[] objArr = this.f34872c;
            int i12 = 0;
            for (int i13 = 0; i13 < i11; i13++) {
                Object obj = objArr[i13];
                if (obj != e.f34874a) {
                    if (i13 != i12) {
                        jArr[i12] = jArr[i13];
                        objArr[i12] = obj;
                        objArr[i13] = null;
                    }
                    i12++;
                }
            }
            this.f34870a = false;
            this.f34873d = i12;
        }
        return this.f34872c[i10];
    }

    public final String toString() {
        if (h() <= 0) {
            return JsonUtils.EMPTY_JSON;
        }
        StringBuilder sb2 = new StringBuilder(this.f34873d * 28);
        sb2.append('{');
        int i10 = this.f34873d;
        for (int i11 = 0; i11 < i10; i11++) {
            if (i11 > 0) {
                sb2.append(", ");
            }
            sb2.append(f(i11));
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
