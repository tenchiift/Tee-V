package ag;

import android.content.Context;
import android.content.Intent;
import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public final class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Context f613a;

    public o(Context context) {
        this.f613a = context;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            Context context = this.f613a;
            Intent intent = new Intent();
            intent.setAction("android.os.storage.action.MANAGE_STORAGE");
            intent.addFlags(268435456);
            intent.putExtra("android.os.storage.extra.REQUESTED_BYTES", (int) (((double) aw.cn) * 1.5d));
            context.startActivity(intent);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
