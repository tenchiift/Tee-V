package v;

import com.applovin.impl.sdk.utils.JsonUtils;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ boolean f34884a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ int[] f34885b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object[] f34886c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public /* synthetic */ int f34887d;

    public h() {
        this(0);
    }

    public h(int i10) {
        int i11;
        int i12 = 4;
        while (true) {
            i11 = 40;
            if (i12 >= 32) {
                break;
            }
            int i13 = (1 << i12) - 12;
            if (40 <= i13) {
                i11 = i13;
                break;
            }
            i12++;
        }
        int i14 = i11 / 4;
        this.f34885b = new int[i14];
        this.f34886c = new Object[i14];
    }

    public final void a(int i10, E e10) {
        int i11 = this.f34887d;
        if (i11 != 0 && i10 <= this.f34885b[i11 - 1]) {
            e(i10, e10);
            return;
        }
        if (this.f34884a && i11 >= this.f34885b.length) {
            i.a(this);
        }
        int i12 = this.f34887d;
        if (i12 >= this.f34885b.length) {
            int i13 = (i12 + 1) * 4;
            for (int i14 = 4; i14 < 32; i14++) {
                int i15 = (1 << i14) - 12;
                if (i13 <= i15) {
                    i13 = i15;
                    break;
                }
            }
            int i16 = i13 / 4;
            this.f34885b = Arrays.copyOf(this.f34885b, i16);
            this.f34886c = Arrays.copyOf(this.f34886c, i16);
        }
        this.f34885b[i12] = i10;
        this.f34886c[i12] = e10;
        this.f34887d = i12 + 1;
    }

    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final h<E> clone() {
        h<E> hVar = (h) super.clone();
        hVar.f34885b = (int[]) this.f34885b.clone();
        hVar.f34886c = (Object[]) this.f34886c.clone();
        return hVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final E c(int i10) {
        E e10;
        int iA = w.a.a(this.f34885b, this.f34887d, i10);
        if (iA < 0 || (e10 = this.f34886c[iA]) == i.f34888a) {
            return null;
        }
        return e10;
    }

    public final int d(int i10) {
        if (this.f34884a) {
            i.a(this);
        }
        return this.f34885b[i10];
    }

    public final void e(int i10, E e10) {
        int iA = w.a.a(this.f34885b, this.f34887d, i10);
        if (iA >= 0) {
            this.f34886c[iA] = e10;
            return;
        }
        int i11 = ~iA;
        int i12 = this.f34887d;
        if (i11 < i12) {
            Object[] objArr = this.f34886c;
            if (objArr[i11] == i.f34888a) {
                this.f34885b[i11] = i10;
                objArr[i11] = e10;
                return;
            }
        }
        if (this.f34884a && i12 >= this.f34885b.length) {
            i.a(this);
            i11 = ~w.a.a(this.f34885b, this.f34887d, i10);
        }
        int i13 = this.f34887d;
        if (i13 >= this.f34885b.length) {
            int i14 = (i13 + 1) * 4;
            for (int i15 = 4; i15 < 32; i15++) {
                int i16 = (1 << i15) - 12;
                if (i14 <= i16) {
                    i14 = i16;
                    break;
                }
            }
            int i17 = i14 / 4;
            this.f34885b = Arrays.copyOf(this.f34885b, i17);
            this.f34886c = Arrays.copyOf(this.f34886c, i17);
        }
        int i18 = this.f34887d;
        if (i18 - i11 != 0) {
            int[] iArr = this.f34885b;
            int i19 = i11 + 1;
            a8.d.a(i19, i11, i18, iArr, iArr);
            Object[] objArr2 = this.f34886c;
            a8.d.b(i19, i11, this.f34887d, objArr2, objArr2);
        }
        this.f34885b[i11] = i10;
        this.f34886c[i11] = e10;
        this.f34887d++;
    }

    public final int f() {
        if (this.f34884a) {
            i.a(this);
        }
        return this.f34887d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final E g(int i10) {
        if (this.f34884a) {
            i.a(this);
        }
        return this.f34886c[i10];
    }

    public final String toString() {
        if (f() <= 0) {
            return JsonUtils.EMPTY_JSON;
        }
        StringBuilder sb2 = new StringBuilder(this.f34887d * 28);
        sb2.append('{');
        int i10 = this.f34887d;
        for (int i11 = 0; i11 < i10; i11++) {
            if (i11 > 0) {
                sb2.append(", ");
            }
            sb2.append(d(i11));
            sb2.append('=');
            Object objG = g(i11);
            if (objG != this) {
                sb2.append(objG);
            } else {
                sb2.append("(this Map)");
            }
        }
        sb2.append('}');
        return sb2.toString();
    }
}
