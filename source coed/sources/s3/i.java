package s3;

import android.util.Base64;

/* JADX INFO: loaded from: classes.dex */
public abstract class i {
    public abstract String a();

    public abstract byte[] b();

    public abstract p3.c c();

    public final String toString() {
        String strA = a();
        p3.c cVarC = c();
        String strEncodeToString = b() == null ? "" : Base64.encodeToString(b(), 2);
        StringBuilder sb2 = new StringBuilder("TransportContext(");
        sb2.append(strA);
        sb2.append(", ");
        sb2.append(cVarC);
        sb2.append(", ");
        return a0.a.c(sb2, strEncodeToString, ")");
    }
}
