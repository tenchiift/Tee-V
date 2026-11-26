package q7;

import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public abstract class t extends r {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final WeakReference<byte[]> f31453c = new WeakReference<>(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public WeakReference<byte[]> f31454b;

    public t(byte[] bArr) {
        super(bArr);
        this.f31454b = f31453c;
    }

    @Override // q7.r
    public final byte[] t1() {
        byte[] bArrU1;
        synchronized (this) {
            try {
                bArrU1 = this.f31454b.get();
                if (bArrU1 == null) {
                    bArrU1 = u1();
                    this.f31454b = new WeakReference<>(bArrU1);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return bArrU1;
    }

    public abstract byte[] u1();
}
