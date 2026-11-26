package j7;

import android.app.Activity;
import android.os.RemoteException;
import androidx.annotation.RecentlyNonNull;
import androidx.mediarouter.app.MediaRouteButton;
import com.google.android.gms.internal.cast.c2;
import com.google.android.gms.internal.cast.c3;
import java.lang.ref.WeakReference;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ArrayList f25568a;

    static {
        t7.g.d("CastButtonFactory", "The log tag cannot be null or empty.");
        new ArrayList();
        f25568a = new ArrayList();
    }

    public static void a(@RecentlyNonNull Activity activity, @RecentlyNonNull MediaRouteButton mediaRouteButton) {
        androidx.mediarouter.media.v vVarB;
        t7.g.b("Must be called from the main thread.");
        if (mediaRouteButton != null) {
            t7.g.b("Must be called from the main thread.");
            b bVarD = b.d(activity);
            if (bVarD != null) {
                t7.g.b("Must be called from the main thread.");
                try {
                    vVarB = androidx.mediarouter.media.v.b(bVarD.f25573b.h());
                } catch (RemoteException unused) {
                    b.f25570h.b("Unable to call %s on %s.", "getMergedSelectorAsBundle", l0.class.getSimpleName());
                    vVarB = null;
                }
                if (vVarB != null) {
                    mediaRouteButton.setRouteSelector(vVarB);
                }
            }
            f25568a.add(new WeakReference(mediaRouteButton));
        }
        c3.a(c2.CAST_DEFAULT_MEDIA_ROUTER_DIALOG);
    }
}
