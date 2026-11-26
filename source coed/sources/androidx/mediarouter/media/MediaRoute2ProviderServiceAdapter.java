package androidx.mediarouter.media;

import android.content.Context;
import android.content.Intent;
import android.media.MediaRoute2ProviderService;
import android.media.RouteDiscoveryPreference;
import android.media.RoutingSessionInfo;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.services.core.di.ServiceProvider;
import j$.util.Objects;
import j$.util.stream.Collectors;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
class MediaRoute2ProviderServiceAdapter extends MediaRoute2ProviderService {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f3343f = Log.isLoggable("MR2ProviderService", 3);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final MediaRouteProviderService.b f3345b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile r f3348e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f3344a = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final v.a f3346c = new v.a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseArray<String> f3347d = new SparseArray<>();

    public class a extends w.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Intent f3349a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Messenger f3350b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f3351c;

        public a(int i10, Intent intent, Messenger messenger, String str) {
            this.f3349a = intent;
            this.f3350b = messenger;
            this.f3351c = i10;
        }

        public static void c(Messenger messenger, int i10, int i11, Bundle bundle, Bundle bundle2) {
            Message messageObtain = Message.obtain();
            messageObtain.what = i10;
            messageObtain.arg1 = i11;
            messageObtain.arg2 = 0;
            messageObtain.obj = bundle;
            messageObtain.setData(bundle2);
            try {
                messenger.send(messageObtain);
            } catch (DeadObjectException unused) {
            } catch (RemoteException e10) {
                Log.e("MR2ProviderService", "Could not send message to the client.", e10);
            }
        }

        @Override // androidx.mediarouter.media.w.c
        public final void a(Bundle bundle, String str) {
            if (MediaRoute2ProviderServiceAdapter.f3343f) {
                Objects.toString(this.f3349a);
                Objects.toString(bundle);
            }
            int i10 = this.f3351c;
            Messenger messenger = this.f3350b;
            if (str == null) {
                c(messenger, 4, i10, bundle, null);
                return;
            }
            Bundle bundle2 = new Bundle();
            bundle2.putString(fv.f15047q, str);
            c(messenger, 4, i10, bundle, bundle2);
        }

