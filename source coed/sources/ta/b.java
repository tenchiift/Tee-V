package ta;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import oa.h;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        h hVar;
        if (intent.getAction() == "android.media.action.HDMI_AUDIO_PLUG") {
            int intExtra = intent.getIntExtra("android.media.extra.AUDIO_PLUG_STATE", -1);
            if (intExtra == 0) {
                hVar = h.f29779a;
            } else if (intExtra != 1) {
                return;
            } else {
                hVar = h.f29780b;
            }
            c.f34416a = hVar;
        }
    }
}
