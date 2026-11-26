package s5;

import d7.p;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f32520a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f32521b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final w.a f32522c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f32523d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f32524e;

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:14:0x0029  */
    public k(boolean z10, String str, int i10, byte[] bArr, int i11, int i12, byte[] bArr2) {
        byte b10 = 0;
        int i13 = 1;
        d7.a.b((i10 == 0) ^ (bArr2 == null));
        this.f32520a = z10;
        this.f32521b = str;
        this.f32523d = i10;
        this.f32524e = bArr2;
        if (str != null) {
            switch (str.hashCode()) {
                case 3046605:
                    if (!str.equals("cbc1")) {
                        b10 = -1;
                    }
                    break;
                case 3046671:
                    if (!str.equals("cbcs")) {
                        b10 = -1;
                    } else {
                        b10 = 1;
                    }
                    break;
                case 3049879:
                    if (!str.equals("cenc")) {
                        b10 = -1;
                    } else {
                        b10 = 2;
                    }
                    break;
                case 3049895:
                    if (!str.equals("cens")) {
                        b10 = -1;
                    } else {
                        b10 = 3;
                    }
                    break;
                default:
                    b10 = -1;
                    break;
            }
            switch (b10) {
                case 0:
                case 1:
                    i13 = 2;
                    break;
                case 2:
                case 3:
                    break;
                default:
                    p.f("TrackEncryptionBox", "Unsupported protection scheme type '" + str + "'. Assuming AES-CTR crypto mode.");
                    break;
            }
        }
        this.f32522c = new w.a(i13, i11, bArr, i12);
    }
}
