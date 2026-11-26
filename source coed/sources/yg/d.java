package yg;

import android.content.Context;
import android.content.Intent;
import cc.n;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.MainActivity;
import vh.p;

/* JADX INFO: loaded from: classes4.dex */
public final class d extends b {
    @Override // yg.b
    public final boolean a() {
        n nVar = p.f35950a;
        return p.k();
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        MainActivity mainActivity;
        String action = intent.getAction();
        if (action != null && action.hashCode() == -2128145023 && action.equals("android.intent.action.SCREEN_OFF")) {
            boolean z10 = MainActivity.f33393p;
            WeakReference<MainActivity> weakReference = MainActivity.f33395r;
            if (weakReference == null || (mainActivity = weakReference.get()) == null) {
                return;
            }
            mainActivity.f33398o = true;
        }
    }
}
