package l7;

import android.content.Intent;
import android.support.v4.media.session.MediaSessionCompat;
import android.view.KeyEvent;

/* JADX INFO: loaded from: classes.dex */
public final class h extends MediaSessionCompat.a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ i f27510f;

    public h(i iVar) {
        this.f27510f = iVar;
    }

    @Override // android.support.v4.media.session.MediaSessionCompat.a
    public final void B() {
        this.f27510f.f27520i.t();
    }

    @Override // android.support.v4.media.session.MediaSessionCompat.a
    public final void X(long j) {
        this.f27510f.f27520i.s(new i7.e(j, false));
    }

    @Override // android.support.v4.media.session.MediaSessionCompat.a
    public final boolean y(Intent intent) {
        KeyEvent keyEvent = (KeyEvent) intent.getParcelableExtra("android.intent.extra.KEY_EVENT");
        if (keyEvent == null) {
            return true;
        }
        if (keyEvent.getKeyCode() != 127 && keyEvent.getKeyCode() != 126) {
            return true;
        }
        this.f27510f.f27520i.t();
        return true;
    }

    @Override // android.support.v4.media.session.MediaSessionCompat.a
    public final void z() {
        this.f27510f.f27520i.t();
    }
}
