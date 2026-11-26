package okhttp3;

import java.io.IOException;
import vd.j0;

/* JADX INFO: loaded from: classes3.dex */
public interface Call extends Cloneable {

    public interface Factory {
        Call newCall(Request request);
    }

    void cancel();

    Call clone();

    void enqueue(Callback callback);

    Response execute() throws IOException;

    boolean isCanceled();

    boolean isExecuted();

    Request request();

    j0 timeout();
}
