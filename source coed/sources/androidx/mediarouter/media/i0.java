package androidx.mediarouter.media;

import android.media.MediaRouter;
import android.os.Bundle;
import android.os.Parcelable;
import java.util.ArrayList;
import org.videolan.libvlc.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public class i0 extends MediaRouter.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v0.b f3424a;

    public i0(v0.b bVar) {
        this.f3424a = bVar;
    }

    @Override // android.media.MediaRouter.Callback
    public final void onRouteAdded(MediaRouter mediaRouter, MediaRouter.RouteInfo routeInfo) {
        v0.b bVar = this.f3424a;
        if (bVar.j(routeInfo)) {
            bVar.t();
        }
    }

    @Override // android.media.MediaRouter.Callback
    public final void onRouteChanged(MediaRouter mediaRouter, MediaRouter.RouteInfo routeInfo) {
        int iK;
        v0.b bVar = this.f3424a;
        bVar.getClass();
        if (v0.b.o(routeInfo) != null || (iK = bVar.k(routeInfo)) < 0) {
            return;
        }
        v0.b.C0033b c0033b = bVar.f3547q.get(iK);
        String str = c0033b.f3551b;
        CharSequence name = ((MediaRouter.RouteInfo) c0033b.f3550a).getName(bVar.f3440a);
        n.a aVar = new n.a(str, name != null ? name.toString() : "");
        bVar.p(c0033b, aVar);
        c0033b.f3552c = aVar.b();
        bVar.t();
    }

    @Override // android.media.MediaRouter.Callback
    public final void onRouteGrouped(MediaRouter mediaRouter, MediaRouter.RouteInfo routeInfo, MediaRouter.RouteGroup routeGroup, int i10) {
        this.f3424a.getClass();
    }

    @Override // android.media.MediaRouter.Callback
    public final void onRouteRemoved(MediaRouter mediaRouter, MediaRouter.RouteInfo routeInfo) {
        int iK;
        v0.b bVar = this.f3424a;
        bVar.getClass();
        if (v0.b.o(routeInfo) != null || (iK = bVar.k(routeInfo)) < 0) {
            return;
        }
        bVar.f3547q.remove(iK);
        bVar.t();
    }

    @Override // android.media.MediaRouter.Callback
    public final void onRouteSelected(MediaRouter mediaRouter, int i10, MediaRouter.RouteInfo routeInfo) {
        w.g gVarA;
        v0.b bVar = this.f3424a;
        if (routeInfo != ((MediaRouter) bVar.j).getSelectedRoute(8388611)) {
            return;
        }
        v0.b.c cVarO = v0.b.o(routeInfo);
        if (cVarO != null) {
            w.g gVar = cVarO.f3553a;
            gVar.getClass();
            w.b();
            w.f3556d.h(gVar, 3);
            return;
        }
        int iK = bVar.k(routeInfo);
        if (iK >= 0) {
            v0.b.C0033b c0033b = bVar.f3547q.get(iK);
            w.d dVar = bVar.f3540i;
            String str = c0033b.f3551b;
            dVar.f3572k.removeMessages(MediaPlayer.Event.Stopped);
            w.f fVarD = dVar.d(dVar.f3573l);
            if (fVarD == null || (gVarA = fVarD.a(str)) == null) {
                return;
            }
            w.b();
            w.f3556d.h(gVarA, 3);
        }
    }

    @Override // android.media.MediaRouter.Callback
    public final void onRouteUngrouped(MediaRouter mediaRouter, MediaRouter.RouteInfo routeInfo, MediaRouter.RouteGroup routeGroup) {
        this.f3424a.getClass();
    }

    @Override // android.media.MediaRouter.Callback
    public final void onRouteUnselected(MediaRouter mediaRouter, int i10, MediaRouter.RouteInfo routeInfo) {
        this.f3424a.getClass();
    }

    @Override // android.media.MediaRouter.Callback
    public final void onRouteVolumeChanged(MediaRouter mediaRouter, MediaRouter.RouteInfo routeInfo) {
        int iK;
        v0.b bVar = this.f3424a;
        bVar.getClass();
        if (v0.b.o(routeInfo) != null || (iK = bVar.k(routeInfo)) < 0) {
            return;
        }
        v0.b.C0033b c0033b = bVar.f3547q.get(iK);
        int volume = routeInfo.getVolume();
        if (volume != c0033b.f3552c.f()) {
            n nVar = c0033b.f3552c;
            if (nVar == null) {
                throw new IllegalArgumentException("descriptor must not be null");
            }
            Bundle bundle = new Bundle(nVar.f3426a);
            ArrayList<String> arrayList = !nVar.b().isEmpty() ? new ArrayList<>(nVar.b()) : null;
            nVar.a();
            ArrayList<? extends Parcelable> arrayList2 = nVar.f3428c.isEmpty() ? null : new ArrayList<>(nVar.f3428c);
            bundle.putInt("volume", volume);
            if (arrayList2 != null) {
                bundle.putParcelableArrayList("controlFilters", arrayList2);
            }
            if (arrayList != null) {
                bundle.putStringArrayList("groupMemberIds", arrayList);
            }
            c0033b.f3552c = new n(bundle);
            bVar.t();
        }
    }
}
