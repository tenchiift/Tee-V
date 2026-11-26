package androidx.mediarouter.media;

import android.annotation.SuppressLint;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.Parcelable;
import android.os.RemoteException;
import android.util.Log;
import android.util.SparseArray;
import com.huawei.hms.framework.common.NetworkUtil;
import j$.util.Objects;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class MediaRouteProviderService extends Service {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f3366f = Log.isLoggable("MediaRouteProviderSrv", 3);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Messenger f3367a = new Messenger(new e(this));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f3368b = new d();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c.b f3369c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public p f3370d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f3371e;

    public interface a {
        void a(Context context);

        IBinder b(Intent intent);
    }

    public static class b extends c {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public MediaRoute2ProviderServiceAdapter f3372e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final s f3373f;

        public class a extends c.a {

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final v.a f3374h;

            /* JADX INFO: renamed from: i, reason: collision with root package name */
            public final Handler f3375i;
            public final Map<String, Integer> j;

            public a(Messenger messenger, int i10, String str) {
                super(messenger, i10, str);
                this.f3374h = new v.a();
                this.f3375i = new Handler(Looper.getMainLooper());
                if (i10 < 4) {
                    this.j = new v.a();
                } else {
                    this.j = Collections.EMPTY_MAP;
                }
            }

            @Override // androidx.mediarouter.media.MediaRouteProviderService.c.a
            public final Bundle a(r rVar) {
                Map<String, Integer> map = this.j;
                boolean zIsEmpty = map.isEmpty();
                int i10 = this.f3382b;
                if (zIsEmpty) {
                    return MediaRouteProviderService.a(rVar, i10);
                }
                ArrayList arrayList = new ArrayList();
                Iterator it = ((List) rVar.f3508c).iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    n nVar = (n) it.next();
                    if (map.containsKey(nVar.d())) {
                        Bundle bundle = new Bundle(nVar.f3426a);
                        ArrayList<String> arrayList2 = !nVar.b().isEmpty() ? new ArrayList<>(nVar.b()) : null;
                        nVar.a();
                        ArrayList<? extends Parcelable> arrayList3 = nVar.f3428c.isEmpty() ? null : new ArrayList<>(nVar.f3428c);
                        bundle.putBoolean("enabled", false);
                        if (arrayList3 != null) {
                            bundle.putParcelableArrayList("controlFilters", arrayList3);
                        }
                        if (arrayList2 != null) {
                            bundle.putStringArrayList("groupMemberIds", arrayList2);
                        }
                        arrayList.add(new n(bundle));
                    } else {
                        arrayList.add(nVar);
                    }
                }
                return MediaRouteProviderService.a(new r(arrayList.isEmpty() ? null : new ArrayList<>(arrayList), rVar.f3507b), i10);
            }

            @Override // androidx.mediarouter.media.MediaRouteProviderService.c.a
            public final Bundle b(int i10, String str) {
                Bundle bundleB = super.b(i10, str);
                if (bundleB != null && this.f3383c != null) {
                    b.this.f3372e.e(this, this.f3385e.get(i10), i10, this.f3383c, str);
                }
                return bundleB;
            }

            @Override // androidx.mediarouter.media.MediaRouteProviderService.c.a
            public final boolean c(int i10, String str, String str2) {
                int i11;
                String str3;
                v.a aVar = this.f3374h;
                p.e eVar = (p.e) aVar.get(str);
                SparseArray<p.e> sparseArray = this.f3385e;
                if (eVar != null) {
                    sparseArray.put(i10, eVar);
                    return true;
                }
                boolean zC = super.c(i10, str, str2);
                if (str2 == null && zC && this.f3383c != null) {
                    i11 = i10;
                    str3 = str;
                    b.this.f3372e.e(this, sparseArray.get(i10), i11, this.f3383c, str3);
                } else {
                    i11 = i10;
                    str3 = str;
                }
                if (zC) {
                    aVar.put(str3, sparseArray.get(i11));
                }
                return zC;
            }

            @Override // androidx.mediarouter.media.MediaRouteProviderService.c.a
            public final boolean f(int i10) {
                r rVar;
                MediaRoute2ProviderServiceAdapter.d dVar;
                MediaRoute2ProviderServiceAdapter mediaRoute2ProviderServiceAdapter = b.this.f3372e;
                String str = mediaRoute2ProviderServiceAdapter.f3347d.get(i10);
                if (str != null) {
                    mediaRoute2ProviderServiceAdapter.f3347d.remove(i10);
                    synchronized (mediaRoute2ProviderServiceAdapter.f3344a) {
                        dVar = (MediaRoute2ProviderServiceAdapter.d) mediaRoute2ProviderServiceAdapter.f3346c.remove(str);
                    }
                    if (dVar != null) {
                        dVar.a(false);
                    }
                }
                p.e eVar = this.f3385e.get(i10);
                if (eVar != null) {
                    for (Map.Entry entry : (v.a.C0373a) this.f3374h.entrySet()) {
                        if (entry.getValue() == eVar) {
                            this.f3374h.remove(entry.getKey());
                            break;
                        }
                    }
                }
                for (Map.Entry<String, Integer> entry2 : this.j.entrySet()) {
                    if (entry2.getValue().intValue() == i10) {
                        if (this.j.remove(entry2.getKey()) != null && (rVar = b.this.f3377a.f3370d.f3446g) != null) {
                            MediaRouteProviderService.f(this.f3381a, 5, 0, 0, a(rVar), null);
                            break;
                        }
                        break;
                        break;
                    }
                }
                return super.f(i10);
            }

            @Override // androidx.mediarouter.media.MediaRouteProviderService.c.a
            public final void g(p.b bVar, n nVar, Collection<p.b.C0031b> collection) {
                super.g(bVar, nVar, collection);
                MediaRoute2ProviderServiceAdapter mediaRoute2ProviderServiceAdapter = b.this.f3372e;
                if (mediaRoute2ProviderServiceAdapter != null) {
                    mediaRoute2ProviderServiceAdapter.g(bVar, nVar, collection);
                }
            }
        }

        /* JADX WARN: Type inference failed for: r1v1, types: [androidx.mediarouter.media.s] */
        public b(MediaRouteProviderService mediaRouteProviderService) {
            super(mediaRouteProviderService);
            this.f3373f = new p.b.c() { // from class: androidx.mediarouter.media.s
                @Override // androidx.mediarouter.media.p.b.c
                public final void a(p.b bVar, n nVar, Collection collection) {
                    this.f3510a.f3372e.g(bVar, nVar, collection);
                }
            };
        }

        @Override // androidx.mediarouter.media.MediaRouteProviderService.c, androidx.mediarouter.media.MediaRouteProviderService.a
        public final void a(Context context) {
            MediaRoute2ProviderServiceAdapter mediaRoute2ProviderServiceAdapter = this.f3372e;
            if (mediaRoute2ProviderServiceAdapter != null) {
                mediaRoute2ProviderServiceAdapter.attachBaseContext(context);
            }
        }

        @Override // androidx.mediarouter.media.MediaRouteProviderService.c, androidx.mediarouter.media.MediaRouteProviderService.a
        public final IBinder b(Intent intent) {
            MediaRouteProviderService mediaRouteProviderService = this.f3377a;
            mediaRouteProviderService.b();
            if (this.f3372e == null) {
                this.f3372e = new MediaRoute2ProviderServiceAdapter(this);
                if (mediaRouteProviderService.getBaseContext() != null) {
                    this.f3372e.attachBaseContext(mediaRouteProviderService);
                }
            }
            IBinder iBinderB = super.b(intent);
            return iBinderB != null ? iBinderB : this.f3372e.onBind(intent);
        }

        @Override // androidx.mediarouter.media.MediaRouteProviderService.c
        public final c.a c(Messenger messenger, int i10, String str) {
            return new a(messenger, i10, str);
        }

        @Override // androidx.mediarouter.media.MediaRouteProviderService.c
        public final void f(r rVar) {
            super.f(rVar);
            this.f3372e.h(rVar);
        }
    }

    public static class c implements a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaRouteProviderService f3377a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList<a> f3378b = new ArrayList<>();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public o f3379c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public o f3380d;

        public class a implements IBinder.DeathRecipient {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Messenger f3381a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final int f3382b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final String f3383c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public o f3384d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final SparseArray<p.e> f3385e = new SparseArray<>();

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final C0029a f3386f = new C0029a();

            /* JADX INFO: renamed from: androidx.mediarouter.media.MediaRouteProviderService$c$a$a, reason: collision with other inner class name */
            public class C0029a implements p.b.c {
                public C0029a() {
                }

                @Override // androidx.mediarouter.media.p.b.c
                public final void a(p.b bVar, n nVar, Collection<p.b.C0031b> collection) {
                    a.this.g(bVar, nVar, collection);
                }
            }

            public a(Messenger messenger, int i10, String str) {
                this.f3381a = messenger;
                this.f3382b = i10;
                this.f3383c = str;
            }

            public Bundle a(r rVar) {
                return MediaRouteProviderService.a(rVar, this.f3382b);
            }

            public Bundle b(int i10, String str) {
                p.b bVarD;
                MediaRouteProviderService mediaRouteProviderService = c.this.f3377a;
                SparseArray<p.e> sparseArray = this.f3385e;
                if (sparseArray.indexOfKey(i10) >= 0 || (bVarD = mediaRouteProviderService.f3370d.d(str)) == null) {
                    return null;
                }
                bVarD.q(j0.a.d(mediaRouteProviderService.getApplicationContext()), this.f3386f);
                sparseArray.put(i10, bVarD);
                Bundle bundle = new Bundle();
                bundle.putString("groupableTitle", bVarD.k());
                bundle.putString("transferableTitle", bVarD.l());
                return bundle;
            }

            @Override // android.os.IBinder.DeathRecipient
            public final void binderDied() {
                c.this.f3377a.f3368b.obtainMessage(1, this.f3381a).sendToTarget();
            }

            public boolean c(int i10, String str, String str2) {
                MediaRouteProviderService mediaRouteProviderService = c.this.f3377a;
                SparseArray<p.e> sparseArray = this.f3385e;
                if (sparseArray.indexOfKey(i10) >= 0) {
                    return false;
                }
                p.e eVarE = str2 == null ? mediaRouteProviderService.f3370d.e(str) : mediaRouteProviderService.f3370d.f(str, str2);
                if (eVarE == null) {
                    return false;
                }
                sparseArray.put(i10, eVarE);
                return true;
            }

            public final void d() {
                SparseArray<p.e> sparseArray = this.f3385e;
                int size = sparseArray.size();
                for (int i10 = 0; i10 < size; i10++) {
                    sparseArray.valueAt(i10).e();
                }
                sparseArray.clear();
                this.f3381a.getBinder().unlinkToDeath(this, 0);
                if (Objects.equals(this.f3384d, null)) {
                    return;
                }
                this.f3384d = null;
                c.this.g();
            }

            public final p.e e(int i10) {
                return this.f3385e.get(i10);
            }

            public boolean f(int i10) {
                SparseArray<p.e> sparseArray = this.f3385e;
                p.e eVar = sparseArray.get(i10);
                if (eVar == null) {
                    return false;
                }
                sparseArray.remove(i10);
                eVar.e();
                return true;
            }

            public void g(p.b bVar, n nVar, Collection<p.b.C0031b> collection) {
                SparseArray<p.e> sparseArray = this.f3385e;
                int iIndexOfValue = sparseArray.indexOfValue(bVar);
                if (iIndexOfValue < 0) {
                    Log.w("MediaRouteProviderSrv", "Ignoring unknown dynamic group route controller: " + bVar);
                    return;
                }
                int iKeyAt = sparseArray.keyAt(iIndexOfValue);
                ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
                for (p.b.C0031b c0031b : collection) {
                    if (c0031b.f3462f == null) {
                        Bundle bundle = new Bundle();
                        c0031b.f3462f = bundle;
                        bundle.putBundle("mrDescriptor", c0031b.f3457a.f3426a);
                        c0031b.f3462f.putInt("selectionState", c0031b.f3458b);
                        c0031b.f3462f.putBoolean("isUnselectable", c0031b.f3459c);
                        c0031b.f3462f.putBoolean("isGroupable", c0031b.f3460d);
                        c0031b.f3462f.putBoolean("isTransferable", c0031b.f3461e);
                    }
                    arrayList.add(c0031b.f3462f);
                }
                Bundle bundle2 = new Bundle();
                if (nVar != null) {
                    bundle2.putParcelable("groupRoute", nVar.f3426a);
                }
                bundle2.putParcelableArrayList("dynamicRoutes", arrayList);
                MediaRouteProviderService.f(this.f3381a, 7, 0, iKeyAt, bundle2, null);
            }

            public final String toString() {
                return MediaRouteProviderService.c(this.f3381a);
            }
        }

        public class b extends p.a {
            public b() {
            }

            @Override // androidx.mediarouter.media.p.a
            public final void a(p pVar, r rVar) {
                c.this.f(rVar);
            }
        }

        public c(MediaRouteProviderService mediaRouteProviderService) {
            this.f3377a = mediaRouteProviderService;
        }

        @Override // androidx.mediarouter.media.MediaRouteProviderService.a
        public void a(Context context) {
        }

        @Override // androidx.mediarouter.media.MediaRouteProviderService.a
        public IBinder b(Intent intent) {
            if (!intent.getAction().equals("android.media.MediaRouteProviderService")) {
                return null;
            }
            MediaRouteProviderService mediaRouteProviderService = this.f3377a;
            mediaRouteProviderService.b();
            if (mediaRouteProviderService.f3370d != null) {
                return mediaRouteProviderService.f3367a.getBinder();
            }
            return null;
        }

        public a c(Messenger messenger, int i10, String str) {
            return new a(messenger, i10, str);
        }

        public final int d(Messenger messenger) {
            ArrayList<a> arrayList = this.f3378b;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                if (arrayList.get(i10).f3381a.getBinder() == messenger.getBinder()) {
                    return i10;
                }
            }
            return -1;
        }

        public final a e(Messenger messenger) {
            int iD = d(messenger);
            if (iD >= 0) {
                return this.f3378b.get(iD);
            }
            return null;
        }

        public void f(r rVar) {
            ArrayList<a> arrayList = this.f3378b;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                a aVar = arrayList.get(i10);
                MediaRouteProviderService.f(aVar.f3381a, 5, 0, 0, aVar.a(rVar), null);
                if (MediaRouteProviderService.f3366f) {
                    aVar.toString();
                    Objects.toString(rVar);
                }
            }
        }

        public final boolean g() {
            v.a aVar;
            boolean zB;
            o oVar = this.f3380d;
            if (oVar != null) {
                zB = oVar.b();
                o oVar2 = this.f3380d;
                oVar2.a();
                aVar = new v.a(oVar2.f3438b);
            } else {
                aVar = null;
                zB = false;
            }
            ArrayList<a> arrayList = this.f3378b;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                o oVar3 = arrayList.get(i10).f3384d;
                if (oVar3 != null) {
                    oVar3.a();
                    if (!oVar3.f3438b.c() || oVar3.b()) {
                        zB |= oVar3.b();
                        if (aVar == null) {
                            oVar3.a();
                            aVar = new v.a(oVar3.f3438b);
                        } else {
                            oVar3.a();
                            aVar.b(oVar3.f3438b);
                        }
                    }
                }
            }
            o oVar4 = aVar != null ? new o(aVar.c(), zB) : null;
            if (Objects.equals(this.f3379c, oVar4)) {
                return false;
            }
            this.f3379c = oVar4;
            this.f3377a.f3370d.i(oVar4);
            return true;
        }
    }

    public final class d extends Handler {
        public d() {
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            c cVar;
            int iD;
            if (message.what == 1 && (iD = (cVar = MediaRouteProviderService.this.f3371e).d((Messenger) message.obj)) >= 0) {
                c.a aVarRemove = cVar.f3378b.remove(iD);
                if (MediaRouteProviderService.f3366f) {
                    Objects.toString(aVarRemove);
                }
                aVarRemove.d();
            }
        }
    }

    public static final class e extends Handler {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WeakReference<MediaRouteProviderService> f3391a;

        public e(MediaRouteProviderService mediaRouteProviderService) {
            this.f3391a = new WeakReference<>(mediaRouteProviderService);
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            Messenger messenger;
            c.a aVarE;
            p.e eVarE;
            p.e eVarE2;
            c.a aVarE2;
            p.e eVarE3;
            c.a aVarE3;
            p.e eVarE4;
            p.e eVarE5;
            c.a aVarE4;
            Bundle bundleB;
            c.a aVarE5;
            c.a aVarE6;
            c.a aVarE7;
            String[] packagesForUid;
            Messenger messenger2 = message.replyTo;
            if (messenger2 != null) {
                try {
                    if (messenger2.getBinder() != null) {
                        int i10 = message.what;
                        int i11 = message.arg1;
                        int i12 = message.arg2;
                        Object obj = message.obj;
                        Bundle bundlePeekData = message.peekData();
                        WeakReference<MediaRouteProviderService> weakReference = this.f3391a;
                        u uVar = null;
                        oVar = null;
                        o oVar = null;
                        String str = (i10 != 1 || (packagesForUid = weakReference.get().getPackageManager().getPackagesForUid(message.sendingUid)) == null || packagesForUid.length <= 0) ? null : packagesForUid[0];
                        MediaRouteProviderService mediaRouteProviderService = weakReference.get();
                        if (mediaRouteProviderService != null) {
                            c cVar = mediaRouteProviderService.f3371e;
                            switch (i10) {
                                case 1:
                                    messenger = messenger2;
                                    if (i12 < 1) {
                                        messenger2 = messenger;
                                        cVar.getClass();
                                    } else if (cVar.d(messenger) >= 0) {
                                        messenger2 = messenger;
                                    } else {
                                        c.a aVarC = cVar.c(messenger, i12, str);
                                        try {
                                            aVarC.f3381a.getBinder().linkToDeath(aVarC, 0);
                                            cVar.f3378b.add(aVarC);
                                            if (MediaRouteProviderService.f3366f) {
                                                aVarC.toString();
                                            }
                                            if (i11 != 0) {
                                                MediaRouteProviderService.f(messenger, 2, i11, 3, MediaRouteProviderService.a(cVar.f3377a.f3370d.f3446g, aVarC.f3382b), null);
                                            }
                                        } catch (RemoteException unused) {
                                            messenger2 = messenger;
                                            aVarC.binderDied();
                                        }
                                    }
                                    break;
                                case 2:
                                    messenger = messenger2;
                                    int iD = cVar.d(messenger);
                                    if (iD >= 0) {
                                        c.a aVarRemove = cVar.f3378b.remove(iD);
                                        if (MediaRouteProviderService.f3366f) {
                                            Objects.toString(aVarRemove);
                                        }
                                        aVarRemove.d();
                                        MediaRouteProviderService.e(messenger, i11);
                                    }
                                    messenger2 = messenger;
                                    break;
                                case 3:
                                    messenger = messenger2;
                                    String string = bundlePeekData.getString("routeId");
                                    String string2 = bundlePeekData.getString("routeGroupId");
                                    if (string != null && (aVarE = cVar.e(messenger)) != null && aVarE.c(i12, string, string2)) {
                                        if (MediaRouteProviderService.f3366f) {
                                            aVarE.toString();
                                        }
                                        MediaRouteProviderService.e(messenger, i11);
                                    }
                                    messenger2 = messenger;
                                    break;
                                case 4:
                                    messenger = messenger2;
                                    c.a aVarE8 = cVar.e(messenger);
                                    if (aVarE8 != null && aVarE8.f(i12)) {
                                        if (MediaRouteProviderService.f3366f) {
                                            aVarE8.toString();
                                        }
                                        MediaRouteProviderService.e(messenger, i11);
                                    }
                                    messenger2 = messenger;
                                    break;
                                case 5:
                                    messenger = messenger2;
                                    c.a aVarE9 = cVar.e(messenger);
                                    if (aVarE9 != null && (eVarE = aVarE9.e(i12)) != null) {
                                        eVarE.f();
                                        if (MediaRouteProviderService.f3366f) {
                                            aVarE9.toString();
                                        }
                                        MediaRouteProviderService.e(messenger, i11);
                                    }
                                    messenger2 = messenger;
                                    break;
                                case 6:
                                    messenger = messenger2;
                                    int i13 = bundlePeekData != null ? bundlePeekData.getInt("unselectReason", 0) : 0;
                                    c.a aVarE10 = cVar.e(messenger);
                                    if (aVarE10 != null && (eVarE2 = aVarE10.e(i12)) != null) {
                                        eVarE2.i(i13);
                                        if (MediaRouteProviderService.f3366f) {
                                            aVarE10.toString();
                                        }
                                        MediaRouteProviderService.e(messenger, i11);
                                    }
                                    messenger2 = messenger;
                                    break;
                                case 7:
                                    messenger = messenger2;
                                    int i14 = bundlePeekData.getInt("volume", -1);
                                    if (i14 >= 0 && (aVarE2 = cVar.e(messenger)) != null && (eVarE3 = aVarE2.e(i12)) != null) {
                                        eVarE3.g(i14);
                                        if (MediaRouteProviderService.f3366f) {
                                            aVarE2.toString();
                                        }
                                        MediaRouteProviderService.e(messenger, i11);
                                    }
                                    messenger2 = messenger;
                                    break;
                                case 8:
                                    messenger = messenger2;
                                    int i15 = bundlePeekData.getInt("volume", 0);
                                    if (i15 != 0 && (aVarE3 = cVar.e(messenger)) != null && (eVarE4 = aVarE3.e(i12)) != null) {
                                        eVarE4.j(i15);
                                        if (MediaRouteProviderService.f3366f) {
                                            aVarE3.toString();
                                        }
                                        MediaRouteProviderService.e(messenger, i11);
                                    }
                                    messenger2 = messenger;
                                    break;
                                case 9:
                                    if (obj instanceof Intent) {
                                        Intent intent = (Intent) obj;
                                        c.a aVarE11 = cVar.e(messenger2);
                                        if (aVarE11 == null || (eVarE5 = aVarE11.e(i12)) == null) {
                                            messenger = messenger2;
                                            i11 = i11;
                                        } else {
                                            if (i11 != 0) {
                                                messenger = messenger2;
                                                uVar = new u(cVar, aVarE11, i12, intent, messenger, i11);
                                            } else {
                                                messenger = messenger2;
                                            }
                                            i11 = i11;
                                            if (eVarE5.d(intent, uVar)) {
                                                if (MediaRouteProviderService.f3366f) {
                                                    aVarE11.toString();
                                                    Objects.toString(intent);
                                                }
                                            }
                                        }
                                        messenger2 = messenger;
                                    }
                                    break;
                                case 10:
                                    if (obj == null || (obj instanceof Bundle)) {
                                        Bundle bundle = (Bundle) obj;
                                        o oVar2 = bundle != null ? new o(bundle) : null;
                                        if (oVar2 != null) {
                                            oVar2.a();
                                            v vVar = oVar2.f3438b;
                                            vVar.a();
                                            if (!vVar.f3536b.contains(null)) {
                                                oVar = oVar2;
                                            }
                                        }
                                        c.a aVarE12 = cVar.e(messenger2);
                                        if (aVarE12 != null) {
                                            if (!Objects.equals(aVarE12.f3384d, oVar)) {
                                                aVarE12.f3384d = oVar;
                                                c.this.g();
                                            }
                                            if (MediaRouteProviderService.f3366f) {
                                                aVarE12.toString();
                                                Objects.toString(oVar);
                                                Objects.toString(cVar.f3379c);
                                            }
                                            MediaRouteProviderService.e(messenger2, i11);
                                        }
                                    }
                                    break;
                                case 11:
                                    String string3 = bundlePeekData.getString("memberRouteId");
                                    if (string3 != null && (aVarE4 = cVar.e(messenger2)) != null && (bundleB = aVarE4.b(i12, string3)) != null) {
                                        if (MediaRouteProviderService.f3366f) {
                                            aVarE4.toString();
                                        }
                                        MediaRouteProviderService.f(messenger2, 6, i11, 3, bundleB, null);
                                    }
                                    break;
                                case 12:
                                    String string4 = bundlePeekData.getString("memberRouteId");
                                    if (string4 != null && (aVarE5 = cVar.e(messenger2)) != null) {
                                        p.e eVarE6 = aVarE5.e(i12);
                                        if (eVarE6 instanceof p.b) {
                                            ((p.b) eVarE6).n(string4);
                                            if (MediaRouteProviderService.f3366f) {
                                                aVarE5.toString();
                                            }
                                            MediaRouteProviderService.e(messenger2, i11);
                                        }
                                    }
                                    break;
                                case 13:
                                    String string5 = bundlePeekData.getString("memberRouteId");
                                    if (string5 != null && (aVarE6 = cVar.e(messenger2)) != null) {
                                        p.e eVarE7 = aVarE6.e(i12);
                                        if (eVarE7 instanceof p.b) {
                                            ((p.b) eVarE7).o(string5);
                                            if (MediaRouteProviderService.f3366f) {
                                                aVarE6.toString();
                                            }
                                            MediaRouteProviderService.e(messenger2, i11);
                                        }
                                    }
                                    break;
                                case 14:
                                    ArrayList<String> stringArrayList = bundlePeekData.getStringArrayList("memberRouteIds");
                                    if (stringArrayList != null && (aVarE7 = cVar.e(messenger2)) != null) {
                                        p.e eVarE8 = aVarE7.e(i12);
                                        if (eVarE8 instanceof p.b) {
                                            ((p.b) eVarE8).p(stringArrayList);
                                            if (MediaRouteProviderService.f3366f) {
                                                aVarE7.toString();
                                                Objects.toString(stringArrayList);
                                            }
                                            MediaRouteProviderService.e(messenger2, i11);
                                        }
                                    }
                                    break;
                            }
                        }
                        if (MediaRouteProviderService.f3366f) {
                            MediaRouteProviderService.c(messenger2);
                            Objects.toString(obj);
                            Objects.toString(bundlePeekData);
                        }
                        if (i11 != 0) {
                            MediaRouteProviderService.f(messenger2, 0, i11, 0, null, null);
                            return;
                        }
                        return;
                    }
                } catch (NullPointerException unused2) {
                }
            }
            boolean z10 = MediaRouteProviderService.f3366f;
        }
    }

    @SuppressLint({"NewApi"})
    public MediaRouteProviderService() {
        if (Build.VERSION.SDK_INT >= 30) {
            this.f3371e = new b(this);
        } else {
            this.f3371e = new c(this);
        }
        c cVar = this.f3371e;
        cVar.getClass();
        this.f3369c = cVar.new b();
    }

    public static Bundle a(r rVar, int i10) {
        List arrayList = null;
        if (rVar == null) {
            return null;
        }
        List<n> list = (List) rVar.f3508c;
        boolean z10 = rVar.f3507b;
        if (i10 < 4) {
            z10 = false;
        }
        for (n nVar : list) {
            if (i10 >= nVar.f3426a.getInt("minClientVersion", 1) && i10 <= nVar.f3426a.getInt("maxClientVersion", NetworkUtil.UNAVAILABLE)) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                } else if (arrayList.contains(nVar)) {
                    throw new IllegalArgumentException("route descriptor already added");
                }
                arrayList.add(nVar);
            }
        }
        if (arrayList == null) {
            arrayList = Collections.EMPTY_LIST;
        }
        Bundle bundle = new Bundle();
        if (arrayList != null && !arrayList.isEmpty()) {
            int size = arrayList.size();
            ArrayList<? extends Parcelable> arrayList2 = new ArrayList<>(size);
            for (int i11 = 0; i11 < size; i11++) {
                arrayList2.add(((n) arrayList.get(i11)).f3426a);
            }
            bundle.putParcelableArrayList("routes", arrayList2);
        }
        bundle.putBoolean("supportsDynamicGroupRoute", z10);
        return bundle;
    }

    public static String c(Messenger messenger) {
        return "Client connection " + messenger.getBinder().toString();
    }

    public static void e(Messenger messenger, int i10) {
        if (i10 != 0) {
            f(messenger, 1, i10, 0, null, null);
        }
    }

    public static void f(Messenger messenger, int i10, int i11, int i12, Bundle bundle, Bundle bundle2) {
        Message messageObtain = Message.obtain();
        messageObtain.what = i10;
        messageObtain.arg1 = i11;
        messageObtain.arg2 = i12;
        messageObtain.obj = bundle;
        messageObtain.setData(bundle2);
        try {
            messenger.send(messageObtain);
        } catch (DeadObjectException unused) {
        } catch (RemoteException e10) {
            Log.e("MediaRouteProviderSrv", "Could not send message to " + c(messenger), e10);
        }
    }

    @Override // android.app.Service, android.content.ContextWrapper
    public final void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        this.f3371e.a(context);
    }

    public final void b() {
        p pVarD;
        if (this.f3370d != null || (pVarD = d()) == null) {
            return;
        }
        String packageName = pVarD.f3441b.f3464a.getPackageName();
        if (packageName.equals(getPackageName())) {
            this.f3370d = pVarD;
            w.b();
            pVarD.f3443d = this.f3369c;
        } else {
            StringBuilder sbB = androidx.appcompat.app.r.b("onCreateMediaRouteProvider() returned a provider whose package name does not match the package name of the service.  A media route provider service can only export its own media route providers.  Provider package name: ", packageName, ".  Service package name: ");
            sbB.append(getPackageName());
            sbB.append(".");
            throw new IllegalStateException(sbB.toString());
        }
    }

    public abstract p d();

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        return this.f3371e.b(intent);
    }

    @Override // android.app.Service
    public final void onDestroy() {
        p pVar = this.f3370d;
        if (pVar != null) {
            w.b();
            pVar.f3443d = null;
        }
        super.onDestroy();
    }
}