        @Override // androidx.mediarouter.media.w.c
        public final void b(Bundle bundle) {
            if (MediaRoute2ProviderServiceAdapter.f3343f) {
                Objects.toString(this.f3349a);
                Objects.toString(bundle);
            }
            c(this.f3350b, 3, this.f3351c, bundle, null);
        }
    }

    public static class b extends p.b {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f3352f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final p.e f3353g;

        public b(String str, p.e eVar) {
            this.f3352f = str;
            this.f3353g = eVar;
        }

        @Override // androidx.mediarouter.media.p.e
        public final boolean d(Intent intent, w.c cVar) {
            return this.f3353g.d(intent, cVar);
        }

        @Override // androidx.mediarouter.media.p.e
        public final void e() {
            this.f3353g.e();
        }

        @Override // androidx.mediarouter.media.p.e
        public final void f() {
            this.f3353g.f();
        }

        @Override // androidx.mediarouter.media.p.e
        public final void g(int i10) {
            this.f3353g.g(i10);
        }

        @Override // androidx.mediarouter.media.p.e
        public final void i(int i10) {
            this.f3353g.i(i10);
        }

        @Override // androidx.mediarouter.media.p.e
        public final void j(int i10) {
            this.f3353g.j(i10);
        }

        @Override // androidx.mediarouter.media.p.b
        public final void n(String str) {
        }

        @Override // androidx.mediarouter.media.p.b
        public final void o(String str) {
        }

        @Override // androidx.mediarouter.media.p.b
        public final void p(List<String> list) {
        }
    }

    public static class c extends Handler {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaRoute2ProviderServiceAdapter f3354a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f3355b;

        public c(MediaRoute2ProviderServiceAdapter mediaRoute2ProviderServiceAdapter, String str) {
            super(Looper.myLooper());
            this.f3354a = mediaRoute2ProviderServiceAdapter;
            this.f3355b = str;
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            Messenger messenger = message.replyTo;
            int i10 = message.what;
            int i11 = message.arg1;
            Object obj = message.obj;
            Bundle data = message.getData();
            MediaRoute2ProviderServiceAdapter mediaRoute2ProviderServiceAdapter = this.f3354a;
            if (i10 == 7) {
                int i12 = data.getInt("volume", -1);
                String string = data.getString("routeId");
                if (i12 < 0 || string == null) {
                    return;
                }
                p.e eVarB = mediaRoute2ProviderServiceAdapter.b(string);
                if (eVarB == null) {
                    Log.w("MR2ProviderService", "setRouteVolume: Couldn't find a controller for routeId=".concat(string));
                    return;
                } else {
                    eVarB.g(i12);
                    return;
                }
            }
            if (i10 != 8) {
                if (i10 == 9 && (obj instanceof Intent)) {
                    mediaRoute2ProviderServiceAdapter.f(i11, (Intent) obj, messenger, this.f3355b);
                    return;
                }
                return;
            }
            int i13 = data.getInt("volume", 0);
            String string2 = data.getString("routeId");
            if (i13 == 0 || string2 == null) {
                return;
            }
            p.e eVarB2 = mediaRoute2ProviderServiceAdapter.b(string2);
            if (eVarB2 == null) {
                Log.w("MR2ProviderService", "updateRouteVolume: Couldn't find a controller for routeId=".concat(string2));
            } else {
                eVarB2.j(i13);
            }
        }
    }

    public final class d {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final p.b f3357b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f3358c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f3359d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final WeakReference<MediaRouteProviderService.b.a> f3360e;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f3362g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public RoutingSessionInfo f3363h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f3364i;
        public String j;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final v.a f3356a = new v.a();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f3361f = false;

        public d(p.b bVar, long j, int i10, MediaRouteProviderService.b.a aVar) {
            this.f3357b = bVar;
            this.f3358c = j;
            this.f3359d = i10;
            this.f3360e = new WeakReference<>(aVar);
        }

        public final void a(boolean z10) {
            MediaRouteProviderService.b.a aVar;
            if (this.f3362g) {
                return;
            }
            int i10 = this.f3359d;
            if ((i10 & 3) == 3) {
                c(null, this.f3363h, null);
            }
            if (z10) {
                p.e eVar = this.f3357b;
                eVar.i(2);
                eVar.e();
                if ((i10 & 1) == 0 && (aVar = this.f3360e.get()) != null) {
                    if (eVar instanceof b) {
                        eVar = ((b) eVar).f3353g;
                    }
                    String str = this.j;
                    SparseArray<p.e> sparseArray = aVar.f3385e;
                    int iIndexOfValue = sparseArray.indexOfValue(eVar);
                    int iKeyAt = iIndexOfValue < 0 ? -1 : sparseArray.keyAt(iIndexOfValue);
                    aVar.f(iKeyAt);
                    if (aVar.f3382b < 4) {
                        aVar.j.put(str, Integer.valueOf(iKeyAt));
                        aVar.f3375i.postDelayed(new t(0, aVar, str), ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT);
                        r rVar = MediaRouteProviderService.b.this.f3377a.f3370d.f3446g;
                        if (rVar != null) {
                            MediaRouteProviderService.f(aVar.f3381a, 5, 0, 0, aVar.a(rVar), null);
                        }
                    } else if (iKeyAt < 0) {
                        Log.w("MediaRouteProviderSrv", "releaseControllerByProvider: Can't find the controller. route ID=" + str);
                    } else {
                        MediaRouteProviderService.f(aVar.f3381a, 8, 0, iKeyAt, null, null);
                    }
                }
            }
            this.f3362g = true;
            MediaRoute2ProviderServiceAdapter.this.notifySessionReleased(this.f3364i);
        }

        public final void b(RoutingSessionInfo routingSessionInfo) {
            if (this.f3363h != null) {
                Log.w("MR2ProviderService", "setSessionInfo: This shouldn't be called after sesionInfo is set");
                return;
            }
            Messenger messenger = new Messenger(new c(MediaRoute2ProviderServiceAdapter.this, this.f3364i));
            RoutingSessionInfo.Builder builder = new RoutingSessionInfo.Builder(routingSessionInfo);
            Bundle bundle = new Bundle();
            bundle.putParcelable("androidx.mediarouter.media.KEY_MESSENGER", messenger);
            bundle.putString("androidx.mediarouter.media.KEY_SESSION_NAME", routingSessionInfo.getName() != null ? routingSessionInfo.getName().toString() : null);
            this.f3363h = builder.setControlHints(bundle).build();
        }

        public final void c(String str, RoutingSessionInfo routingSessionInfo, RoutingSessionInfo routingSessionInfo2) {
            v.a aVar;
            p.e eVar;
            List<String> selectedRoutes = routingSessionInfo == null ? Collections.EMPTY_LIST : routingSessionInfo.getSelectedRoutes();
            List<String> selectedRoutes2 = routingSessionInfo2 == null ? Collections.EMPTY_LIST : routingSessionInfo2.getSelectedRoutes();
            Iterator<String> it = selectedRoutes2.iterator();
            while (true) {
                boolean zHasNext = it.hasNext();
                aVar = this.f3356a;
                if (!zHasNext) {
                    break;
                }
                String next = it.next();
                MediaRouteProviderService.b.a aVar2 = this.f3360e.get();
                if ((aVar2 != null ? (p.e) aVar2.f3374h.get(next) : (p.e) aVar.get(next)) == null) {
                    p.e eVarF = (p.e) aVar.get(next);
                    if (eVarF == null) {
                        MediaRoute2ProviderServiceAdapter mediaRoute2ProviderServiceAdapter = MediaRoute2ProviderServiceAdapter.this;
                        if (str == null) {
                            MediaRouteProviderService mediaRouteProviderService = mediaRoute2ProviderServiceAdapter.f3345b.f3377a;
                            eVarF = (mediaRouteProviderService != null ? mediaRouteProviderService.f3370d : null).e(next);
                        } else {
                            MediaRouteProviderService mediaRouteProviderService2 = mediaRoute2ProviderServiceAdapter.f3345b.f3377a;
                            eVarF = (mediaRouteProviderService2 != null ? mediaRouteProviderService2.f3370d : null).f(next, str);
                        }
                        if (eVarF != null) {
                            aVar.put(next, eVarF);
                        }
                    }
                    eVarF.f();
                }
            }
            for (String str2 : selectedRoutes) {
                if (!selectedRoutes2.contains(str2) && (eVar = (p.e) aVar.remove(str2)) != null) {
                    eVar.i(0);
                    eVar.e();
                }
            }
        }

        public final void d(n nVar, Collection<p.b.C0031b> collection) {
            RoutingSessionInfo routingSessionInfo = this.f3363h;
            if (routingSessionInfo == null) {
                Log.w("MR2ProviderService", "updateSessionInfo: mSessionInfo is null. This shouldn't happen.");
                return;
            }
            MediaRoute2ProviderServiceAdapter mediaRoute2ProviderServiceAdapter = MediaRoute2ProviderServiceAdapter.this;
            if (nVar != null && !nVar.f3426a.getBoolean("enabled", true)) {
                mediaRoute2ProviderServiceAdapter.onReleaseSession(0L, this.f3364i);
                return;
            }
            RoutingSessionInfo.Builder builder = new RoutingSessionInfo.Builder(routingSessionInfo);
            if (nVar != null) {
                this.j = nVar.d();
                builder.setName(nVar.e()).setVolume(nVar.f()).setVolumeMax(nVar.h()).setVolumeHandling(nVar.g());
                Bundle controlHints = routingSessionInfo.getControlHints();
                if (controlHints == null) {
                    Log.w("MR2ProviderService", "updateSessionInfo: controlHints is null. This shouldn't happen.");
                    controlHints = new Bundle();
                }
                controlHints.putString("androidx.mediarouter.media.KEY_SESSION_NAME", nVar.e());
                controlHints.putBundle("androidx.mediarouter.media.KEY_GROUP_ROUTE", nVar.f3426a);
                builder.setControlHints(controlHints);
            }
            this.f3363h = builder.build();
            if (collection != null && !collection.isEmpty()) {
                builder.clearSelectedRoutes();
                builder.clearSelectableRoutes();
                builder.clearDeselectableRoutes();
                builder.clearTransferableRoutes();
                boolean z10 = false;
                for (p.b.C0031b c0031b : collection) {
                    String strD = c0031b.f3457a.d();
                    int i10 = c0031b.f3458b;
                    if (i10 == 2 || i10 == 3) {
                        builder.addSelectedRoute(strD);
                        z10 = true;
                    }
                    if (c0031b.f3460d) {
                        builder.addSelectableRoute(strD);
                    }
                    if (c0031b.f3459c) {
                        builder.addDeselectableRoute(strD);
                    }
                    if (c0031b.f3461e) {
                        builder.addTransferableRoute(strD);
                    }
                }
                if (z10) {
                    this.f3363h = builder.build();
                }
            }
            if ((this.f3359d & 5) == 5 && nVar != null) {
                c(nVar.d(), routingSessionInfo, this.f3363h);
            }
            boolean z11 = this.f3361f;
            if (z11) {
                mediaRoute2ProviderServiceAdapter.notifySessionUpdated(this.f3363h);
            } else if (z11) {
                Log.w("MR2ProviderService", "notifySessionCreated: Routing session is already created.");
            } else {
                this.f3361f = true;
                mediaRoute2ProviderServiceAdapter.notifySessionCreated(this.f3358c, this.f3363h);
            }
        }
    }

    public MediaRoute2ProviderServiceAdapter(MediaRouteProviderService.b bVar) {
        this.f3345b = bVar;
    }

    public final String a(d dVar) {
        String string;
        synchronized (this.f3344a) {
            do {
                string = UUID.randomUUID().toString();
            } while (this.f3346c.containsKey(string));
            dVar.f3364i = string;
            this.f3346c.put(string, dVar);
        }
        return string;
    }

    @Override // android.app.Service, android.content.ContextWrapper
    public final void attachBaseContext(Context context) {
        super.attachBaseContext(context);
    }

    public final p.e b(String str) {
        ArrayList arrayList = new ArrayList();
        synchronized (this.f3344a) {
            arrayList.addAll(this.f3346c.values());
        }
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            d dVar = (d) obj;
            MediaRouteProviderService.b.a aVar = dVar.f3360e.get();
            p.e eVar = aVar != null ? (p.e) aVar.f3374h.get(str) : (p.e) dVar.f3356a.get(str);
            if (eVar != null) {
                return eVar;
            }
        }
        return null;
    }

    public final p.b c(String str) {
        p.b bVar;
        synchronized (this.f3344a) {
            d dVar = (d) this.f3346c.get(str);
            bVar = dVar == null ? null : dVar.f3357b;
        }
        return bVar;
    }

    public final n d(String str, String str2) {
        MediaRouteProviderService mediaRouteProviderService = this.f3345b.f3377a;
        if ((mediaRouteProviderService == null ? null : mediaRouteProviderService.f3370d) == null || this.f3348e == null) {
            Log.w("MR2ProviderService", str2.concat(": no provider info"));
            return null;
        }
        for (n nVar : (List) this.f3348e.f3508c) {
            if (TextUtils.equals(nVar.d(), str)) {
                return nVar;
            }
        }
        Log.w("MR2ProviderService", str2 + ": Couldn't find a route : " + str);
        return null;
    }

    public final void e(MediaRouteProviderService.b.a aVar, p.e eVar, int i10, String str, String str2) {
        int i11;
        p.b bVar;
        n nVarD = d(str2, "notifyRouteControllerAdded");
        if (nVarD == null) {
            return;
        }
        if (eVar instanceof p.b) {
            bVar = (p.b) eVar;
            i11 = 6;
        } else {
            i11 = !nVarD.b().isEmpty() ? 2 : 0;
            bVar = new b(str2, eVar);
        }
        d dVar = new d(bVar, 0L, i11, aVar);
        dVar.j = str2;
        String strA = a(dVar);
        this.f3347d.put(i10, strA);
        dVar.b(new RoutingSessionInfo.Builder(strA, str).addSelectedRoute(str2).setName(nVarD.e()).setVolumeHandling(nVarD.g()).setVolume(nVarD.f()).setVolumeMax(nVarD.h()).build());
    }

    public final void f(int i10, Intent intent, Messenger messenger, String str) {
        if (getSessionInfo(str) == null) {
            Log.w("MR2ProviderService", "onCustomCommand: Couldn't find a session");
            return;
        }
        p.b bVarC = c(str);
        if (bVarC != null) {
            bVarC.d(intent, new a(i10, intent, messenger, str));
        } else {
            Log.w("MR2ProviderService", "onControlRequest: Couldn't find a controller");
            notifyRequestFailed(i10, 3);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void g(p.b bVar, n nVar, Collection<p.b.C0031b> collection) {
        d dVar;
        synchronized (this.f3344a) {
            try {
                Iterator it = ((v.a.C0373a) this.f3346c.entrySet()).iterator();
                while (true) {
                    v.a.d dVar2 = (v.a.d) it;
                    if (!dVar2.hasNext()) {
                        dVar = null;
                        break;
                    }
                    dVar2.next();
                    dVar = (d) dVar2.getValue();
                    if (dVar.f3357b == bVar) {
                        break;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (dVar == null) {
            Log.w("MR2ProviderService", "setDynamicRouteDescriptor: Ignoring unknown controller");
        } else {
            dVar.d(nVar, collection);
        }
    }

    public final void h(r rVar) {
        List<d> list;
        this.f3348e = rVar;
        Map map = (Map) j$.util.Collection.EL.stream(rVar == null ? Collections.EMPTY_LIST : (List) rVar.f3508c).filter(new androidx.mediarouter.media.d()).collect(Collectors.toMap(new h(), new i(), new j()));
        synchronized (this.f3344a) {
            list = (List) j$.util.Collection.EL.stream(this.f3346c.values()).filter(new m()).collect(Collectors.toList());
        }
        for (d dVar : list) {
            b bVar = (b) dVar.f3357b;
            if (map.containsKey(bVar.f3352f)) {
                dVar.d((n) map.get(bVar.f3352f), null);
            }
        }
        notifyRoutes((Collection) j$.util.Collection.EL.stream(map.values()).map(new k()).filter(new l()).collect(Collectors.toList()));
    }

    @Override // android.media.MediaRoute2ProviderService
    public final void onCreateSession(long j, String str, String str2, Bundle bundle) {
        int i10;
        p.b bVar;
        MediaRouteProviderService mediaRouteProviderService = this.f3345b.f3377a;
        p pVar = mediaRouteProviderService == null ? null : mediaRouteProviderService.f3370d;
        n nVarD = d(str2, "onCreateSession");
        if (nVarD == null) {
            notifyRequestFailed(j, 3);
            return;
        }
        if (this.f3348e.f3507b) {
            p.b bVarD = pVar.d(str2);
            if (bVarD == null) {
                Log.w("MR2ProviderService", "onCreateSession: Couldn't create a dynamic controller");
                notifyRequestFailed(j, 1);
                return;
            } else {
                bVar = bVarD;
                i10 = 7;
            }
        } else {
            p.e eVarE = pVar.e(str2);
            if (eVarE == null) {
                Log.w("MR2ProviderService", "onCreateSession: Couldn't create a controller");
                notifyRequestFailed(j, 1);
                return;
            } else {
                i10 = nVarD.b().isEmpty() ? 1 : 3;
                bVar = new b(str2, eVarE);
            }
        }
        bVar.f();
        d dVar = new d(bVar, j, i10, null);
        RoutingSessionInfo.Builder volumeMax = new RoutingSessionInfo.Builder(a(dVar), str).setName(nVarD.e()).setVolumeHandling(nVarD.g()).setVolume(nVarD.f()).setVolumeMax(nVarD.h());
        if (nVarD.b().isEmpty()) {
            volumeMax.addSelectedRoute(str2);
        } else {
            Iterator<String> it = nVarD.b().iterator();
            while (it.hasNext()) {
                volumeMax.addSelectedRoute(it.next());
            }
        }
        RoutingSessionInfo routingSessionInfoBuild = volumeMax.build();
        dVar.b(routingSessionInfoBuild);
        if ((i10 & 6) == 2) {
            dVar.c(str2, null, routingSessionInfoBuild);
        }
        MediaRouteProviderService.b bVar2 = this.f3345b;
        bVar.q(j0.a.d(bVar2.f3377a.getApplicationContext()), bVar2.f3373f);
    }

    @Override // android.media.MediaRoute2ProviderService
    public final void onDeselectRoute(long j, String str, String str2) {
        if (getSessionInfo(str) == null) {
            Log.w("MR2ProviderService", "onDeselectRoute: Couldn't find a session");
            notifyRequestFailed(j, 4);
        } else {
            if (d(str2, "onDeselectRoute") == null) {
                notifyRequestFailed(j, 3);
                return;
            }
            p.b bVarC = c(str);
            if (bVarC != null) {
                bVarC.o(str2);
            } else {
                Log.w("MR2ProviderService", "onDeselectRoute: Couldn't find a controller");
                notifyRequestFailed(j, 3);
            }
        }
    }

    @Override // android.media.MediaRoute2ProviderService
    public final void onDiscoveryPreferenceChanged(RouteDiscoveryPreference routeDiscoveryPreference) {
        v.a aVar = new v.a();
        aVar.a((Collection) j$.util.Collection.EL.stream(routeDiscoveryPreference.getPreferredFeatures()).map(new g()).collect(Collectors.toList()));
        v vVarC = aVar.c();
        MediaRouteProviderService.b bVar = this.f3345b;
        o oVar = new o(vVarC, routeDiscoveryPreference.shouldPerformActiveScan());
        if (Objects.equals(bVar.f3380d, oVar)) {
            return;
        }
        bVar.f3380d = oVar;
        bVar.g();
    }

    @Override // android.media.MediaRoute2ProviderService
    public final void onReleaseSession(long j, String str) {
        d dVar;
        if (getSessionInfo(str) == null) {
            return;
        }
        synchronized (this.f3344a) {
            dVar = (d) this.f3346c.remove(str);
        }
        if (dVar != null) {
            dVar.a(true);
        } else {
            Log.w("MR2ProviderService", "onReleaseSession: Couldn't find a session");
            notifyRequestFailed(j, 4);
        }
    }

    @Override // android.media.MediaRoute2ProviderService
    public final void onSelectRoute(long j, String str, String str2) {
        if (getSessionInfo(str) == null) {
            Log.w("MR2ProviderService", "onSelectRoute: Couldn't find a session");
            notifyRequestFailed(j, 4);
        } else {
            if (d(str2, "onSelectRoute") == null) {
                notifyRequestFailed(j, 3);
                return;
            }
            p.b bVarC = c(str);
            if (bVarC != null) {
                bVarC.n(str2);
            } else {
                Log.w("MR2ProviderService", "onSelectRoute: Couldn't find a controller");
                notifyRequestFailed(j, 3);
            }
        }
    }

    @Override // android.media.MediaRoute2ProviderService
    public final void onSetRouteVolume(long j, String str, int i10) {
        p.e eVarB = b(str);
        if (eVarB != null) {
            eVarB.g(i10);
            return;
        }
        Log.w("MR2ProviderService", "onSetRouteVolume: Couldn't find a controller for routeId=" + str);
        notifyRequestFailed(j, 3);
    }

    @Override // android.media.MediaRoute2ProviderService
    public final void onSetSessionVolume(long j, String str, int i10) {
        if (getSessionInfo(str) == null) {
            Log.w("MR2ProviderService", "onSetSessionVolume: Couldn't find a session");
            notifyRequestFailed(j, 4);
            return;
        }
        p.b bVarC = c(str);
        if (bVarC != null) {
            bVarC.g(i10);
        } else {
            Log.w("MR2ProviderService", "onSetSessionVolume: Couldn't find a controller");
            notifyRequestFailed(j, 3);
        }
    }

    @Override // android.media.MediaRoute2ProviderService
    public final void onTransferToRoute(long j, String str, String str2) {
        if (getSessionInfo(str) == null) {
            Log.w("MR2ProviderService", "onTransferToRoute: Couldn't find a session");
            notifyRequestFailed(j, 4);
        } else {
            if (d(str2, "onTransferToRoute") == null) {
                notifyRequestFailed(j, 3);
                return;
            }
            p.b bVarC = c(str);
            if (bVarC != null) {
                bVarC.p(Collections.singletonList(str2));
            } else {
                Log.w("MR2ProviderService", "onTransferToRoute: Couldn't find a controller");
                notifyRequestFailed(j, 3);
            }
        }
    }
}
