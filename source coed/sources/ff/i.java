package ff;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public interface i {

    public static final class a {
        public static ff.a a(String str, String str2) {
            return new ff.a(str, str2.getBytes(xc.a.f36811b));
        }
    }

    long getContentLength();

    String getContentType();

    void writeTo(OutputStream outputStream) throws IOException;
}
