package androidx.browser.customtabs;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import b.f;

/* JADX INFO: loaded from: classes.dex */
public class PostMessageService extends Service {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f2196a;

    public class a extends f.a {
    }

    public PostMessageService() {
        a aVar = new a();
        aVar.attachInterface(aVar, f.f4334x);
        this.f2196a = aVar;
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        return this.f2196a;
    }
}
