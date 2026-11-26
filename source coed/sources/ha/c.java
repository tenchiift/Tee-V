package ha;

import com.huawei.opendevice.open.BaseWebActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class c implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ BaseWebActivity f23873a;

    public c(BaseWebActivity baseWebActivity) {
        this.f23873a = baseWebActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f23873a.b();
    }
}
