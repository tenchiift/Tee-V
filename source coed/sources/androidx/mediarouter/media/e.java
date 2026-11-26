package androidx.mediarouter.media;

import android.content.Context;
import android.content.Intent;
import android.media.MediaRoute2Info;
import android.media.MediaRouter2;
import android.media.RouteDiscoveryPreference;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.ArrayMap;
import android.util.Log;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import j$.util.Collection;
import j$.util.Objects;
import j$.util.stream.Collectors;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class e extends p {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final MediaRouter2 f3399i;
    public final w.d.e j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayMap f3400k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final C0030e f3401l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f f3402m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final b f3403n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final androidx.mediarouter.media.a f3404o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public List<MediaRoute2Info> f3405p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayMap f3406q;

    public static abstract class a {
    }

    public class b extends MediaRouter2.ControllerCallback {
        public b() {
        }

        @Override // android.media.MediaRouter2.ControllerCallback
        public final void onControllerUpdated(MediaRouter2.RoutingController routingController) {
            e.this.n(routingController);
        }
    }

    public class c extends p.b {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f3408f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final MediaRouter2.RoutingController f3409g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final Messenger f3410h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final Messenger f3411i;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final Handler f3412k;
        public final SparseArray<w.c> j = new SparseArray<>();

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final AtomicInteger f3413l = new AtomicInteger(1);

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final androidx.mediarouter.media.f f3414m = new androidx.mediarouter.media.f(this, 0);

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f3415n = -1;

        public class a extends Handler {
            public a() {
                super(Looper.getMainLooper());
            }

            @Override // android.os.Handler
            public final void handleMessage(Message message) {
                int i10 = message.what;
                int i11 = message.arg1;
                Object obj = message.obj;
                Bundle bundlePeekData = message.peekData();
                c cVar = c.this;
                w.c cVar2 = cVar.j.get(i11);
                if (cVar2 == null) {
                    Log.w("MR2Provider", "Pending callback not found for control request.");
                    return;
                }
                cVar.j.remove(i11);
                if (i10 == 3) {
                    cVar2.b((Bundle) obj);
                } else {
                    if (i10 != 4) {
                        return;
                    }
                    cVar2.a((Bundle) obj, bundlePeekData == null ? null : bundlePeekData.getString(fv.f15047q));
                }
            }
        }

        public c(MediaRouter2.RoutingController routingController, String str) {
            this.f3409g = routingController;
            this.f3408f = str;
            Messenger messengerJ = e.j(routingController);
            this.f3410h = messengerJ;
            this.f3411i = messengerJ == null ? null : new Messenger(new a());
            this.f3412k = new Handler(Looper.getMainLooper());
        }

        @Override // androidx.mediarouter.media.p.e
        public final boolean d(Intent intent, w.c cVar) {
            Messenger messenger;
            MediaRouter2.RoutingController routingController = this.f3409g;
            if (routingController == null || routingController.isReleased() || (messenger = this.f3410h) == null) {
                return false;
            }
            int andIncrement = this.f3413l.getAndIncrement();
            Message messageObtain = Message.obtain();
            messageObtain.what = 9;
            messageObtain.arg1 = andIncrement;
            messageObtain.obj = intent;
            messageObtain.replyTo = this.f3411i;
            try {
                messenger.send(messageObtain);
                if (cVar == null) {
                    return true;
                }
                this.j.put(andIncrement, cVar);
                return true;
            } catch (DeadObjectException unused) {
                return false;
            } catch (RemoteException e10) {
                Log.e("MR2Provider", "Could not send control request to service.", e10);
                return false;
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final void e() {
            this.f3409g.release();
        }

        @Override // androidx.mediarouter.media.p.e
        public final void g(int i10) {
            MediaRouter2.RoutingController routingController = this.f3409g;
            if (routingController == null) {
                return;
            }
            routingController.setVolume(i10);
            this.f3415n = i10;
            Handler handler = this.f3412k;
            androidx.mediarouter.media.f fVar = this.f3414m;
            handler.removeCallbacks(fVar);
            handler.postDelayed(fVar, 1000L);
        }

        @Override // androidx.mediarouter.media.p.e
        public final void j(int i10) {
            MediaRouter2.RoutingController routingController = this.f3409g;
            if (routingController == null) {
                return;
            }
            int volume = this.f3415n;
            if (volume < 0) {
                volume = routingController.getVolume();
            }
            int iMax = Math.max(0, Math.min(volume + i10, this.f3409g.getVolumeMax()));
            this.f3415n = iMax;
            this.f3409g.setVolume(iMax);
            Handler handler = this.f3412k;
            androidx.mediarouter.media.f fVar = this.f3414m;
            handler.removeCallbacks(fVar);
            handler.postDelayed(fVar, 1000L);
        }

        @Override // androidx.mediarouter.media.p.b
        public final void n(String str) {
            if (str == null || str.isEmpty()) {
                Log.w("MR2Provider", "onAddMemberRoute: Ignoring null or empty routeId.");
                return;
            }
            MediaRoute2Info mediaRoute2InfoK = e.this.k(str);
            if (mediaRoute2InfoK == null) {
                Log.w("MR2Provider", "onAddMemberRoute: Specified route not found. routeId=".concat(str));
            } else {
                this.f3409g.selectRoute(mediaRoute2InfoK);
            }
        }

        @Override // androidx.mediarouter.media.p.b
        public final void o(String str) {
            if (str == null || str.isEmpty()) {
                Log.w("MR2Provider", "onRemoveMemberRoute: Ignoring null or empty routeId.");
                return;
            }
            MediaRoute2Info mediaRoute2InfoK = e.this.k(str);
            if (mediaRoute2InfoK == null) {
                Log.w("MR2Provider", "onRemoveMemberRoute: Specified route not found. routeId=".concat(str));
            } else {
                this.f3409g.deselectRoute(mediaRoute2InfoK);
            }
        }

        @Override // androidx.mediarouter.media.p.b
        public final void p(List<String> list) {
            if (list == null || list.isEmpty()) {
                Log.w("MR2Provider", "onUpdateMemberRoutes: Ignoring null or empty routeIds.");
                return;
            }
            String str = list.get(0);
            e eVar = e.this;
            MediaRoute2Info mediaRoute2InfoK = eVar.k(str);
            if (mediaRoute2InfoK != null) {
                eVar.f3399i.transferTo(mediaRoute2InfoK);
                return;
            }
            Log.w("MR2Provider", "onUpdateMemberRoutes: Specified route not found. routeId=" + str);
        }
    }

    public class d extends p.e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f3418a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final c f3419b;

        public d(String str, c cVar) {
            this.f3418a = str;
            this.f3419b = cVar;
        }

        @Override // androidx.mediarouter.media.p.e
        public final void g(int i10) {
            c cVar;
            String str = this.f3418a;
            if (str == null || (cVar = this.f3419b) == null) {
                return;
            }
            int andIncrement = cVar.f3413l.getAndIncrement();
            Message messageObtain = Message.obtain();
            messageObtain.what = 7;
            messageObtain.arg1 = andIncrement;
            Bundle bundle = new Bundle();
            bundle.putInt("volume", i10);
            bundle.putString("routeId", str);
            messageObtain.setData(bundle);
            messageObtain.replyTo = cVar.f3411i;
            try {
                cVar.f3410h.send(messageObtain);
            } catch (DeadObjectException unused) {
            } catch (RemoteException e10) {
                Log.e("MR2Provider", "Could not send control request to service.", e10);
            }
        }

        @Override // androidx.mediarouter.media.p.e
        public final void j(int i10) {
            c cVar;
            String str = this.f3418a;
            if (str == null || (cVar = this.f3419b) == null) {
                return;
            }
            int andIncrement = cVar.f3413l.getAndIncrement();
            Message messageObtain = Message.obtain();
            messageObtain.what = 8;
            messageObtain.arg1 = andIncrement;
            Bundle bundle = new Bundle();
            bundle.putInt("volume", i10);
            bundle.putString("routeId", str);
            messageObtain.setData(bundle);
            messageObtain.replyTo = cVar.f3411i;
            try {
                cVar.f3410h.send(messageObtain);
            } catch (DeadObjectException unused) {
            } catch (RemoteException e10) {
                Log.e("MR2Provider", "Could not send control request to service.", e10);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.mediarouter.media.e$e, reason: collision with other inner class name */
    public class C0030e extends MediaRouter2.RouteCallback {
        public C0030e() {
        }

        @Override // android.media.MediaRouter2.RouteCallback
        public final void onRoutesAdded(List<MediaRoute2Info> list) {
            e.this.m();
        }

        @Override // android.media.MediaRouter2.RouteCallback
        public final void onRoutesChanged(List<MediaRoute2Info> list) {
            e.this.m();
        }

        @Override // android.media.MediaRouter2.RouteCallback
        public final void onRoutesRemoved(List<MediaRoute2Info> list) {
            e.this.m();
        }
    }

    public class f extends MediaRouter2.TransferCallback {
        public f() {
        }

        @Override // android.media.MediaRouter2.TransferCallback
        public final void onStop(MediaRouter2.RoutingController routingController) {
            p.e eVar = (p.e) e.this.f3400k.remove(routingController);
            if (eVar == null) {
                Log.w("MR2Provider", "onStop: No matching routeController found. routingController=" + routingController);
                return;
            }
            w.d dVar = w.d.this;
            if (eVar != dVar.f3579r) {
                if (w.f3555c) {
                    Objects.toString(eVar);
                }
            } else {
                w.g gVarC = dVar.c();
                if (dVar.e() != gVarC) {
                    dVar.i(gVarC, 2);
                }
            }
        }

        @Override // android.media.MediaRouter2.TransferCallback
        public final void onTransfer(MediaRouter2.RoutingController routingController, MediaRouter2.RoutingController routingController2) {
            w.g gVar;
            e.this.f3400k.remove(routingController);
            if (routingController2 == e.this.f3399i.getSystemController()) {
                w.d dVar = w.d.this;
                w.g gVarC = dVar.c();
                if (dVar.e() != gVarC) {
                    dVar.i(gVarC, 3);
                    return;
                }
                return;
            }
            List<MediaRoute2Info> selectedRoutes = routingController2.getSelectedRoutes();
            if (selectedRoutes.isEmpty()) {
                Log.w("MR2Provider", "Selected routes are empty. This shouldn't happen.");
                return;
            }
            int i10 = 0;
            String id2 = androidx.appcompat.widget.q.c(selectedRoutes.get(0)).getId();
            e.this.f3400k.put(routingController2, e.this.new c(routingController2, id2));
            w.d dVar2 = w.d.this;
            ArrayList<w.g> arrayList = dVar2.f3567e;
            int size = arrayList.size();
            while (true) {
                if (i10 >= size) {
                    gVar = null;
                    break;
                }
                w.g gVar2 = arrayList.get(i10);
                i10++;
                gVar = gVar2;
                if (gVar.b() == dVar2.f3565c && TextUtils.equals(id2, gVar.f3611b)) {
                    break;
                }
            }
            if (gVar == null) {
                Log.w("MediaRouter", "onSelectRoute: The target RouteInfo is not found for descriptorId=" + id2);
            } else {
                dVar2.i(gVar, 3);
            }
            e.this.n(routingController2);
        }

        @Override // android.media.MediaRouter2.TransferCallback
        public final void onTransferFailure(MediaRoute2Info mediaRoute2Info) {
            Log.w("MR2Provider", "Transfer failed. requestedRoute=" + mediaRoute2Info);
        }
    }

    static {
        Log.isLoggable("MR2Provider", 3);
    }

    public e(Context context, w.d.e eVar) {
        super(context, null);
        this.f3400k = new ArrayMap();
        this.f3401l = new C0030e();
        this.f3402m = new f();
        this.f3403n = new b();
        this.f3405p = new ArrayList();
        this.f3406q = new ArrayMap();
        this.f3399i = MediaRouter2.getInstance(context);
        this.j = eVar;
        this.f3404o = new androidx.mediarouter.media.a(new Handler(Looper.getMainLooper()));
    }

    public static Messenger j(MediaRouter2.RoutingController routingController) {
        Bundle controlHints = routingController.getControlHints();
        if (controlHints == null) {
            return null;
        }
        return (Messenger) controlHints.getParcelable("androidx.mediarouter.media.KEY_MESSENGER");
    }

    public static String l(p.e eVar) {
        MediaRouter2.RoutingController routingController;
        if ((eVar instanceof c) && (routingController = ((c) eVar).f3409g) != null) {
            return routingController.getId();
        }
        return null;
    }

    @Override // androidx.mediarouter.media.p
    public final p.b d(String str) {
        Iterator it = this.f3400k.entrySet().iterator();
        while (it.hasNext()) {
            c cVar = (c) ((Map.Entry) it.next()).getValue();
            if (TextUtils.equals(str, cVar.f3408f)) {
                return cVar;
            }
        }
        return null;
    }

    @Override // androidx.mediarouter.media.p
    public final p.e e(String str) {
        return new d((String) this.f3406q.get(str), null);
    }

    @Override // androidx.mediarouter.media.p
    public final p.e f(String str, String str2) {
        String str3 = (String) this.f3406q.get(str);
        for (c cVar : this.f3400k.values()) {
            if (TextUtils.equals(str2, cVar.f3409g.getId())) {
                return new d(str3, cVar);
            }
        }
        Log.w("MR2Provider", "Could not find the matching GroupRouteController. routeId=" + str + ", routeGroupId=" + str2);
        return new d(str3, null);
    }

    @Override // androidx.mediarouter.media.p
    public final void g(o oVar) {
        n0 n0Var;
        RouteDiscoveryPreference routeDiscoveryPreferenceBuild;
        w.d dVar = w.f3556d;
        int i10 = dVar == null ? 0 : dVar.f3584x;
        b bVar = this.f3403n;
        f fVar = this.f3402m;
        C0030e c0030e = this.f3401l;
        if (i10 <= 0) {
            this.f3399i.unregisterRouteCallback(c0030e);
            this.f3399i.unregisterTransferCallback(fVar);
            this.f3399i.unregisterControllerCallback(bVar);
            return;
        }
        boolean z10 = (dVar == null || (n0Var = dVar.f3575n) == null) ? false : n0Var.f3433b;
        if (oVar == null) {
            oVar = new o(v.f3534c, false);
        }
        oVar.a();
        v vVar = oVar.f3438b;
        vVar.a();
        List<String> list = vVar.f3536b;
        if (!z10) {
            list.remove("android.media.intent.category.LIVE_AUDIO");
        } else if (!list.contains("android.media.intent.category.LIVE_AUDIO")) {
            list.add("android.media.intent.category.LIVE_AUDIO");
        }
        v.a aVar = new v.a();
        aVar.a(list);
        v vVarC = aVar.c();
        boolean zB = oVar.b();
        if (vVarC == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        Bundle bundle = new Bundle();
        bundle.putBundle("selector", vVarC.f3535a);
        bundle.putBoolean("activeScan", zB);
        MediaRouter2 mediaRouter2 = this.f3399i;
        vVarC.a();
        if (vVarC.f3536b.contains(null)) {
            routeDiscoveryPreferenceBuild = new RouteDiscoveryPreference.Builder(new ArrayList(), false).build();
        } else {
            boolean z11 = bundle.getBoolean("activeScan");
            vVarC.a();
            routeDiscoveryPreferenceBuild = new RouteDiscoveryPreference.Builder((List) Collection.EL.stream(vVarC.f3536b).map(new e0()).collect(Collectors.toList()), z11).build();
        }
        androidx.mediarouter.media.a aVar2 = this.f3404o;
        mediaRouter2.registerRouteCallback(aVar2, c0030e, routeDiscoveryPreferenceBuild);
        this.f3399i.registerTransferCallback(aVar2, fVar);
        this.f3399i.registerControllerCallback(aVar2, bVar);
    }

    public final MediaRoute2Info k(String str) {
        if (str == null) {
            return null;
        }
        Iterator<MediaRoute2Info> it = this.f3405p.iterator();
        while (it.hasNext()) {
            MediaRoute2Info mediaRoute2InfoC = androidx.appcompat.widget.q.c(it.next());
            if (TextUtils.equals(mediaRoute2InfoC.getId(), str)) {
                return mediaRoute2InfoC;
            }
        }
        return null;
    }

    public final void m() {
        List<MediaRoute2Info> list = (List) Collection.EL.stream(this.f3399i.getRoutes()).distinct().filter(new androidx.mediarouter.media.b()).collect(Collectors.toList());
        if (list.equals(this.f3405p)) {
            return;
        }
        this.f3405p = list;
        ArrayMap arrayMap = this.f3406q;
        arrayMap.clear();
        Iterator<MediaRoute2Info> it = this.f3405p.iterator();
        while (it.hasNext()) {
            MediaRoute2Info mediaRoute2InfoC = androidx.appcompat.widget.q.c(it.next());
            Bundle extras = mediaRoute2InfoC.getExtras();
            if (extras == null || extras.getString("androidx.mediarouter.media.KEY_ORIGINAL_ROUTE_ID") == null) {
                Log.w("MR2Provider", "Cannot find the original route Id. route=" + mediaRoute2InfoC);
            } else {
                arrayMap.put(mediaRoute2InfoC.getId(), extras.getString("androidx.mediarouter.media.KEY_ORIGINAL_ROUTE_ID"));
            }
        }
        List<n> list2 = (List) Collection.EL.stream(this.f3405p).map(new androidx.mediarouter.media.c()).filter(new androidx.mediarouter.media.d()).collect(Collectors.toList());
        if (list2 == null) {
            throw new IllegalArgumentException("routes must not be null");
        }
        ArrayList arrayList = null;
        if (!list2.isEmpty()) {
            for (n nVar : list2) {
                if (nVar == null) {
                    throw new IllegalArgumentException("route must not be null");
                }
                if (arrayList == null) {
                    arrayList = new ArrayList();
                } else if (arrayList.contains(nVar)) {
                    throw new IllegalArgumentException("route descriptor already added");
                }
                arrayList.add(nVar);
            }
        }
        h(new r((List) arrayList, true));
    }

    public final void n(MediaRouter2.RoutingController routingController) {
        c cVar = (c) this.f3400k.get(routingController);
        if (cVar == null) {
            Log.w("MR2Provider", "setDynamicRouteDescriptors: No matching routeController found. routingController=" + routingController);
            return;
        }
        List<String> listA = g0.a(routingController.getSelectedRoutes());
        n nVarC = g0.c(androidx.appcompat.widget.q.c(routingController.getSelectedRoutes().get(0)));
        Bundle controlHints = routingController.getControlHints();
        String string = this.f3440a.getString(R.string.mr_dialog_default_group_name);
        n nVar = null;
        if (controlHints != null) {
            try {
                String string2 = controlHints.getString("androidx.mediarouter.media.KEY_SESSION_NAME");
                if (!TextUtils.isEmpty(string2)) {
                    string = string2;
                }
                Bundle bundle = controlHints.getBundle("androidx.mediarouter.media.KEY_GROUP_ROUTE");
                if (bundle != null) {
                    nVar = new n(bundle);
                }
            } catch (Exception e10) {
                Log.w("MR2Provider", "Exception while unparceling control hints.", e10);
            }
        }
        if (nVar == null) {
            n.a aVar = new n.a(routingController.getId(), string);
            Bundle bundle2 = aVar.f3429a;
            bundle2.putInt("connectionState", 2);
            bundle2.putInt("playbackType", 1);
            bundle2.putInt("volume", routingController.getVolume());
            bundle2.putInt("volumeMax", routingController.getVolumeMax());
            bundle2.putInt("volumeHandling", routingController.getVolumeHandling());
            nVarC.a();
            aVar.a(nVarC.f3428c);
            if (listA == null) {
                throw new IllegalArgumentException("groupMemberIds must not be null");
            }
            if (!listA.isEmpty()) {
                for (String str : listA) {
                    if (TextUtils.isEmpty(str)) {
                        throw new IllegalArgumentException("groupMemberId must not be empty");
                    }
                    if (aVar.f3430b == null) {
                        aVar.f3430b = new ArrayList<>();
                    }
                    if (!aVar.f3430b.contains(str)) {
                        aVar.f3430b.add(str);
                    }
                }
            }
            nVar = aVar.b();
        }
        List<String> listA2 = g0.a(routingController.getSelectableRoutes());
        List<String> listA3 = g0.a(routingController.getDeselectableRoutes());
        r rVar = this.f3446g;
        if (rVar == null) {
            Log.w("MR2Provider", "setDynamicRouteDescriptors: providerDescriptor is not set.");
            return;
        }
        ArrayList arrayList = new ArrayList();
        List<n> list = (List) rVar.f3508c;
        if (!list.isEmpty()) {
            for (n nVar2 : list) {
                String strD = nVar2.d();
                arrayList.add(new p.b.C0031b(nVar2, listA.contains(strD) ? 3 : 1, listA3.contains(strD), listA2.contains(strD), true));
            }
        }
        cVar.m(nVar, arrayList);
    }

    public final void o(String str) {
        MediaRoute2Info mediaRoute2InfoK = k(str);
        if (mediaRoute2InfoK != null) {
            this.f3399i.transferTo(mediaRoute2InfoK);
            return;
        }
        Log.w("MR2Provider", "transferTo: Specified route not found. routeId=" + str);
    }
}
