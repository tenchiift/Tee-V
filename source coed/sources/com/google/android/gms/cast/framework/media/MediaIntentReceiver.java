package com.google.android.gms.cast.framework.media;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.KeyEvent;
import androidx.annotation.RecentlyNonNull;
import j7.b;
import j7.c;
import j7.f;
import j7.g;
import k7.d;
import k7.l;
import k7.m;

/* JADX INFO: loaded from: classes.dex */
public class MediaIntentReceiver extends BroadcastReceiver {

    @RecentlyNonNull
    public static final String ACTION_DISCONNECT = "com.google.android.gms.cast.framework.action.DISCONNECT";

    @RecentlyNonNull
    public static final String ACTION_FORWARD = "com.google.android.gms.cast.framework.action.FORWARD";

    @RecentlyNonNull
    public static final String ACTION_REWIND = "com.google.android.gms.cast.framework.action.REWIND";

    @RecentlyNonNull
    public static final String ACTION_SKIP_NEXT = "com.google.android.gms.cast.framework.action.SKIP_NEXT";

    @RecentlyNonNull
    public static final String ACTION_SKIP_PREV = "com.google.android.gms.cast.framework.action.SKIP_PREV";

    @RecentlyNonNull
    public static final String ACTION_STOP_CASTING = "com.google.android.gms.cast.framework.action.STOP_CASTING";

    @RecentlyNonNull
    public static final String ACTION_TOGGLE_PLAYBACK = "com.google.android.gms.cast.framework.action.TOGGLE_PLAYBACK";

    @RecentlyNonNull
    public static final String EXTRA_SKIP_STEP_MS = "googlecast-extra_skip_step_ms";

    private static d getRemoteMediaClient(c cVar) {
        if (cVar == null || !cVar.c()) {
            return null;
        }
        return cVar.i();
    }

    private void seek(c cVar, long j) {
        d remoteMediaClient;
        if (j == 0 || (remoteMediaClient = getRemoteMediaClient(cVar)) == null || remoteMediaClient.l() || remoteMediaClient.p()) {
            return;
        }
        remoteMediaClient.r(remoteMediaClient.d() + j);
    }

    private void togglePlayback(c cVar) {
        d remoteMediaClient = getRemoteMediaClient(cVar);
        if (remoteMediaClient == null) {
            return;
        }
        remoteMediaClient.t();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // android.content.BroadcastReceiver
    public void onReceive(@RecentlyNonNull Context context, @RecentlyNonNull Intent intent) {
        g gVarB;
        f fVarD;
        String action = intent.getAction();
        if (action == null || (fVarD = (gVarB = b.c(context).b()).d()) == null) {
            return;
        }
        switch (action.hashCode()) {
            case -1699820260:
                if (action.equals(ACTION_REWIND)) {
                    onReceiveActionRewind(fVarD, intent.getLongExtra(EXTRA_SKIP_STEP_MS, 0L));
                    return;
                }
                break;
            case -945151566:
                if (action.equals(ACTION_SKIP_NEXT)) {
                    onReceiveActionSkipNext(fVarD);
                    return;
                }
                break;
            case -945080078:
                if (action.equals(ACTION_SKIP_PREV)) {
                    onReceiveActionSkipPrev(fVarD);
                    return;
                }
                break;
            case -668151673:
                if (action.equals(ACTION_STOP_CASTING)) {
                    gVarB.b(true);
                    return;
                }
                break;
            case -124479363:
                if (action.equals(ACTION_DISCONNECT)) {
                    gVarB.b(false);
                    return;
                }
                break;
            case 235550565:
                if (action.equals(ACTION_TOGGLE_PLAYBACK)) {
                    onReceiveActionTogglePlayback(fVarD);
                    return;
                }
                break;
            case 1362116196:
                if (action.equals(ACTION_FORWARD)) {
                    onReceiveActionForward(fVarD, intent.getLongExtra(EXTRA_SKIP_STEP_MS, 0L));
                    return;
                }
                break;
            case 1997055314:
                if (action.equals("android.intent.action.MEDIA_BUTTON")) {
                    onReceiveActionMediaButton(fVarD, intent);
                    return;
                }
                break;
        }
        onReceiveOtherAction(context, action, intent);
    }

    public void onReceiveActionForward(@RecentlyNonNull f fVar, long j) {
        if (fVar instanceof c) {
            seek((c) fVar, j);
        }
    }

    public void onReceiveActionMediaButton(@RecentlyNonNull f fVar, @RecentlyNonNull Intent intent) {
        if ((fVar instanceof c) && intent.hasExtra("android.intent.extra.KEY_EVENT")) {
            Bundle extras = intent.getExtras();
            t7.g.f(extras);
            KeyEvent keyEvent = (KeyEvent) extras.get("android.intent.extra.KEY_EVENT");
            if (keyEvent != null && keyEvent.getAction() == 0 && keyEvent.getKeyCode() == 85) {
                togglePlayback((c) fVar);
            }
        }
    }

    public void onReceiveActionRewind(@RecentlyNonNull f fVar, long j) {
        if (fVar instanceof c) {
            seek((c) fVar, -j);
        }
    }

    public void onReceiveActionSkipNext(@RecentlyNonNull f fVar) {
        d remoteMediaClient;
        if (!(fVar instanceof c) || (remoteMediaClient = getRemoteMediaClient((c) fVar)) == null || remoteMediaClient.p()) {
            return;
        }
        t7.g.b("Must be called from the main thread.");
        if (remoteMediaClient.A()) {
            d.B(new m(remoteMediaClient));
        } else {
            d.u();
        }
    }

    public void onReceiveActionSkipPrev(@RecentlyNonNull f fVar) {
        d remoteMediaClient;
        if (!(fVar instanceof c) || (remoteMediaClient = getRemoteMediaClient((c) fVar)) == null || remoteMediaClient.p()) {
            return;
        }
        t7.g.b("Must be called from the main thread.");
        if (remoteMediaClient.A()) {
            d.B(new l(remoteMediaClient));
        } else {
            d.u();
        }
    }

    public void onReceiveActionTogglePlayback(@RecentlyNonNull f fVar) {
        if (fVar instanceof c) {
            togglePlayback((c) fVar);
        }
    }

    public void onReceiveOtherAction(Context context, @RecentlyNonNull String str, @RecentlyNonNull Intent intent) {
    }

    @Deprecated
    public void onReceiveOtherAction(@RecentlyNonNull String str, @RecentlyNonNull Intent intent) {
        onReceiveOtherAction(null, str, intent);
    }
}
