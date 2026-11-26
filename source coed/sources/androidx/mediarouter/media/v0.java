package androidx.mediarouter.media;

import android.content.ComponentName;
import android.content.Context;
import android.content.IntentFilter;
import android.media.MediaRouter;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.view.Display;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.huawei.openalliance.ad.constant.av;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class v0 extends p {

    public static class a extends d {
        @Override // androidx.mediarouter.media.v0.d, androidx.mediarouter.media.v0.c, androidx.mediarouter.media.v0.b
        public final void p(b.C0033b c0033b, n.a aVar) {
            super.p(c0033b, aVar);
            aVar.f3429a.putInt(av.f13202e, h0.a(c0033b.f3550a));
        }
    }

    public static class b extends v0 implements j0 {

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public static final ArrayList<IntentFilter> f3538s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public static final ArrayList<IntentFilter> f3539t;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final w.d f3540i;
        public final Object j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final Object f3541k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final k0 f3542l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final MediaRouter.RouteCategory f3543m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f3544n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public boolean f3545o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public boolean f3546p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public final ArrayList<C0033b> f3547q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public final ArrayList<c> f3548r;

        public static final class a extends p.e {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Object f3549a;

            public a(Object obj) {
                this.f3549a = obj;
            }

            @Override // androidx.mediarouter.media.p.e
            public final void g(int i10) {
                ((MediaRouter.RouteInfo) this.f3549a).requestSetVolume(i10);
            }

            @Override // androidx.mediarouter.media.p.e
            public final void j(int i10) {
                ((MediaRouter.RouteInfo) this.f3549a).requestUpdateVolume(i10);
            }
        }

        /* JADX INFO: renamed from: androidx.mediarouter.media.v0$b$b, reason: collision with other inner class name */
        public static final class C0033b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Object f3550a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final String f3551b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public n f3552c;

            public C0033b(Object obj, String str) {
                this.f3550a = obj;
                this.f3551b = str;
            }
        }

        public static final class c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final w.g f3553a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final Object f3554b;

            public c(w.g gVar, MediaRouter.UserRouteInfo userRouteInfo) {
                this.f3553a = gVar;
                this.f3554b = userRouteInfo;
            }
        }

        static {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addCategory("android.media.intent.category.LIVE_AUDIO");
            ArrayList<IntentFilter> arrayList = new ArrayList<>();
            f3538s = arrayList;
            arrayList.add(intentFilter);
            IntentFilter intentFilter2 = new IntentFilter();
            intentFilter2.addCategory("android.media.intent.category.LIVE_VIDEO");
            ArrayList<IntentFilter> arrayList2 = new ArrayList<>();
            f3539t = arrayList2;
            arrayList2.add(intentFilter2);
        }

        public b(Context context, w.d dVar) {
            super(context, new p.d(new ComponentName("android", v0.class.getName())));
            this.f3547q = new ArrayList<>();
            this.f3548r = new ArrayList<>();
            this.f3540i = dVar;
            Object systemService = context.getSystemService("media_router");
            this.j = systemService;
            this.f3541k = new m0((c) this);
            this.f3542l = new k0(this);
            this.f3543m = ((MediaRouter) systemService).createRouteCategory((CharSequence) context.getResources().getString(R.string.mr_user_route_category_name), false);
            w();
        }

        public static c o(Object obj) {
            Object tag = ((MediaRouter.RouteInfo) obj).getTag();
            if (tag instanceof c) {
                return (c) tag;
            }
            return null;
        }

        @Override // androidx.mediarouter.media.j0
        public final void b(MediaRouter.RouteInfo routeInfo, int i10) {
            c cVarO = o(routeInfo);
            if (cVarO != null) {
                cVarO.f3553a.j(i10);
            }
        }

        @Override // androidx.mediarouter.media.j0
        public final void c(MediaRouter.RouteInfo routeInfo, int i10) {
            c cVarO = o(routeInfo);
            if (cVarO != null) {
                cVarO.f3553a.i(i10);
            }
        }

        @Override // androidx.mediarouter.media.p
        public final p.e e(String str) {
            int iL = l(str);
            if (iL >= 0) {
                return new a(this.f3547q.get(iL).f3550a);
            }
            return null;
        }

        @Override // androidx.mediarouter.media.p
        public final void g(o oVar) {
            boolean zB;
            int i10 = 0;
            if (oVar != null) {
                oVar.a();
                v vVar = oVar.f3438b;
                vVar.a();
                List<String> list = vVar.f3536b;
                int size = list.size();
                int i11 = 0;
                while (i10 < size) {
                    String str = list.get(i10);
                    if (str.equals("android.media.intent.category.LIVE_AUDIO")) {
                        i11 |= 1;
                    } else {
                        i11 = str.equals("android.media.intent.category.LIVE_VIDEO") ? i11 | 2 : i11 | InputConfigFlags.CFG_TREAT_CHAR_REFS_AS_ENTS;
                    }
                    i10++;
                }
                zB = oVar.b();
                i10 = i11;
            } else {
                zB = false;
            }
            if (this.f3544n == i10 && this.f3545o == zB) {
                return;
            }
            this.f3544n = i10;
            this.f3545o = zB;
            w();
        }

        public final boolean j(Object obj) {
            String str;
            String str2;
            if (o(obj) != null || k(obj) >= 0) {
                return false;
            }
            MediaRouter.RouteInfo routeInfoN = n();
            Context context = this.f3440a;
            if (routeInfoN == obj) {
                str = "DEFAULT_ROUTE";
            } else {
                Locale locale = Locale.US;
                CharSequence name = ((MediaRouter.RouteInfo) obj).getName(context);
                str = String.format(locale, "ROUTE_%08x", Integer.valueOf((name != null ? name.toString() : "").hashCode()));
            }
            if (l(str) >= 0) {
                int i10 = 2;
                while (true) {
                    Locale locale2 = Locale.US;
                    str2 = str + "_" + i10;
                    if (l(str2) < 0) {
                        break;
                    }
                    i10++;
                }
                str = str2;
            }
            C0033b c0033b = new C0033b(obj, str);
            CharSequence name2 = ((MediaRouter.RouteInfo) obj).getName(context);
            n.a aVar = new n.a(str, name2 != null ? name2.toString() : "");
            p(c0033b, aVar);
            c0033b.f3552c = aVar.b();
            this.f3547q.add(c0033b);
            return true;
        }

        public final int k(Object obj) {
            ArrayList<C0033b> arrayList = this.f3547q;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                if (arrayList.get(i10).f3550a == obj) {
                    return i10;
                }
            }
            return -1;
        }

        public final int l(String str) {
            ArrayList<C0033b> arrayList = this.f3547q;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                if (arrayList.get(i10).f3551b.equals(str)) {
                    return i10;
                }
            }
            return -1;
        }

        public final int m(w.g gVar) {
            ArrayList<c> arrayList = this.f3548r;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                if (arrayList.get(i10).f3553a == gVar) {
                    return i10;
                }
            }
            return -1;
        }

        public MediaRouter.RouteInfo n() {
            throw null;
        }

        public void p(C0033b c0033b, n.a aVar) {
            Bundle bundle = aVar.f3429a;
            Object obj = c0033b.f3550a;
            int supportedTypes = ((MediaRouter.RouteInfo) obj).getSupportedTypes();
            if ((supportedTypes & 1) != 0) {
                aVar.a(f3538s);
            }
            if ((supportedTypes & 2) != 0) {
                aVar.a(f3539t);
            }
            MediaRouter.RouteInfo routeInfo = (MediaRouter.RouteInfo) obj;
            bundle.putInt("playbackType", routeInfo.getPlaybackType());
            bundle.putInt("playbackStream", routeInfo.getPlaybackStream());
            bundle.putInt("volume", routeInfo.getVolume());
            bundle.putInt("volumeMax", routeInfo.getVolumeMax());
            bundle.putInt("volumeHandling", routeInfo.getVolumeHandling());
        }

        public final void q(w.g gVar) {
            p pVarB = gVar.b();
            Object obj = this.j;
            if (pVarB == this) {
                int iK = k(((MediaRouter) obj).getSelectedRoute(8388611));
                if (iK < 0 || !this.f3547q.get(iK).f3551b.equals(gVar.f3611b)) {
                    return;
                }
                w.b();
                w.f3556d.h(gVar, 3);
                return;
            }
            MediaRouter mediaRouter = (MediaRouter) obj;
            MediaRouter.UserRouteInfo userRouteInfoCreateUserRoute = mediaRouter.createUserRoute(this.f3543m);
            c cVar = new c(gVar, userRouteInfoCreateUserRoute);
            userRouteInfoCreateUserRoute.setTag(cVar);
            userRouteInfoCreateUserRoute.setVolumeCallback(this.f3542l);
            x(cVar);
            this.f3548r.add(cVar);
            mediaRouter.addUserRoute(userRouteInfoCreateUserRoute);
        }

        public final void r(w.g gVar) {
            int iM;
            if (gVar.b() == this || (iM = m(gVar)) < 0) {
                return;
            }
            Object obj = this.f3548r.remove(iM).f3554b;
            ((MediaRouter.RouteInfo) obj).setTag(null);
            MediaRouter.UserRouteInfo userRouteInfo = (MediaRouter.UserRouteInfo) obj;
            userRouteInfo.setVolumeCallback(null);
            ((MediaRouter) this.j).removeUserRoute(userRouteInfo);
        }

        public final void s(w.g gVar) {
            if (gVar.f()) {
                if (gVar.b() != this) {
                    int iM = m(gVar);
                    if (iM >= 0) {
                        u(this.f3548r.get(iM).f3554b);
                        return;
                    }
                    return;
                }
                int iL = l(gVar.f3611b);
                if (iL >= 0) {
                    u(this.f3547q.get(iL).f3550a);
                }
            }
        }

        public final void t() {
            ArrayList<C0033b> arrayList = this.f3547q;
            int size = arrayList.size();
            ArrayList arrayList2 = null;
            for (int i10 = 0; i10 < size; i10++) {
                n nVar = arrayList.get(i10).f3552c;
                if (nVar == null) {
                    throw new IllegalArgumentException("route must not be null");
                }
                if (arrayList2 == null) {
                    arrayList2 = new ArrayList();
                } else if (arrayList2.contains(nVar)) {
                    throw new IllegalArgumentException("route descriptor already added");
                }
                arrayList2.add(nVar);
            }
            h(new r((List) arrayList2, false));
        }

        public void u(Object obj) {
            throw null;
        }

        public void v() {
            throw null;
        }

        public final void w() {
            v();
            MediaRouter mediaRouter = (MediaRouter) this.j;
            int routeCount = mediaRouter.getRouteCount();
            ArrayList arrayList = new ArrayList(routeCount);
            boolean zJ = false;
            for (int i10 = 0; i10 < routeCount; i10++) {
                arrayList.add(mediaRouter.getRouteAt(i10));
            }
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList.get(i11);
                i11++;
                zJ |= j(obj);
            }
            if (zJ) {
                t();
            }
        }

        public void x(c cVar) {
            Object obj = cVar.f3554b;
            w.g gVar = cVar.f3553a;
            ((MediaRouter.UserRouteInfo) obj).setName(gVar.f3613d);
            MediaRouter.UserRouteInfo userRouteInfo = (MediaRouter.UserRouteInfo) cVar.f3554b;
            userRouteInfo.setPlaybackType(gVar.f3619k);
            userRouteInfo.setPlaybackStream(gVar.f3620l);
            userRouteInfo.setVolume(gVar.f3623o);
            userRouteInfo.setVolumeMax(gVar.f3624p);
            userRouteInfo.setVolumeHandling(gVar.f3622n);
        }
    }

    public static class c extends b implements l0 {
        @Override // androidx.mediarouter.media.l0
        public final void a(MediaRouter.RouteInfo routeInfo) {
            Display presentationDisplay;
            int iK = k(routeInfo);
            if (iK >= 0) {
                b.C0033b c0033b = this.f3547q.get(iK);
                try {
                    presentationDisplay = routeInfo.getPresentationDisplay();
                } catch (NoSuchMethodError e10) {
                    Log.w("MediaRouterJellybeanMr1", "Cannot get presentation display for the route.", e10);
                    presentationDisplay = null;
                }
                int displayId = presentationDisplay != null ? presentationDisplay.getDisplayId() : -1;
                if (displayId != c0033b.f3552c.f3426a.getInt("presentationDisplayId", -1)) {
                    n nVar = c0033b.f3552c;
                    if (nVar == null) {
                        throw new IllegalArgumentException("descriptor must not be null");
                    }
                    Bundle bundle = new Bundle(nVar.f3426a);
                    ArrayList<String> arrayList = !nVar.b().isEmpty() ? new ArrayList<>(nVar.b()) : null;
                    nVar.a();
                    ArrayList<? extends Parcelable> arrayList2 = nVar.f3428c.isEmpty() ? null : new ArrayList<>(nVar.f3428c);
                    bundle.putInt("presentationDisplayId", displayId);
                    if (arrayList2 != null) {
                        bundle.putParcelableArrayList("controlFilters", arrayList2);
                    }
                    if (arrayList != null) {
                        bundle.putStringArrayList("groupMemberIds", arrayList);
                    }
                    c0033b.f3552c = new n(bundle);
                    t();
                }
            }
        }

        @Override // androidx.mediarouter.media.v0.b
        public void p(b.C0033b c0033b, n.a aVar) {
            Display presentationDisplay;
            Bundle bundle = aVar.f3429a;
            super.p(c0033b, aVar);
            Object obj = c0033b.f3550a;
            if (!((MediaRouter.RouteInfo) obj).isEnabled()) {
                bundle.putBoolean("enabled", false);
            }
            if (y(c0033b)) {
                bundle.putInt("connectionState", 1);
            }
            try {
                presentationDisplay = ((MediaRouter.RouteInfo) obj).getPresentationDisplay();
            } catch (NoSuchMethodError e10) {
                Log.w("MediaRouterJellybeanMr1", "Cannot get presentation display for the route.", e10);
                presentationDisplay = null;
            }
            if (presentationDisplay != null) {
                bundle.putInt("presentationDisplayId", presentationDisplay.getDisplayId());
            }
        }

        public boolean y(b.C0033b c0033b) {
            throw null;
        }
    }

    public static class d extends c {
        @Override // androidx.mediarouter.media.v0.b
        public final MediaRouter.RouteInfo n() {
            return ((MediaRouter) this.j).getDefaultRoute();
        }

        @Override // androidx.mediarouter.media.v0.c, androidx.mediarouter.media.v0.b
        public void p(b.C0033b c0033b, n.a aVar) {
            super.p(c0033b, aVar);
            CharSequence description = ((MediaRouter.RouteInfo) c0033b.f3550a).getDescription();
            if (description != null) {
                aVar.f3429a.putString("status", description.toString());
            }
        }

        @Override // androidx.mediarouter.media.v0.b
        public final void u(Object obj) {
            ((MediaRouter) this.j).selectRoute(8388611, (MediaRouter.RouteInfo) obj);
        }

        @Override // androidx.mediarouter.media.v0.b
        public final void v() {
            boolean z10 = this.f3546p;
            Object obj = this.f3541k;
            Object obj2 = this.j;
            if (z10) {
                ((MediaRouter) obj2).removeCallback((MediaRouter.Callback) obj);
            }
            this.f3546p = true;
            ((MediaRouter) obj2).addCallback(this.f3544n, (MediaRouter.Callback) obj, (this.f3545o ? 1 : 0) | 2);
        }

        @Override // androidx.mediarouter.media.v0.b
        public final void x(b.c cVar) {
            super.x(cVar);
            ((MediaRouter.UserRouteInfo) cVar.f3554b).setDescription(cVar.f3553a.f3614e);
        }

        @Override // androidx.mediarouter.media.v0.c
        public final boolean y(b.C0033b c0033b) {
            return ((MediaRouter.RouteInfo) c0033b.f3550a).isConnecting();
        }
    }
}
