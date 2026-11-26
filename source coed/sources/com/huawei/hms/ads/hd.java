package com.huawei.hms.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioManager;
import com.unity3d.services.core.device.MimeTypes;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class hd {
    public static final float Code = -1.0f;
    private static final String I = "android.media.VOLUME_CHANGED_ACTION";
    private static final String V = "VolumeChangeObserver";
    private static final String Z = "android.media.EXTRA_VOLUME_STREAM_TYPE";
    private b B;
    private a C;
    private boolean D = false;
    private AudioManager F;
    private Context S;

    public static class a extends BroadcastReceiver {
        private WeakReference<hd> Code;

        public a(hd hdVar) {
            this.Code = new WeakReference<>(hdVar);
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            b bVarI;
            try {
                if (!"android.media.VOLUME_CHANGED_ACTION".equals(intent.getAction()) || intent.getIntExtra(hd.Z, 0) != 3) {
                    if (intent.getIntExtra(hd.Z, 0) != 1) {
                        return;
                    }
                }
                hd hdVar = this.Code.get();
                if (hdVar == null || (bVarI = hdVar.I()) == null) {
                    return;
                }
                bVarI.Code();
            } catch (Throwable th2) {
                androidx.appcompat.widget.x.g("onReceive error:", hd.V, th2);
            }
        }
    }

    public interface b {
        void Code();
    }

    public hd(Context context) {
        this.S = context;
        this.F = (AudioManager) context.getApplicationContext().getSystemService(MimeTypes.BASE_TYPE_AUDIO);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public b I() {
        return this.B;
    }

    public float Code(boolean z10) {
        AudioManager audioManager = this.F;
        if (audioManager != null) {
            return he.Code(audioManager, z10);
        }
        return 0.0f;
    }

    public void Code() {
        if (this.C == null) {
            this.C = new a(this);
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.media.VOLUME_CHANGED_ACTION");
            try {
                this.S.registerReceiver(this.C, intentFilter);
            } catch (Exception e10) {
                ex.V(V, "registerReceiver, ".concat(e10.getClass().getSimpleName()));
            }
            this.D = true;
        }
    }

    public void Code(b bVar) {
        this.B = bVar;
    }

    public void V() {
        if (this.D) {
            try {
                this.S.unregisterReceiver(this.C);
            } catch (Exception e10) {
                ex.V(V, "unregisterReceiver, ".concat(e10.getClass().getSimpleName()));
            }
            this.B = null;
            this.D = false;
        }
    }
}
