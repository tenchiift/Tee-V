package androidx.mediarouter.media;

import android.content.Context;
import com.applovin.impl.communicator.CommunicatorMessageImpl;
import com.applovin.impl.i1;
import com.applovin.impl.n4;
import com.applovin.impl.sdk.AppLovinBroadcastManager;
import com.google.android.exoplayer2.source.dash.DashMediaSource;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3396a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f3397b;

    public /* synthetic */ c0(Object obj, int i10) {
        this.f3396a = i10;
        this.f3397b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f3396a) {
            case 0:
                ((w.e) this.f3397b).b();
                break;
            case 1:
                AppLovinBroadcastManager.sendBroadcastSync((CommunicatorMessageImpl) this.f3397b, null);
                break;
            case 2:
                i1.b((Context) this.f3397b);
                break;
            case 3:
                ((n4) this.f3397b).l();
                break;
            case 4:
                ((DashMediaSource) this.f3397b).z();
                break;
            default:
                tf.h.a((com.applovin.adview.a) this.f3397b);
                break;
        }
    }
}
