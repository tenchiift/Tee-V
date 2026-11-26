package e8;

import android.content.Context;
import com.google.android.gms.appset.AppSetIdClient;
import com.google.android.gms.appset.AppSetIdInfo;
import com.google.android.gms.tasks.Task;

/* JADX INFO: loaded from: classes.dex */
public final class n implements AppSetIdClient {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l f22452a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final i f22453b;

    public n(Context context) {
        i iVar;
        this.f22452a = new l(context, q7.d.f31441b);
        synchronized (i.class) {
            try {
                if (i.f22444d == null) {
                    i.f22444d = new i(context.getApplicationContext());
                }
                iVar = i.f22444d;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        this.f22453b = iVar;
    }

    @Override // com.google.android.gms.appset.AppSetIdClient
    public final Task<AppSetIdInfo> getAppSetIdInfo() {
        return this.f22452a.getAppSetIdInfo().continueWithTask(new m(this));
    }
}
