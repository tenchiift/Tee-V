package h0;

import android.app.Notification;

/* JADX INFO: loaded from: classes.dex */
public final class l extends o {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public CharSequence f23628b;

    @Override // h0.o
    public final void a(p pVar) {
        new Notification.BigTextStyle(pVar.f23651a).setBigContentTitle(null).bigText(this.f23628b);
    }

    @Override // h0.o
    public final String b() {
        return "androidx.core.app.NotificationCompat$BigTextStyle";
    }
}
