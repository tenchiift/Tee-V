package bootr;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import cc.n;
import kg.a;
import kg.g3;
import og.b0;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.b;
import vh.p;

/* JADX INFO: loaded from: classes.dex */
public final class BootUtils extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        String action = intent.getAction();
        if (action != null) {
            int iHashCode = action.hashCode();
            if (iHashCode != -1787487905) {
                if (iHashCode != 798292259 || !action.equals("android.intent.action.BOOT_COMPLETED")) {
                    return;
                }
            } else if (!action.equals("android.intent.action.QUICKBOOT_POWERON")) {
                return;
            }
            if (g3.f26701k3.l(false)) {
                b bVar = b.f33462g;
                if (b.a.a().i().f568a <= 0 && a.f26501h) {
                    n nVar = p.f35950a;
                    if (!p.i() || g3.f26717n1.l(false)) {
                        try {
                            context.startActivity(new Intent(context, (Class<?>) MainActivity.class).addFlags(268435456));
                        } catch (Exception e10) {
                            b0.b(e10);
                        }
                    }
                }
            }
        }
    }
}
