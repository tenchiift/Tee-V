package d7;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class v {
    public static void a(Context context, String str) {
        if (j0.f21513a >= 26) {
            NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
            notificationManager.getClass();
            notificationManager.createNotificationChannel(new NotificationChannel(str, context.getString(R.string.menu_live), 2));
        }
    }
}
