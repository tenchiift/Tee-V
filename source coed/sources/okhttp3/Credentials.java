package okhttp3;

import androidx.appcompat.widget.y;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import vd.h;

/* JADX INFO: loaded from: classes3.dex */
public final class Credentials {
    public static final Credentials INSTANCE = new Credentials();

    private Credentials() {
    }

    public static final String basic(String str, String str2) {
        return basic$default(str, str2, null, 4, null);
    }

    public static final String basic(String str, String str2, Charset charset) {
        return y.e("Basic ", new h((str + ':' + str2).getBytes(charset)).k());
    }

    public static /* synthetic */ String basic$default(String str, String str2, Charset charset, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            charset = StandardCharsets.ISO_8859_1;
        }
        return basic(str, str2, charset);
    }
}
