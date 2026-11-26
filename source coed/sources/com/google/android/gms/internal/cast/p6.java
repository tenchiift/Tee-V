package com.google.android.gms.internal.cast;

import com.ctc.wstx.io.CharsetNames;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class p6 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Charset f11107a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final byte[] f11108b;

    static {
        Charset.forName(CharsetNames.CS_US_ASCII);
        f11107a = Charset.forName("UTF-8");
        Charset.forName(CharsetNames.CS_ISO_LATIN1);
        byte[] bArr = new byte[0];
        f11108b = bArr;
        ByteBuffer.wrap(bArr);
    }

    public static int a(long j) {
        return (int) (j ^ (j >>> 32));
    }

    public static i6 b(Object obj, Object obj2) {
        g6 g6VarN = ((i7) obj).n();
        i7 i7Var = (i7) obj2;
        if (!g6VarN.f11004a.getClass().isInstance(i7Var)) {
            throw new IllegalArgumentException("mergeFrom(MessageLite) can only merge messages of the same type.");
        }
        g6VarN.c((i6) ((n5) i7Var));
        return g6VarN.e();
    }
}
