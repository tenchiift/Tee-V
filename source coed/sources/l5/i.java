package l5;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface i extends c7.g {
    boolean b(byte[] bArr, int i10, int i11, boolean z10) throws IOException;

    void d();

    boolean e(byte[] bArr, int i10, int i11, boolean z10) throws IOException;

    void f(int i10, byte[] bArr, int i11) throws IOException;

    long getLength();

    long getPosition();

    long i();

    void k(int i10) throws IOException;

    int l(int i10, byte[] bArr, int i11) throws IOException;

    void n(int i10) throws IOException;

    boolean o(int i10, boolean z10) throws IOException;

    int p() throws IOException;

    void readFully(byte[] bArr, int i10, int i11) throws IOException;
}
