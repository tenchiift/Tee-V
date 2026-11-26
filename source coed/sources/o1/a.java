package o1;

import android.app.Notification;
import android.media.session.MediaSession;
import android.support.v4.media.session.MediaSessionCompat;
import h0.o;
import h0.p;

/* JADX INFO: loaded from: classes.dex */
public final class a extends o {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int[] f29255b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public MediaSessionCompat.Token f29256c;

    @Override // h0.o
    public final void a(p pVar) {
        Notification.Builder builder = pVar.f23651a;
        Notification.MediaStyle mediaStyle = new Notification.MediaStyle();
        int[] iArr = this.f29255b;
        if (iArr != null) {
            mediaStyle.setShowActionsInCompactView(iArr);
        }
        MediaSessionCompat.Token token = this.f29256c;
        if (token != null) {
            mediaStyle.setMediaSession((MediaSession.Token) token.f1187b);
        }
        builder.setStyle(mediaStyle);
    }
}
