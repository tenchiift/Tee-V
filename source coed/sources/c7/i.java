package c7;

import android.net.Uri;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public interface i extends g {

    public interface a {
        i a();
    }

    Map<String, List<String>> c();

    void close() throws IOException;

    Uri getUri();

    void h(c0 c0Var);

    long m(l lVar) throws IOException;
}
