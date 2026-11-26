package k2;

import android.app.Notification;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f26167a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f26168b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Notification f26169c;

    public g(int i10, Notification notification, int i11) {
        this.f26167a = i10;
        this.f26169c = notification;
        this.f26168b = i11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || g.class != obj.getClass()) {
            return false;
        }
        g gVar = (g) obj;
        if (this.f26167a == gVar.f26167a && this.f26168b == gVar.f26168b) {
            return this.f26169c.equals(gVar.f26169c);
        }
        return false;
    }

    public final int hashCode() {
        return this.f26169c.hashCode() + (((this.f26167a * 31) + this.f26168b) * 31);
    }

    public final String toString() {
        return "ForegroundInfo{mNotificationId=" + this.f26167a + ", mForegroundServiceType=" + this.f26168b + ", mNotification=" + this.f26169c + '}';
    }
}
