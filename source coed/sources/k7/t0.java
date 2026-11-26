package k7;

import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.cast.framework.media.MediaNotificationService;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class t0 extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaNotificationService f26389a;

    public t0(MediaNotificationService mediaNotificationService) {
        this.f26389a = mediaNotificationService;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        boolean zC;
        PendingIntent activities;
        ComponentName componentName = (ComponentName) intent.getParcelableExtra("targetActivity");
        t7.g.f(componentName);
        Intent intent2 = new Intent();
        intent2.setComponent(componentName);
        MediaNotificationService mediaNotificationService = this.f26389a;
        j7.b bVar = mediaNotificationService.f10564o;
        bVar.getClass();
        t7.g.b("Must be called from the main thread.");
        try {
            zC = bVar.f25573b.C();
        } catch (RemoteException unused) {
            j7.b.f25570h.b("Unable to call %s on %s.", "hasActivityInRecents", j7.l0.class.getSimpleName());
            zC = false;
        }
        if (zC) {
            intent2.setFlags(603979776);
            activities = PendingIntent.getActivity(context, 1, intent2, com.google.android.gms.internal.cast.h0.f11012a | 134217728);
        } else {
            ArrayList arrayList = new ArrayList();
            int size = arrayList.size();
            try {
                for (Intent intentA = h0.j.a(mediaNotificationService, componentName); intentA != null; intentA = h0.j.a(mediaNotificationService, intentA.getComponent())) {
                    arrayList.add(size, intentA);
                }
                arrayList.add(intent2);
                int i10 = com.google.android.gms.internal.cast.h0.f11012a | 134217728;
                if (arrayList.isEmpty()) {
                    throw new IllegalStateException("No intents added to TaskStackBuilder; cannot getPendingIntent");
                }
                Intent[] intentArr = (Intent[]) arrayList.toArray(new Intent[0]);
                intentArr[0] = new Intent(intentArr[0]).addFlags(268484608);
                activities = PendingIntent.getActivities(mediaNotificationService, 1, intentArr, i10, null);
            } catch (PackageManager.NameNotFoundException e10) {
                Log.e("TaskStackBuilder", "Bad ComponentName while traversing activity parent metadata");
                throw new IllegalArgumentException(e10);
            }
        }
        try {
            t7.g.f(activities);
            activities.send(context, 1, new Intent().setFlags(268435456));
        } catch (PendingIntent.CanceledException unused2) {
            MediaNotificationService.f10549q.b("Sending PendingIntent failed", new Object[0]);
        }
    }
}
