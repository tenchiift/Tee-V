package d7;

import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class y implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21584a;

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f21584a) {
            case 0:
                return ((a0.a) obj).f21462a - ((a0.a) obj2).f21462a;
            default:
                byte[] bArr = (byte[]) obj;
                byte[] bArr2 = (byte[]) obj2;
                if (bArr.length != bArr2.length) {
                    return bArr.length - bArr2.length;
                }
                int i10 = 0;
                while (true) {
                    if (i10 >= bArr.length) {
                        return 0;
                    }
                    byte b10 = bArr[i10];
                    byte b11 = bArr2[i10];
                    if (b10 != b11) {
                        return b10 - b11;
                    }
                    i10++;
                }
                break;
        }
    }
}
