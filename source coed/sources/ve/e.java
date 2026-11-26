package ve;

import com.ctc.wstx.cfg.InputConfigFlags;
import org.videolan.libvlc.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public abstract class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f35492a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f35493b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f35494c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f35495d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f35496e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f35497f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35498g = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f35499h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f35500i = false;
    public int j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f35501k = 0;

    public e(int i10, int i11, int i12, int i13, qe.a aVar) {
        int i14 = i11 + i10;
        int i15 = i12 + MediaPlayer.Event.LengthChanged;
        int iMin = i14 + i15 + Math.min((i10 / 2) + InputConfigFlags.CFG_LAZY_PARSING, 536870912);
        this.f35497f = iMin;
        this.f35496e = aVar.a(iMin);
        this.f35492a = i14;
        this.f35493b = i15;
        this.f35494c = MediaPlayer.Event.LengthChanged;
        this.f35495d = i13;
    }

    public static void f(int[] iArr, int i10, int i11) {
        for (int i12 = 0; i12 < i10; i12++) {
            int i13 = iArr[i12];
            if (i13 <= i11) {
                iArr[i12] = 0;
            } else {
                iArr[i12] = i13 - i11;
            }
        }
    }

    public final int a(int i10, byte[] bArr, int i11) {
        int i12 = this.f35498g;
        int i13 = this.f35497f;
        int i14 = this.f35493b;
        int i15 = i13 - i14;
        byte[] bArr2 = this.f35496e;
        if (i12 >= i15) {
            int i16 = ((i12 + 1) - this.f35492a) & (-16);
            System.arraycopy(bArr2, i16, bArr2, 0, this.j - i16);
            this.f35498g -= i16;
            this.f35499h -= i16;
            this.j -= i16;
        }
        int i17 = this.j;
        int i18 = i13 - i17;
        if (i11 > i18) {
            i11 = i18;
        }
        System.arraycopy(bArr, i10, bArr2, i17, i11);
        int i19 = this.j + i11;
        this.j = i19;
        if (i19 >= i14) {
            this.f35499h = i19 - i14;
        }
        g();
        return i11;
    }

    public final int b(int i10) {
        return this.f35496e[this.f35498g - i10] & 255;
    }

    public final int c(int i10, int i11) {
        return this.f35496e[(this.f35498g + i10) - i11] & 255;
    }

    public abstract f d();

    public final int e(int i10) {
        int i11 = this.f35498g + 1;
        this.f35498g = i11;
        int i12 = this.j - i11;
        if (i12 >= i10 || (i12 >= 4 && this.f35500i)) {
            return i12;
        }
        this.f35501k++;
        return 0;
    }

    public final void g() {
        int i10;
        int i11 = this.f35501k;
        if (i11 <= 0 || (i10 = this.f35498g) >= this.f35499h) {
            return;
        }
        this.f35498g = i10 - i11;
        this.f35501k = 0;
        i(i11);
    }

    public abstract void h(qe.a aVar);

    public abstract void i(int i10);
}
