package androidx.work.impl.diagnostics;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import androidx.work.impl.workers.DiagnosticsWorker;
import k2.k;
import k2.m;
import l2.j;

/* JADX INFO: loaded from: classes.dex */
public class DiagnosticsReceiver extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f4307a = k.e("DiagnosticsRcvr");

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if (intent == null) {
            return;
        }
        k.c().a(new Throwable[0]);
        try {
            j.c(context).a(new m.a(DiagnosticsWorker.class).a());
        } catch (IllegalStateException e10) {
            k.c().b(f4307a, "WorkManager is not initialized", e10);
        }
    }
}
