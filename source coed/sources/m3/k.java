package m3;

import java.io.IOException;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.Response;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Callback, pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Call f28040a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final zc.i f28041b;

    public k(Call call, zc.i iVar) {
        this.f28040a = call;
        this.f28041b = iVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        try {
            this.f28040a.cancel();
        } catch (Throwable unused) {
        }
        return cc.r.f5602a;
    }

    @Override // okhttp3.Callback
    public final void onFailure(Call call, IOException iOException) {
        if (call.isCanceled()) {
            return;
        }
        this.f28041b.resumeWith(new cc.k.a(iOException));
    }

    @Override // okhttp3.Callback
    public final void onResponse(Call call, Response response) {
        this.f28041b.resumeWith(response);
    }
}
