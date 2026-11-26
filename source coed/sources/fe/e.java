package fe;

import java.io.IOException;
import java.security.spec.InvalidKeySpecException;

/* JADX INFO: loaded from: classes.dex */
public class e extends IOException {

    public static class a extends e {
    }

    public static class b extends e {
        public b(IOException iOException) {
            super("Malformed data", iOException);
        }
    }

    public static final class c extends e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int f22834a = 0;
    }

    public static class d extends e {
        public d(InvalidKeySpecException invalidKeySpecException) {
            super("Invalid key spec", invalidKeySpecException);
        }
    }

    public e(ce.b bVar, String str) {
        super(a9.a.e("Validation of request to ", String.valueOf(bVar), " failed: ", str));
    }
}
