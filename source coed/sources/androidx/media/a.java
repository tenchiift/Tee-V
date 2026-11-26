package androidx.media;

import android.os.Bundle;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;
import androidx.appcompat.app.r;
import androidx.media.MediaBrowserServiceCompat.b;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.h f3053a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f3054b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f3055c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f3056d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ MediaBrowserServiceCompat.f f3057e;

    public a(int i10, int i11, Bundle bundle, MediaBrowserServiceCompat.f fVar, MediaBrowserServiceCompat.h hVar, String str) {
        this.f3057e = fVar;
        this.f3053a = hVar;
        this.f3054b = str;
        this.f3055c = i10;
        this.f3056d = i11;
    }

    @Override // java.lang.Runnable
    public final void run() {
        MediaBrowserServiceCompat.h hVar = this.f3053a;
        Messenger messenger = hVar.f3051a;
        IBinder binder = messenger.getBinder();
        MediaBrowserServiceCompat.f fVar = this.f3057e;
        MediaBrowserServiceCompat.this.f3031d.remove(binder);
        MediaBrowserServiceCompat mediaBrowserServiceCompat = MediaBrowserServiceCompat.this;
        int i10 = this.f3055c;
        int i11 = this.f3056d;
        String str = this.f3054b;
        mediaBrowserServiceCompat.new b(str, i10, i11, hVar);
        mediaBrowserServiceCompat.a();
        StringBuilder sbB = r.b("No root for client ", str, " from service ");
        sbB.append(a.class.getName());
        Log.i("MBServiceCompat", sbB.toString());
        try {
            Message messageObtain = Message.obtain();
            messageObtain.what = 2;
            messageObtain.arg1 = 2;
            messageObtain.setData(null);
            messenger.send(messageObtain);
        } catch (RemoteException unused) {
            Log.w("MBServiceCompat", "Calling onConnectFailed() failed. Ignoring. pkg=".concat(str));
        }
    }
}
