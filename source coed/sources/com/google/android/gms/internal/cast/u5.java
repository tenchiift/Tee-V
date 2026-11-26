package com.google.android.gms.internal.cast;

import java.io.IOException;
import java.io.Serializable;
import java.nio.charset.Charset;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public abstract class u5 implements Iterable, Serializable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final t5 f11199b = new t5(p6.f11108b);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f11200a = 0;

    static {
        int i10 = p5.f11106a;
    }

    public static void B(int i10) {
        if (((i10 - 47) | 47) >= 0) {
            return;
        }
        StringBuilder sb2 = new StringBuilder(37);
        sb2.append("End index: 47 >= ");
        sb2.append(i10);
        throw new IndexOutOfBoundsException(sb2.toString());
    }

    public abstract boolean A();

    public abstract byte a(int i10);

    public abstract byte b(int i10);

    public final int hashCode() {
        int iV = this.f11200a;
        if (iV == 0) {
            int iU = u();
            iV = v(iU, iU);
            if (iV == 0) {
                iV = 1;
            }
            this.f11200a = iV;
        }
        return iV;
    }

    @Override // java.lang.Iterable
    public final /* synthetic */ Iterator iterator() {
        return new q5(this);
    }

    public final String toString() {
        Locale locale = Locale.ROOT;
        String hexString = Integer.toHexString(System.identityHashCode(this));
        int iU = u();
        String strA = u() <= 50 ? r1.a(this) : r1.a(x()).concat("...");
        StringBuilder sb2 = new StringBuilder("<ByteString@");
        sb2.append(hexString);
        sb2.append(" size=");
        sb2.append(iU);
        sb2.append(" contents=\"");
        return a0.a.c(sb2, strA, "\">");
    }

    public abstract int u();

    public abstract int v(int i10, int i11);

    public abstract t5 x();

    public abstract String y(Charset charset);

    public abstract void z(x5 x5Var) throws IOException;
}
