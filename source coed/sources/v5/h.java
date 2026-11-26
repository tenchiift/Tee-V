package v5;

import com.google.android.exoplayer2.Format;
import java.util.Arrays;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class h implements j {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f35124b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f35125c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public l5.w f35126d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35128f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35129g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f35130h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Format f35131i;
    public int j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d7.x f35123a = new d7.x(new byte[18]);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35127e = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f35132k = -9223372036854775807L;

    public h(String str) {
        this.f35124b = str;
    }

    @Override // v5.j
    public final void b() {
        this.f35127e = 0;
        this.f35128f = 0;
        this.f35129g = 0;
        this.f35132k = -9223372036854775807L;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x022b  */
    /* JADX WARN: Code duplicated, block: B:67:0x0233  */
    /* JADX WARN: Code duplicated, block: B:69:0x0236  */
    /* JADX WARN: Code duplicated, block: B:71:0x023a  */
    /* JADX WARN: Code duplicated, block: B:73:0x0250  */
    /* JADX WARN: Code duplicated, block: B:75:0x0261  */
    /* JADX WARN: Code duplicated, block: B:76:0x026d  */
    @Override // v5.j
    public final void c(d7.x xVar) {
        char c10;
        char c11;
        int i10;
        byte b10;
        boolean z10;
        int i11;
        int i12;
        int i13;
        byte b11;
        int i14;
        byte b12;
        d7.w wVar;
        d7.a.e(this.f35126d);
        while (xVar.a() > 0) {
            int i15 = this.f35127e;
            int i16 = 8;
            int i17 = 2;
            d7.x xVar2 = this.f35123a;
            if (i15 == 0) {
                while (xVar.a() > 0) {
                    int i18 = this.f35129g << 8;
                    this.f35129g = i18;
                    int iQ = i18 | xVar.q();
                    this.f35129g = iQ;
                    if (iQ == 2147385345 || iQ == -25230976 || iQ == 536864768 || iQ == -14745368) {
                        byte[] bArr = xVar2.f21581a;
                        bArr[0] = (byte) ((iQ >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                        bArr[1] = (byte) ((iQ >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                        bArr[2] = (byte) ((iQ >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                        bArr[3] = (byte) (iQ & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                        this.f35128f = 4;
                        this.f35129g = 0;
                        this.f35127e = 1;
                        break;
                    }
                }
            } else if (i15 == 1) {
                byte[] bArr2 = xVar2.f21581a;
                int iMin = Math.min(xVar.a(), 18 - this.f35128f);
                xVar.c(this.f35128f, bArr2, iMin);
                int i19 = this.f35128f + iMin;
                this.f35128f = i19;
                if (i19 == 18) {
                    byte[] bArr3 = xVar2.f21581a;
                    if (this.f35131i == null) {
                        String str = this.f35125c;
                        c10 = 0;
                        if (bArr3[0] == 127) {
                            wVar = new d7.w(bArr3, bArr3.length);
                            c11 = '\b';
                        } else {
                            byte[] bArrCopyOf = Arrays.copyOf(bArr3, bArr3.length);
                            byte b13 = bArrCopyOf[0];
                            if (b13 == -2 || b13 == -1) {
                                for (int i20 = 0; i20 < bArrCopyOf.length - 1; i20 += 2) {
                                    byte b14 = bArrCopyOf[i20];
                                    int i21 = i20 + 1;
                                    bArrCopyOf[i20] = bArrCopyOf[i21];
                                    bArrCopyOf[i21] = b14;
                                }
                            }
                            d7.w wVar2 = new d7.w(bArrCopyOf, bArrCopyOf.length);
                            if (bArrCopyOf[0] == 31) {
                                d7.w wVar3 = new d7.w(bArrCopyOf, bArrCopyOf.length);
                                while (wVar3.b() >= 16) {
                                    wVar3.l(i17);
                                    int iF = wVar3.f(14) & 16383;
                                    int iMin2 = Math.min(8 - wVar2.f21579c, 14);
                                    int i22 = wVar2.f21579c;
                                    int i23 = (8 - i22) - iMin2;
                                    byte[] bArr4 = wVar2.f21577a;
                                    int i24 = wVar2.f21578b;
                                    byte b15 = (byte) (bArr4[i24] & ((65280 >> i22) | ((1 << i23) - 1)));
                                    bArr4[i24] = b15;
                                    int i25 = 14 - iMin2;
                                    bArr4[i24] = (byte) (b15 | ((iF >>> i25) << i23));
                                    int i26 = i24 + 1;
                                    while (i25 > i16) {
                                        wVar2.f21577a[i26] = (byte) (iF >>> (i25 - 8));
                                        i25 -= 8;
                                        i26++;
                                        i16 = 8;
                                    }
                                    int i27 = 8 - i25;
                                    byte[] bArr5 = wVar2.f21577a;
                                    byte b16 = (byte) (bArr5[i26] & ((1 << i27) - 1));
                                    bArr5[i26] = b16;
                                    bArr5[i26] = (byte) (((iF & ((1 << i25) - 1)) << i27) | b16);
                                    wVar2.l(14);
                                    wVar2.a();
                                    i16 = 8;
                                    i17 = 2;
                                }
                            }
                            c11 = '\b';
                            wVar2.i(bArrCopyOf.length, bArrCopyOf);
                            wVar = wVar2;
                        }
                        wVar.l(60);
                        int i28 = e5.u.f22314a[wVar.f(6)];
                        int i29 = e5.u.f22315b[wVar.f(4)];
                        int iF2 = wVar.f(5);
                        int i30 = iF2 >= 29 ? -1 : (e5.u.f22316c[iF2] * 1000) / 2;
                        wVar.l(10);
                        int i31 = i28 + (wVar.f(2) > 0 ? 1 : 0);
                        Format.b bVar = new Format.b();
                        bVar.f9439a = str;
                        bVar.f9448k = "audio/vnd.dts";
                        bVar.f9444f = i30;
                        bVar.f9460x = i31;
                        bVar.f9461y = i29;
                        bVar.f9451n = null;
                        bVar.f9441c = this.f35124b;
                        Format format = new Format(bVar);
                        this.f35131i = format;
                        this.f35126d.b(format);
                    } else {
                        c10 = 0;
                        c11 = '\b';
                    }
                    byte b17 = bArr3[c10];
                    if (b17 != -2) {
                        if (b17 == -1) {
                            i14 = ((bArr3[7] & 3) << 12) | ((bArr3[6] & 255) << 4);
                            b12 = bArr3[9];
                        } else if (b17 != 31) {
                            i10 = ((bArr3[5] & 3) << 12) | ((bArr3[6] & 255) << 4);
                            b10 = bArr3[7];
                        } else {
                            i14 = ((bArr3[6] & 3) << 12) | ((bArr3[7] & 255) << 4);
                            b12 = bArr3[c11];
                        }
                        i11 = (i14 | ((b12 & 60) >> 2)) + 1;
                        z10 = true;
                        if (z10) {
                            i11 = (i11 * 16) / 14;
                        }
                        this.j = i11;
                        if (b17 != -2) {
                            if (b17 != -1) {
                                i12 = (bArr3[4] & 7) << 4;
                                b11 = bArr3[7];
                            } else if (b17 != 31) {
                                i12 = (bArr3[4] & 1) << 6;
                                i13 = bArr3[5] & 252;
                            } else {
                                i12 = (bArr3[5] & 7) << 4;
                                b11 = bArr3[6];
                            }
                            i13 = b11 & 60;
                        } else {
                            i12 = (bArr3[5] & 1) << 6;
                            i13 = bArr3[4] & 252;
                        }
                        this.f35130h = (int) ((((long) ((((i13 >> 2) | i12) + 1) * 32)) * 1000000) / ((long) this.f35131i.f9438z));
                        xVar2.A(0);
                        this.f35126d.a(18, xVar2);
                        this.f35127e = 2;
                    } else {
                        i10 = ((bArr3[4] & 3) << 12) | ((bArr3[7] & 255) << 4);
                        b10 = bArr3[6];
                    }
                    i11 = (i10 | ((b10 & 240) >> 4)) + 1;
                    z10 = false;
                    if (z10) {
                        i11 = (i11 * 16) / 14;
                    }
                    this.j = i11;
                    if (b17 != -2) {
                        if (b17 != -1) {
                            i12 = (bArr3[4] & 7) << 4;
                            b11 = bArr3[7];
                        } else if (b17 != 31) {
                            i12 = (bArr3[4] & 1) << 6;
                            i13 = bArr3[5] & 252;
                        } else {
                            i12 = (bArr3[5] & 7) << 4;
                            b11 = bArr3[6];
                        }
                        i13 = b11 & 60;
                    } else {
                        i12 = (bArr3[5] & 1) << 6;
                        i13 = bArr3[4] & 252;
                    }
                    this.f35130h = (int) ((((long) ((((i13 >> 2) | i12) + 1) * 32)) * 1000000) / ((long) this.f35131i.f9438z));
                    xVar2.A(0);
                    this.f35126d.a(18, xVar2);
                    this.f35127e = 2;
                }
            } else {
                if (i15 != 2) {
                    throw new IllegalStateException();
                }
                int iMin3 = Math.min(xVar.a(), this.j - this.f35128f);
                this.f35126d.a(iMin3, xVar);
                int i32 = this.f35128f + iMin3;
                this.f35128f = i32;
                int i33 = this.j;
                if (i32 == i33) {
                    long j = this.f35132k;
                    if (j != -9223372036854775807L) {
                        this.f35126d.d(j, 1, i33, 0, null);
                        this.f35132k += this.f35130h;
                    }
                    this.f35127e = 0;
                }
            }
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35125c = cVar.f35087e;
        cVar.b();
        this.f35126d = jVar.b(cVar.f35086d, 1);
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35132k = j;
        }
    }
}
