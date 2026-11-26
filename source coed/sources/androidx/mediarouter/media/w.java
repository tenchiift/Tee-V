package androidx.mediarouter.media;

import android.annotation.SuppressLint;
import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.IntentSender;
import android.media.AudioAttributes;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.support.v4.media.session.MediaSessionCompat;
import android.text.TextUtils;
import android.util.Log;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaLoadRequestData;
import com.google.android.gms.cast.MediaQueueData;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.SessionState;
import com.google.android.gms.internal.cast.l5;
import com.google.android.gms.internal.cast.y4;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import com.google.android.gms.tasks.Tasks;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.constant.av;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.Executor;
import org.json.JSONException;
import org.json.JSONObject;
import org.videolan.libvlc.MediaPlayer;
import org.videolan.libvlc.interfaces.IMediaList;

/* JADX INFO: loaded from: classes.dex */
public final class w {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final boolean f3555c = Log.isLoggable("MediaRouter", 3);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static d f3556d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f3557a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<b> f3558b = new ArrayList<>();

    public static abstract class a {
        public void a(w wVar) {
        }

        public void b(w wVar) {
        }

        public void c(w wVar) {
        }

        public void d(w wVar, g gVar) {
        }

        public void e(w wVar, g gVar) {
        }

        public void f(w wVar, g gVar) {
        }

        @Deprecated
        public void g(g gVar) {
        }

        public void h(w wVar, g gVar) {
            g(gVar);
        }

        @Deprecated
        public void i() {
        }

        public void j(w wVar, g gVar, int i10) {
            i();
        }

        public void k(g gVar) {
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final w f3559a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a f3560b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public v f3561c = v.f3534c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3562d;

        public b(w wVar, a aVar) {
            this.f3559a = wVar;
            this.f3560b = aVar;
        }
    }

    public static abstract class c {
        @SuppressLint({"UnknownNullness"})
        public void a(Bundle bundle, String str) {
        }

        public void b(Bundle bundle) {
        }
    }

    public static final class d {
        public C0034d A;
        public MediaSessionCompat B;
        public final b C;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f3563a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f3564b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final androidx.mediarouter.media.e f3565c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final ArrayList<WeakReference<w>> f3566d = new ArrayList<>();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final ArrayList<g> f3567e = new ArrayList<>();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final HashMap f3568f = new HashMap();

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final ArrayList<f> f3569g = new ArrayList<>();

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final ArrayList<g> f3570h = new ArrayList<>();

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final u0 f3571i;
        public final f j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final c f3572k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final v0.d f3573l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final boolean f3574m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public n0 f3575n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public g f3576o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public g f3577p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public g f3578q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public p.e f3579r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public g f3580s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public p.b f3581t;
        public final HashMap u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public o f3582v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public o f3583w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public int f3584x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public com.google.android.gms.internal.cast.d f3585y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public e f3586z;

        public class a implements MediaSessionCompat.f {
            public a() {
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.f
            public final void a() {
                d.this.getClass();
            }
        }

        public class b implements p.b.c {
            public b() {
            }

            @Override // androidx.mediarouter.media.p.b.c
            public final void a(p.b bVar, n nVar, Collection<p.b.C0031b> collection) {
                d dVar = d.this;
                if (bVar != dVar.f3581t || nVar == null) {
                    if (bVar == dVar.f3579r) {
                        if (nVar != null) {
                            dVar.m(dVar.f3578q, nVar);
                        }
                        dVar.f3578q.l(collection);
                        return;
                    }
                    return;
                }
                f fVar = dVar.f3580s.f3610a;
                String strD = nVar.d();
                g gVar = new g(fVar, strD, dVar.b(fVar, strD));
                gVar.h(nVar);
                if (dVar.f3578q == gVar) {
                    return;
                }
                dVar.g(dVar, gVar, dVar.f3581t, 3, dVar.f3580s, collection);
                dVar.f3580s = null;
                dVar.f3581t = null;
            }
        }

        public final class c extends Handler {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final ArrayList<b> f3589a = new ArrayList<>();

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final ArrayList f3590b = new ArrayList();

            public c() {
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static void a(b bVar, int i10, Object obj, int i11) {
                n0 n0Var;
                w wVar = bVar.f3559a;
                a aVar = bVar.f3560b;
                int i12 = 65280 & i10;
                if (i12 != 256) {
                    if (i12 != 512) {
                        return;
                    }
                    switch (i10) {
                        case 513:
                            aVar.a(wVar);
                            break;
                        case IMediaList.Event.ItemDeleted /* 514 */:
                            aVar.c(wVar);
                            break;
                        case 515:
                            aVar.b(wVar);
                            break;
                    }
                }
                g gVar = (i10 == 264 || i10 == 262) ? (g) ((s0.c) obj).f32333b : (g) obj;
                g gVar2 = (i10 == 264 || i10 == 262) ? (g) ((s0.c) obj).f32332a : null;
                if (gVar != null) {
                    boolean zC = true;
                    if ((bVar.f3562d & 2) == 0 && !gVar.g(bVar.f3561c)) {
                        d dVar = w.f3556d;
                        zC = (((dVar != null && (n0Var = dVar.f3575n) != null) ? n0Var.f3433b : false) && gVar.c() && i10 == 262 && i11 == 3 && gVar2 != null) ? true ^ gVar2.c() : false;
                    }
                    if (zC) {
                        switch (i10) {
                            case 257:
                                aVar.d(wVar, gVar);
                                break;
                            case MediaPlayer.Event.Opening /* 258 */:
                                aVar.f(wVar, gVar);
                                break;
                            case MediaPlayer.Event.Buffering /* 259 */:
                                aVar.e(wVar, gVar);
                                break;
                            case MediaPlayer.Event.Playing /* 260 */:
                                aVar.k(gVar);
                                break;
                            case MediaPlayer.Event.Paused /* 261 */:
                                aVar.getClass();
                                break;
                            case MediaPlayer.Event.Stopped /* 262 */:
                                aVar.h(wVar, gVar);
                                break;
                            case 263:
                                aVar.j(wVar, gVar, i11);
                                break;
                            case 264:
                                aVar.h(wVar, gVar);
                                break;
                        }
                    }
                }
            }

            public final void b(int i10, Object obj) {
                obtainMessage(i10, obj).sendToTarget();
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // android.os.Handler
            public final void handleMessage(Message message) {
                int iM;
                ArrayList<b> arrayList = this.f3589a;
                d dVar = d.this;
                ArrayList<WeakReference<w>> arrayList2 = dVar.f3566d;
                v0.d dVar2 = dVar.f3573l;
                int i10 = message.what;
                Object obj = message.obj;
                int i11 = message.arg1;
                if (i10 == 259 && dVar.e().f3612c.equals(((g) obj).f3612c)) {
                    dVar.n(true);
                }
                ArrayList arrayList3 = this.f3590b;
                if (i10 == 262) {
                    g gVar = (g) ((s0.c) obj).f32333b;
                    dVar2.s(gVar);
                    if (dVar.f3576o != null && gVar.c()) {
                        int size = arrayList3.size();
                        int i12 = 0;
                        while (i12 < size) {
                            Object obj2 = arrayList3.get(i12);
                            i12++;
                            dVar2.r((g) obj2);
                        }
                        arrayList3.clear();
                    }
                } else if (i10 != 264) {
                    switch (i10) {
                        case 257:
                            dVar2.q((g) obj);
                            break;
                        case MediaPlayer.Event.Opening /* 258 */:
                            dVar2.r((g) obj);
                            break;
                        case MediaPlayer.Event.Buffering /* 259 */:
                            g gVar2 = (g) obj;
                            dVar2.getClass();
                            if (gVar2.b() != dVar2 && (iM = dVar2.m(gVar2)) >= 0) {
                                dVar2.x(dVar2.f3548r.get(iM));
                            }
                            break;
                    }
                } else {
                    g gVar3 = (g) ((s0.c) obj).f32333b;
                    arrayList3.add(gVar3);
                    dVar2.q(gVar3);
                    dVar2.s(gVar3);
                }
                try {
                    int size2 = arrayList2.size();
                    while (true) {
                        size2--;
                        if (size2 < 0) {
                            break;
                        }
                        w wVar = arrayList2.get(size2).get();
                        if (wVar == null) {
                            arrayList2.remove(size2);
                        } else {
                            arrayList.addAll(wVar.f3558b);
                        }
                    }
                    int size3 = arrayList.size();
                    for (int i13 = 0; i13 < size3; i13++) {
                        a(arrayList.get(i13), i10, obj, i11);
                    }
                } finally {
                    arrayList.clear();
                }
            }
        }

        /* JADX INFO: renamed from: androidx.mediarouter.media.w$d$d, reason: collision with other inner class name */
        public final class C0034d {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final MediaSessionCompat f3592a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public a0 f3593b;

            public C0034d(MediaSessionCompat mediaSessionCompat) {
                this.f3592a = mediaSessionCompat;
            }

            public final void a() {
                MediaSessionCompat mediaSessionCompat = this.f3592a;
                if (mediaSessionCompat != null) {
                    int i10 = d.this.f3571i.f3532d;
                    MediaSessionCompat.c cVar = mediaSessionCompat.f1180a;
                    cVar.getClass();
                    AudioAttributes.Builder builder = new AudioAttributes.Builder();
                    builder.setLegacyStreamType(i10);
                    cVar.f1197a.setPlaybackToLocal(builder.build());
                    this.f3593b = null;
                }
            }
        }

        public final class e extends androidx.mediarouter.media.e.a {
            public e() {
            }
        }

        public final class f extends p.a {
            public f() {
            }

            @Override // androidx.mediarouter.media.p.a
            public final void a(p pVar, r rVar) {
                d dVar = d.this;
                f fVarD = dVar.d(pVar);
                if (fVarD != null) {
                    dVar.l(fVarD, rVar);
                }
            }
        }

        public final class g {
        }

        @SuppressLint({"SyntheticAccessor", "NewApi"})
        public d(Context context) {
            u0 u0Var = new u0();
            u0Var.f3531c = 0;
            u0Var.f3532d = 3;
            this.f3571i = u0Var;
            this.j = new f();
            this.f3572k = new c();
            this.u = new HashMap();
            new a();
            this.C = new b();
            this.f3563a = context;
            this.f3574m = ((ActivityManager) context.getSystemService("activity")).isLowRamDevice();
            int i10 = Build.VERSION.SDK_INT;
            if (i10 >= 30) {
                int i11 = o0.f3439a;
                Intent intent = new Intent(context, (Class<?>) o0.class);
                intent.setPackage(context.getPackageName());
                this.f3564b = context.getPackageManager().queryBroadcastReceivers(intent, 0).size() > 0;
            } else {
                this.f3564b = false;
            }
            if (this.f3564b) {
                this.f3565c = new androidx.mediarouter.media.e(context, new e());
            } else {
                this.f3565c = null;
            }
            this.f3573l = i10 >= 24 ? new v0.a(context, this) : new v0.d(context, this);
        }

        public final void a(p pVar) {
            if (d(pVar) == null) {
                f fVar = new f(pVar);
                this.f3569g.add(fVar);
                if (w.f3555c) {
                    fVar.toString();
                }
                this.f3572k.b(513, fVar);
                l(fVar, pVar.f3446g);
                w.b();
                pVar.f3443d = this.j;
                pVar.i(this.f3582v);
            }
        }

        public final String b(f fVar, String str) {
            String strFlattenToShortString = fVar.f3608c.f3464a.flattenToShortString();
            String strC = a9.b.c(strFlattenToShortString, ":", str);
            ArrayList<g> arrayList = this.f3567e;
            int size = arrayList.size();
            int i10 = 0;
            while (true) {
                if (i10 >= size) {
                    i10 = -1;
                    break;
                }
                if (arrayList.get(i10).f3612c.equals(strC)) {
                    break;
                }
                i10++;
            }
            HashMap map = this.f3568f;
            if (i10 < 0) {
                map.put(new s0.c(strFlattenToShortString, str), strC);
                return strC;
            }
            Log.w("MediaRouter", x.d("Either ", str, " isn't unique in ", strFlattenToShortString, " or we're trying to assign a unique ID for an already added route"));
            int i11 = 2;
            while (true) {
                Locale locale = Locale.US;
                String str2 = strC + "_" + i11;
                int size2 = arrayList.size();
                int i12 = 0;
                while (true) {
                    if (i12 >= size2) {
                        i12 = -1;
                        break;
                    }
                    if (arrayList.get(i12).f3612c.equals(str2)) {
                        break;
                    }
                    i12++;
                }
                if (i12 < 0) {
                    map.put(new s0.c(strFlattenToShortString, str), str2);
                    return str2;
                }
                i11++;
            }
        }

        public final g c() {
            ArrayList<g> arrayList = this.f3567e;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                g gVar = arrayList.get(i10);
                i10++;
                g gVar2 = gVar;
                if (gVar2 != this.f3576o && gVar2.b() == this.f3573l && gVar2.k("android.media.intent.category.LIVE_AUDIO") && !gVar2.k("android.media.intent.category.LIVE_VIDEO") && gVar2.e()) {
                    return gVar2;
                }
            }
            return this.f3576o;
        }

        public final f d(p pVar) {
            ArrayList<f> arrayList = this.f3569g;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                if (arrayList.get(i10).f3606a == pVar) {
                    return arrayList.get(i10);
                }
            }
            return null;
        }

        public final g e() {
            g gVar = this.f3578q;
            if (gVar != null) {
                return gVar;
            }
            throw new IllegalStateException("There is no currently selected route.  The media router has not yet been fully initialized.");
        }

        public final void f() {
            if (this.f3578q.d()) {
                List<g> listUnmodifiableList = DesugarCollections.unmodifiableList(this.f3578q.u);
                HashSet hashSet = new HashSet();
                Iterator it = listUnmodifiableList.iterator();
                while (it.hasNext()) {
                    hashSet.add(((g) it.next()).f3612c);
                }
                HashMap map = this.u;
                Iterator it2 = map.entrySet().iterator();
                while (it2.hasNext()) {
                    Map.Entry entry = (Map.Entry) it2.next();
                    if (!hashSet.contains(entry.getKey())) {
                        p.e eVar = (p.e) entry.getValue();
                        eVar.i(0);
                        eVar.e();
                        it2.remove();
                    }
                }
                for (g gVar : listUnmodifiableList) {
                    if (!map.containsKey(gVar.f3612c)) {
                        p.e eVarF = gVar.b().f(gVar.f3611b, this.f3578q.f3611b);
                        eVarF.f();
                        map.put(gVar.f3612c, eVarF);
                    }
                }
            }
        }

        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        public final void g(d dVar, g gVar, p.e eVar, int i10, g gVar2, Collection<p.b.C0031b> collection) {
            final com.google.android.gms.internal.cast.d dVar2;
            e eVar2 = this.f3586z;
            if (eVar2 != null) {
                eVar2.a();
                this.f3586z = null;
            }
            e eVar3 = new e(dVar, gVar, eVar, i10, gVar2, collection);
            this.f3586z = eVar3;
            if (eVar3.f3598b != 3 || (dVar2 = this.f3585y) == null) {
                eVar3.b();
                return;
            }
            final g gVar3 = this.f3578q;
            o7.b bVar = com.google.android.gms.internal.cast.d.f10971c;
            int i11 = 0;
            final g gVar4 = eVar3.f3600d;
            bVar.a("Prepare transfer from Route(%s) to Route(%s)", gVar3, gVar4);
            final l5 l5Var = new l5();
            dVar2.f10973b.post(new Runnable() { // from class: com.google.android.gms.internal.cast.c
                @Override // java.lang.Runnable
                public final void run() {
                    j7.c cVarC;
                    j7.c cVarC2;
                    Task taskForException;
                    i iVar = dVar2.f10972a;
                    iVar.getClass();
                    o7.b bVar2 = i.f11016f;
                    boolean zIsEmpty = new HashSet(iVar.f11017a).isEmpty();
                    l5<Void> l5Var2 = l5Var;
                    if (zIsEmpty) {
                        bVar2.a("No need to prepare transfer without any callback", new Object[0]);
                        l5Var2.h();
                        return;
                    }
                    if (gVar3.f3619k != 1 || gVar4.f3619k != 0) {
                        bVar2.a("No need to prepare transfer for non cast-to-phone case", new Object[0]);
                        l5Var2.h();
                        return;
                    }
                    j7.g gVar5 = iVar.f11019c;
                    SessionState sessionState = null;
                    if (gVar5 == null) {
                        cVarC = null;
                    } else {
                        cVarC = gVar5.c();
                        if (cVarC != null) {
                            cVarC.f25591l = iVar;
                        }
                    }
                    if (cVarC == null) {
                        bVar2.a("No need to prepare transfer when there is no Cast session", new Object[0]);
                        l5Var2.h();
                        return;
                    }
                    k7.d dVarI = cVarC.i();
                    if (dVarI == null || !dVarI.j()) {
                        bVar2.a("No need to prepare transfer when there is no media session", new Object[0]);
                        j7.g gVar6 = iVar.f11019c;
                        if (gVar6 != null && (cVarC2 = gVar6.c()) != null) {
                            cVarC2.f25591l = null;
                        }
                        l5Var2.h();
                        return;
                    }
                    bVar2.a("Prepare route transfer for changing endpoint", new Object[0]);
                    iVar.f11021e = null;
                    iVar.f11018b = 1;
                    iVar.f11020d = l5Var2;
                    t7.g.b("Must be called from the main thread.");
                    if (dVarI.A()) {
                        MediaStatus mediaStatusG = dVarI.g();
                        t7.g.f(mediaStatusG);
                        if (mediaStatusG.h(262144L)) {
                            o7.n nVar = dVarI.f26334c;
                            nVar.getClass();
                            JSONObject jSONObject = new JSONObject();
                            long jB = nVar.b();
                            try {
                                jSONObject.put("requestId", jB);
                                jSONObject.put("type", "STORE_SESSION");
                                JSONObject jSONObject2 = new JSONObject();
                                jSONObject2.put("assistant_supported", true);
                                jSONObject2.put("display_supported", true);
                                jSONObject2.put("is_group", false);
                                jSONObject.put("targetDeviceCapabilities", jSONObject2);
                            } catch (JSONException e10) {
                                o7.b bVar3 = nVar.f29723a;
                                Log.w(bVar3.f29671a, bVar3.d("store session failed to create JSON message", new Object[0]), e10);
                            }
                            try {
                                nVar.c(jB, jSONObject.toString());
                                nVar.f29713y.a(jB, new m(nVar));
                                TaskCompletionSource<SessionState> taskCompletionSource = new TaskCompletionSource();
                                nVar.f29714z = taskCompletionSource;
                                taskForException = taskCompletionSource.getTask();
                            } catch (IllegalStateException e11) {
                                taskForException = Tasks.forException(e11);
                            }
                        } else {
                            TaskCompletionSource taskCompletionSource2 = new TaskCompletionSource();
                            MediaInfo mediaInfoF = dVarI.f();
                            MediaStatus mediaStatusG2 = dVarI.g();
                            if (mediaInfoF != null && mediaStatusG2 != null) {
                                Boolean bool = Boolean.TRUE;
                                long jD = dVarI.d();
                                MediaQueueData mediaQueueData = mediaStatusG2.f10482v;
                                double d10 = mediaStatusG2.f10466d;
                                if (Double.compare(d10, 2.0d) > 0 || Double.compare(d10, 0.5d) < 0) {
                                    throw new IllegalArgumentException("playbackRate must be between PLAYBACK_RATE_MIN and PLAYBACK_RATE_MAX");
                                }
                                sessionState = new SessionState(new MediaLoadRequestData(mediaInfoF, mediaQueueData, bool, jD, d10, mediaStatusG2.f10472k, mediaStatusG2.f10476o, null, null, null, null, 0L), null);
                            }
                            taskCompletionSource2.setResult(sessionState);
                            taskForException = taskCompletionSource2.getTask();
                        }
                    } else {
                        taskForException = Tasks.forException(new o7.l());
                    }
                    h hVar = new h();
                    hVar.f11011a = iVar;
                    taskForException.addOnSuccessListener(hVar).addOnFailureListener(new androidx.appcompat.app.m(iVar));
                    c3.a(c2.CAST_TRANSFER_TO_LOCAL_USED);
                }
            });
            e eVar4 = this.f3586z;
            d dVar3 = eVar4.f3603g.get();
            if (dVar3 == null || dVar3.f3586z != eVar4) {
                Log.w("MediaRouter", "Router is released. Cancel transfer");
                eVar4.a();
            } else {
                if (eVar4.f3604h != null) {
                    throw new IllegalStateException("future is already set");
                }
                eVar4.f3604h = l5Var;
                c0 c0Var = new c0(eVar4, i11);
                final c cVar = dVar3.f3572k;
                Objects.requireNonNull(cVar);
                l5Var.a(c0Var, new Executor() { // from class: androidx.mediarouter.media.d0
                    @Override // java.util.concurrent.Executor
                    public final void execute(Runnable runnable) {
                        cVar.post(runnable);
                    }
                });
            }
        }

        public final void h(g gVar, int i10) {
            if (!this.f3567e.contains(gVar)) {
                Log.w("MediaRouter", "Ignoring attempt to select removed route: " + gVar);
            } else {
                if (!gVar.f3616g) {
                    Log.w("MediaRouter", "Ignoring attempt to select disabled route: " + gVar);
                    return;
                }
                if (Build.VERSION.SDK_INT >= 30) {
                    p pVarB = gVar.b();
                    androidx.mediarouter.media.e eVar = this.f3565c;
                    if (pVarB == eVar && this.f3578q != gVar) {
                        eVar.o(gVar.f3611b);
                        return;
                    }
                }
                i(gVar, i10);
            }
        }

        /* JADX WARN: Code duplicated, block: B:12:0x0024  */
        /* JADX WARN: Code duplicated, block: B:15:0x0035 A[LOOP:0: B:13:0x0032->B:15:0x0035, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:18:0x0064  */
        /* JADX WARN: Code duplicated, block: B:19:0x0084  */
        /* JADX WARN: Instruction removed from duplicated block: B:18:0x0064, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:19:0x0084, please report this as an issue */
        public final void i(g gVar, int i10) {
            StackTraceElement[] stackTrace;
            StringBuilder sb2;
            int i11;
            r rVar;
            d dVar = w.f3556d;
            Context context = this.f3563a;
            if (dVar == null) {
                stackTrace = Thread.currentThread().getStackTrace();
                sb2 = new StringBuilder();
                for (i11 = 3; i11 < stackTrace.length; i11++) {
                    StackTraceElement stackTraceElement = stackTrace[i11];
                    sb2.append(stackTraceElement.getClassName());
                    sb2.append(".");
                    sb2.append(stackTraceElement.getMethodName());
                    sb2.append(":");
                    sb2.append(stackTraceElement.getLineNumber());
                    sb2.append("  ");
                }
                if (w.f3556d == null) {
                    Log.w("MediaRouter", "setSelectedRouteInternal is called while sGlobal is null: pkgName=" + context.getPackageName() + ", callers=" + sb2.toString());
                } else {
                    Log.w("MediaRouter", "Default route is selected while a BT route is available: pkgName=" + context.getPackageName() + ", callers=" + sb2.toString());
                }
            } else if (this.f3577p != null) {
                gVar.getClass();
                w.b();
                g gVar2 = w.f3556d.f3576o;
                if (gVar2 == null) {
                    throw new IllegalStateException("There is no default route.  The media router has not yet been fully initialized.");
                }
                if (gVar2 == gVar) {
                    stackTrace = Thread.currentThread().getStackTrace();
                    sb2 = new StringBuilder();
                    while (i11 < stackTrace.length) {
                        StackTraceElement stackTraceElement2 = stackTrace[i11];
                        sb2.append(stackTraceElement2.getClassName());
                        sb2.append(".");
                        sb2.append(stackTraceElement2.getMethodName());
                        sb2.append(":");
                        sb2.append(stackTraceElement2.getLineNumber());
                        sb2.append("  ");
                    }
                    if (w.f3556d == null) {
                        Log.w("MediaRouter", "setSelectedRouteInternal is called while sGlobal is null: pkgName=" + context.getPackageName() + ", callers=" + sb2.toString());
                    } else {
                        Log.w("MediaRouter", "Default route is selected while a BT route is available: pkgName=" + context.getPackageName() + ", callers=" + sb2.toString());
                    }
                }
            }
            if (this.f3578q == gVar) {
                return;
            }
            if (this.f3580s != null) {
                this.f3580s = null;
                p.b bVar = this.f3581t;
                if (bVar != null) {
                    bVar.i(3);
                    this.f3581t.e();
                    this.f3581t = null;
                }
            }
            if (this.f3564b && (rVar = gVar.f3610a.f3609d) != null && rVar.f3507b) {
                p.b bVarD = gVar.b().d(gVar.f3611b);
                if (bVarD != null) {
                    bVarD.q(j0.a.d(context), this.C);
                    this.f3580s = gVar;
                    this.f3581t = bVarD;
                    bVarD.f();
                    return;
                }
                Log.w("MediaRouter", "setSelectedRouteInternal: Failed to create dynamic group route controller. route=" + gVar);
            }
            p.e eVarE = gVar.b().e(gVar.f3611b);
            if (eVarE != null) {
                eVarE.f();
            }
            if (w.f3555c) {
                gVar.toString();
            }
            if (this.f3578q != null) {
                g(this, gVar, eVarE, i10, null, null);
                return;
            }
            this.f3578q = gVar;
            this.f3579r = eVarE;
            Message messageObtainMessage = this.f3572k.obtainMessage(MediaPlayer.Event.Stopped, new s0.c(null, gVar));
            messageObtainMessage.arg1 = i10;
            messageObtainMessage.sendToTarget();
        }

        /* JADX WARN: Code duplicated, block: B:35:0x0083  */
        /* JADX WARN: Code duplicated, block: B:42:0x0093  */
        /* JADX WARN: Code duplicated, block: B:45:0x009e  */
        public final void j() {
            boolean z10;
            v.a aVar = new v.a();
            ArrayList<WeakReference<w>> arrayList = this.f3566d;
            int size = arrayList.size();
            int i10 = 0;
            boolean z11 = false;
            boolean z12 = false;
            while (true) {
                size--;
                z10 = this.f3574m;
                if (size < 0) {
                    break;
                }
                w wVar = arrayList.get(size).get();
                if (wVar == null) {
                    arrayList.remove(size);
                } else {
                    ArrayList<b> arrayList2 = wVar.f3558b;
                    int size2 = arrayList2.size();
                    i10 += size2;
                    for (int i11 = 0; i11 < size2; i11++) {
                        b bVar = arrayList2.get(i11);
                        aVar.b(bVar.f3561c);
                        int i12 = bVar.f3562d;
                        if ((i12 & 1) != 0) {
                            z11 = true;
                            z12 = true;
                        }
                        if ((i12 & 4) != 0 && !z10) {
                            z11 = true;
                        }
                        if ((i12 & 8) != 0) {
                            z11 = true;
                        }
                    }
                }
            }
            this.f3584x = i10;
            v vVarC = z11 ? aVar.c() : v.f3534c;
            v vVarC2 = aVar.c();
            boolean z13 = this.f3564b;
            androidx.mediarouter.media.e eVar = this.f3565c;
            if (z13) {
                o oVar = this.f3583w;
                if (oVar != null) {
                    oVar.a();
                    if (!oVar.f3438b.equals(vVarC2) || this.f3583w.b() != z12) {
                        if (vVarC2.c() || z12) {
                            this.f3583w = new o(vVarC2, z12);
                        } else if (this.f3583w != null) {
                            this.f3583w = null;
                        }
                        if (w.f3555c) {
                            Objects.toString(this.f3583w);
                        }
                        eVar.i(this.f3583w);
                    }
                } else if (vVarC2.c()) {
                    this.f3583w = new o(vVarC2, z12);
                    if (w.f3555c) {
                        Objects.toString(this.f3583w);
                    }
                    eVar.i(this.f3583w);
                } else {
                    this.f3583w = new o(vVarC2, z12);
                    if (w.f3555c) {
                        Objects.toString(this.f3583w);
                    }
                    eVar.i(this.f3583w);
                }
            }
            o oVar2 = this.f3582v;
            if (oVar2 != null) {
                oVar2.a();
                if (oVar2.f3438b.equals(vVarC) && this.f3582v.b() == z12) {
                    return;
                }
            }
            if (!vVarC.c() || z12) {
                this.f3582v = new o(vVarC, z12);
            } else if (this.f3582v == null) {
                return;
            } else {
                this.f3582v = null;
            }
            if (w.f3555c) {
                Objects.toString(this.f3582v);
            }
            if (z11 && !z12 && z10) {
                Log.i("MediaRouter", "Forcing passive route discovery on a low-RAM device, system performance may be affected.  Please consider using CALLBACK_FLAG_REQUEST_DISCOVERY instead of CALLBACK_FLAG_FORCE_DISCOVERY.");
            }
            ArrayList<f> arrayList3 = this.f3569g;
            int size3 = arrayList3.size();
            for (int i13 = 0; i13 < size3; i13++) {
                p pVar = arrayList3.get(i13).f3606a;
                if (pVar != eVar) {
                    pVar.i(this.f3582v);
                }
            }
        }

        @SuppressLint({"NewApi"})
        public final void k() {
            g gVar = this.f3578q;
            if (gVar == null) {
                C0034d c0034d = this.A;
                if (c0034d != null) {
                    c0034d.a();
                    return;
                }
                return;
            }
            int i10 = gVar.f3623o;
            u0 u0Var = this.f3571i;
            u0Var.f3529a = i10;
            u0Var.f3530b = gVar.f3624p;
            u0Var.f3531c = gVar.f3622n;
            u0Var.f3532d = gVar.f3620l;
            if (this.f3564b && gVar.b() == this.f3565c) {
                u0Var.f3533e = androidx.mediarouter.media.e.l(this.f3579r);
            } else {
                u0Var.f3533e = null;
            }
            ArrayList<g> arrayList = this.f3570h;
            if (arrayList.size() > 0) {
                arrayList.get(0).getClass();
                throw null;
            }
            C0034d c0034d2 = this.A;
            if (c0034d2 != null) {
                g gVar2 = this.f3578q;
                g gVar3 = this.f3576o;
                if (gVar3 == null) {
                    throw new IllegalStateException("There is no default route.  The media router has not yet been fully initialized.");
                }
                if (gVar2 == gVar3 || gVar2 == this.f3577p) {
                    c0034d2.a();
                    return;
                }
                int i11 = u0Var.f3531c == 1 ? 2 : 0;
                int i12 = u0Var.f3530b;
                int i13 = u0Var.f3529a;
                String str = u0Var.f3533e;
                MediaSessionCompat mediaSessionCompat = c0034d2.f3592a;
                if (mediaSessionCompat != null) {
                    a0 a0Var = c0034d2.f3593b;
                    if (a0Var != null && i11 == 0 && i12 == 0) {
                        a0Var.f3098d = i13;
                        a0Var.a().setCurrentVolume(i13);
                    } else {
                        a0 a0Var2 = new a0(c0034d2, i11, i12, i13, str);
                        c0034d2.f3593b = a0Var2;
                        mediaSessionCompat.f1180a.f1197a.setPlaybackToRemote(a0Var2.a());
                    }
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:17:0x003a  */
        /* JADX WARN: Multi-variable type inference failed */
        public final void l(f fVar, r rVar) {
            boolean z10;
            int i10;
            r rVar2 = fVar.f3609d;
            ArrayList arrayList = fVar.f3607b;
            if (rVar2 != rVar) {
                fVar.f3609d = rVar;
                ArrayList<g> arrayList2 = this.f3567e;
                c cVar = this.f3572k;
                if (rVar != null) {
                    List<n> list = (List) rVar.f3508c;
                    int size = list.size();
                    int i11 = 0;
                    while (true) {
                        if (i11 < size) {
                            n nVar = (n) list.get(i11);
                            if (nVar != null && nVar.i()) {
                                i11++;
                            } else if (rVar != this.f3573l.f3446g) {
                                Log.w("MediaRouter", "Ignoring invalid provider descriptor: " + rVar);
                                z10 = false;
                                i10 = 0;
                            }
                        }
                        ArrayList arrayList3 = new ArrayList();
                        ArrayList arrayList4 = new ArrayList();
                        int i12 = 0;
                        boolean z11 = false;
                        for (n nVar2 : list) {
                            if (nVar2 == null || !nVar2.i()) {
                                Log.w("MediaRouter", "Ignoring invalid system route descriptor: " + nVar2);
                            } else {
                                String strD = nVar2.d();
                                int size2 = arrayList.size();
                                int i13 = 0;
                                while (true) {
                                    if (i13 >= size2) {
                                        i13 = -1;
                                        break;
                                    } else if (((g) arrayList.get(i13)).f3611b.equals(strD)) {
                                        break;
                                    } else {
                                        i13++;
                                    }
                                }
                                if (i13 < 0) {
                                    g gVar = new g(fVar, strD, b(fVar, strD));
                                    int i14 = i12 + 1;
                                    arrayList.add(i12, gVar);
                                    arrayList2.add(gVar);
                                    if (nVar2.b().size() > 0) {
                                        arrayList3.add(new s0.c(gVar, nVar2));
                                    } else {
                                        gVar.h(nVar2);
                                        if (w.f3555c) {
                                            gVar.toString();
                                        }
                                        cVar.b(257, gVar);
                                    }
                                    i12 = i14;
                                } else if (i13 < i12) {
                                    Log.w("MediaRouter", "Ignoring route descriptor with duplicate id: " + nVar2);
                                } else {
                                    g gVar2 = (g) arrayList.get(i13);
                                    int i15 = i12 + 1;
                                    Collections.swap(arrayList, i13, i12);
                                    if (nVar2.b().size() > 0) {
                                        arrayList4.add(new s0.c(gVar2, nVar2));
                                    } else if (m(gVar2, nVar2) != 0 && gVar2 == this.f3578q) {
                                        i12 = i15;
                                        z11 = true;
                                    }
                                    i12 = i15;
                                }
                            }
                        }
                        int size3 = arrayList3.size();
                        int i16 = 0;
                        while (i16 < size3) {
                            Object obj = arrayList3.get(i16);
                            i16++;
                            s0.c cVar2 = (s0.c) obj;
                            g gVar3 = (g) cVar2.f32332a;
                            gVar3.h((n) cVar2.f32333b);
                            if (w.f3555c) {
                                gVar3.toString();
                            }
                            cVar.b(257, gVar3);
                        }
                        int size4 = arrayList4.size();
                        boolean z12 = z11;
                        int i17 = 0;
                        while (i17 < size4) {
                            Object obj2 = arrayList4.get(i17);
                            i17++;
                            s0.c cVar3 = (s0.c) obj2;
                            g gVar4 = (g) cVar3.f32332a;
                            if (m(gVar4, (n) cVar3.f32333b) != 0 && gVar4 == this.f3578q) {
                                z12 = true;
                            }
                        }
                        z10 = z12;
                        i10 = i12;
                    }
                } else {
                    Log.w("MediaRouter", "Ignoring invalid provider descriptor: " + rVar);
                    z10 = false;
                    i10 = 0;
                }
                for (int size5 = arrayList.size() - 1; size5 >= i10; size5--) {
                    g gVar5 = (g) arrayList.get(size5);
                    gVar5.h(null);
                    arrayList2.remove(gVar5);
                }
                n(z10);
                for (int size6 = arrayList.size() - 1; size6 >= i10; size6--) {
                    g gVar6 = (g) arrayList.remove(size6);
                    if (w.f3555c) {
                        Objects.toString(gVar6);
                    }
                    cVar.b(MediaPlayer.Event.Opening, gVar6);
                }
                if (w.f3555c) {
                    fVar.toString();
                }
                cVar.b(515, fVar);
            }
        }

        public final int m(g gVar, n nVar) {
            int iH = gVar.h(nVar);
            if (iH != 0) {
                int i10 = iH & 1;
                c cVar = this.f3572k;
                if (i10 != 0) {
                    if (w.f3555c) {
                        gVar.toString();
                    }
                    cVar.b(MediaPlayer.Event.Buffering, gVar);
                }
                if ((iH & 2) != 0) {
                    if (w.f3555c) {
                        gVar.toString();
                    }
                    cVar.b(MediaPlayer.Event.Playing, gVar);
                }
                if ((iH & 4) != 0) {
                    if (w.f3555c) {
                        gVar.toString();
                    }
                    cVar.b(MediaPlayer.Event.Paused, gVar);
                }
            }
            return iH;
        }

        public final void n(boolean z10) {
            g gVar = this.f3576o;
            if (gVar != null && !gVar.e()) {
                Log.i("MediaRouter", "Clearing the default route because it is no longer selectable: " + this.f3576o);
                this.f3576o = null;
            }
            g gVar2 = this.f3576o;
            v0.d dVar = this.f3573l;
            ArrayList<g> arrayList = this.f3567e;
            if (gVar2 == null && !arrayList.isEmpty()) {
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    g gVar3 = arrayList.get(i10);
                    i10++;
                    g gVar4 = gVar3;
                    if (gVar4.b() == dVar && gVar4.f3611b.equals("DEFAULT_ROUTE") && gVar4.e()) {
                        this.f3576o = gVar4;
                        Log.i("MediaRouter", "Found default route: " + this.f3576o);
                        break;
                    }
                }
            }
            g gVar5 = this.f3577p;
            if (gVar5 != null && !gVar5.e()) {
                Log.i("MediaRouter", "Clearing the bluetooth route because it is no longer selectable: " + this.f3577p);
                this.f3577p = null;
            }
            if (this.f3577p == null && !arrayList.isEmpty()) {
                int size2 = arrayList.size();
                int i11 = 0;
                while (i11 < size2) {
                    g gVar6 = arrayList.get(i11);
                    i11++;
                    g gVar7 = gVar6;
                    if (gVar7.b() == dVar && gVar7.k("android.media.intent.category.LIVE_AUDIO") && !gVar7.k("android.media.intent.category.LIVE_VIDEO") && gVar7.e()) {
                        this.f3577p = gVar7;
                        Log.i("MediaRouter", "Found bluetooth route: " + this.f3577p);
                        break;
                    }
                }
            }
            g gVar8 = this.f3578q;
            if (gVar8 == null || !gVar8.f3616g) {
                Log.i("MediaRouter", "Unselecting the current route because it is no longer selectable: " + this.f3578q);
                i(c(), 0);
                return;
            }
            if (z10) {
                f();
                k();
            }
        }
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final p.e f3597a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f3598b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final g f3599c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final g f3600d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final g f3601e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final ArrayList f3602f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final WeakReference<d> f3603g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public l5 f3604h = null;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f3605i = false;
        public boolean j = false;

        public e(d dVar, g gVar, p.e eVar, int i10, g gVar2, Collection<p.b.C0031b> collection) {
            this.f3603g = new WeakReference<>(dVar);
            this.f3600d = gVar;
            this.f3597a = eVar;
            this.f3598b = i10;
            this.f3599c = dVar.f3578q;
            this.f3601e = gVar2;
            this.f3602f = collection != null ? new ArrayList(collection) : null;
            dVar.f3572k.postDelayed(new b0(this, 0), 15000L);
        }

        public final void a() {
            if (this.f3605i || this.j) {
                return;
            }
            this.j = true;
            p.e eVar = this.f3597a;
            if (eVar != null) {
                eVar.i(0);
                eVar.e();
            }
        }

        public final void b() {
            l5 l5Var;
            g gVar = this.f3599c;
            int i10 = this.f3598b;
            WeakReference<d> weakReference = this.f3603g;
            w.b();
            if (this.f3605i || this.j) {
                return;
            }
            d dVar = weakReference.get();
            if (dVar == null || dVar.f3586z != this || ((l5Var = this.f3604h) != null && (l5Var.f11053a instanceof y4))) {
                a();
                return;
            }
            this.f3605i = true;
            dVar.f3586z = null;
            d dVar2 = weakReference.get();
            if (dVar2 != null) {
                HashMap map = dVar2.u;
                if (dVar2.f3578q == gVar) {
                    Message messageObtainMessage = dVar2.f3572k.obtainMessage(263, gVar);
                    messageObtainMessage.arg1 = i10;
                    messageObtainMessage.sendToTarget();
                    p.e eVar = dVar2.f3579r;
                    if (eVar != null) {
                        eVar.i(i10);
                        dVar2.f3579r.e();
                    }
                    if (!map.isEmpty()) {
                        for (p.e eVar2 : map.values()) {
                            eVar2.i(i10);
                            eVar2.e();
                        }
                        map.clear();
                    }
                    dVar2.f3579r = null;
                }
            }
            d dVar3 = weakReference.get();
            if (dVar3 == null) {
                return;
            }
            d.c cVar = dVar3.f3572k;
            g gVar2 = this.f3600d;
            dVar3.f3578q = gVar2;
            dVar3.f3579r = this.f3597a;
            g gVar3 = this.f3601e;
            if (gVar3 == null) {
                Message messageObtainMessage2 = cVar.obtainMessage(MediaPlayer.Event.Stopped, new s0.c(gVar, gVar2));
                messageObtainMessage2.arg1 = i10;
                messageObtainMessage2.sendToTarget();
            } else {
                Message messageObtainMessage3 = cVar.obtainMessage(264, new s0.c(gVar3, gVar2));
                messageObtainMessage3.arg1 = i10;
                messageObtainMessage3.sendToTarget();
            }
            dVar3.u.clear();
            dVar3.f();
            dVar3.k();
            ArrayList arrayList = this.f3602f;
            if (arrayList != null) {
                dVar3.f3578q.l(arrayList);
            }
        }
    }

    public static final class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final p f3606a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList f3607b = new ArrayList();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final p.d f3608c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public r f3609d;

        public f(p pVar) {
            this.f3606a = pVar;
            this.f3608c = pVar.f3441b;
        }

        public final g a(String str) {
            ArrayList arrayList = this.f3607b;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                if (((g) arrayList.get(i10)).f3611b.equals(str)) {
                    return (g) arrayList.get(i10);
                }
            }
            return null;
        }

        public final String toString() {
            return "MediaRouter.RouteProviderInfo{ packageName=" + this.f3608c.f3464a.getPackageName() + " }";
        }
    }

    public static class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final f f3610a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f3611b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f3612c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f3613d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f3614e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public Uri f3615f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f3616g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f3617h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f3618i;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f3619k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f3620l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f3621m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f3622n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f3623o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f3624p;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public Bundle f3626r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public IntentSender f3627s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public n f3628t;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public v.a f3629v;
        public final ArrayList<IntentFilter> j = new ArrayList<>();

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f3625q = -1;
        public ArrayList u = new ArrayList();

        public static final class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final p.b.C0031b f3630a;

            public a(p.b.C0031b c0031b) {
                this.f3630a = c0031b;
            }
        }

        public g(f fVar, String str, String str2) {
            this.f3610a = fVar;
            this.f3611b = str;
            this.f3612c = str2;
        }

        public final a a(g gVar) {
            v.a aVar = this.f3629v;
            if (aVar == null || !aVar.containsKey(gVar.f3612c)) {
                return null;
            }
            return new a((p.b.C0031b) this.f3629v.get(gVar.f3612c));
        }

        public final p b() {
            f fVar = this.f3610a;
            fVar.getClass();
            w.b();
            return fVar.f3606a;
        }

        public final boolean c() {
            w.b();
            g gVar = w.f3556d.f3576o;
            if (gVar != null) {
                return gVar == this || this.f3621m == 3 || (TextUtils.equals(b().f3441b.f3464a.getPackageName(), "android") && k("android.media.intent.category.LIVE_AUDIO") && !k("android.media.intent.category.LIVE_VIDEO"));
            }
            throw new IllegalStateException("There is no default route.  The media router has not yet been fully initialized.");
        }

        public final boolean d() {
            return DesugarCollections.unmodifiableList(this.u).size() >= 1;
        }

        public final boolean e() {
            return this.f3628t != null && this.f3616g;
        }

        public final boolean f() {
            w.b();
            return w.f3556d.e() == this;
        }

        public final boolean g(v vVar) {
            if (vVar == null) {
                throw new IllegalArgumentException("selector must not be null");
            }
            w.b();
            ArrayList<IntentFilter> arrayList = this.j;
            if (arrayList != null) {
                vVar.a();
                int size = vVar.f3536b.size();
                if (size != 0) {
                    int size2 = arrayList.size();
                    for (int i10 = 0; i10 < size2; i10++) {
                        IntentFilter intentFilter = arrayList.get(i10);
                        if (intentFilter != null) {
                            for (int i11 = 0; i11 < size; i11++) {
                                if (intentFilter.hasCategory(vVar.f3536b.get(i11))) {
                                    return true;
                                }
                            }
                        }
                    }
                }
            }
            return false;
        }

        public final int h(n nVar) {
            int i10;
            g gVar;
            int iCountActions;
            if (this.f3628t != nVar) {
                this.f3628t = nVar;
                if (nVar != null) {
                    Bundle bundle = nVar.f3426a;
                    if (Objects.equals(this.f3613d, nVar.e())) {
                        i10 = 0;
                    } else {
                        this.f3613d = nVar.e();
                        i10 = 1;
                    }
                    if (!Objects.equals(this.f3614e, bundle.getString("status"))) {
                        this.f3614e = bundle.getString("status");
                        i10 = 1;
                    }
                    if (!Objects.equals(this.f3615f, nVar.c())) {
                        this.f3615f = nVar.c();
                        i10 = 1;
                    }
                    if (this.f3616g != bundle.getBoolean("enabled", true)) {
                        this.f3616g = bundle.getBoolean("enabled", true);
                        i10 = 1;
                    }
                    if (this.f3617h != bundle.getInt("connectionState", 0)) {
                        this.f3617h = bundle.getInt("connectionState", 0);
                        i10 = 1;
                    }
                    nVar.a();
                    List<IntentFilter> list = nVar.f3428c;
                    ArrayList<IntentFilter> arrayList = this.j;
                    if (arrayList != list) {
                        if (arrayList == null || list == null) {
                            arrayList.clear();
                            nVar.a();
                            arrayList.addAll(nVar.f3428c);
                            i10 = 1;
                        } else {
                            ListIterator<IntentFilter> listIterator = arrayList.listIterator();
                            ListIterator<IntentFilter> listIterator2 = list.listIterator();
                            while (true) {
                                if (listIterator.hasNext() && listIterator2.hasNext()) {
                                    IntentFilter next = listIterator.next();
                                    IntentFilter next2 = listIterator2.next();
                                    if (next != next2) {
                                        if (next != null && next2 != null && (iCountActions = next.countActions()) == next2.countActions()) {
                                            int i11 = 0;
                                            while (true) {
                                                if (i11 >= iCountActions) {
                                                    int iCountCategories = next.countCategories();
                                                    if (iCountCategories == next2.countCategories()) {
                                                        int i12 = 0;
                                                        while (true) {
                                                            if (i12 >= iCountCategories) {
                                                                continue;
                                                            } else if (next.getCategory(i12).equals(next2.getCategory(i12))) {
                                                                i12++;
                                                            }
                                                        }
                                                    }
                                                } else if (next.getAction(i11).equals(next2.getAction(i11))) {
                                                    i11++;
                                                }
                                            }
                                        }
                                    }
                                } else if (listIterator.hasNext() || listIterator2.hasNext()) {
                                }
                                arrayList.clear();
                                nVar.a();
                                arrayList.addAll(nVar.f3428c);
                                i10 = 1;
                            }
                        }
                    }
                    if (this.f3619k != bundle.getInt("playbackType", 1)) {
                        this.f3619k = bundle.getInt("playbackType", 1);
                        i10 = 1;
                    }
                    if (this.f3620l != bundle.getInt("playbackStream", -1)) {
                        this.f3620l = bundle.getInt("playbackStream", -1);
                        i10 = 1;
                    }
                    if (this.f3621m != bundle.getInt(av.f13202e)) {
                        this.f3621m = bundle.getInt(av.f13202e);
                        i10 = 1;
                    }
                    int i13 = 3;
                    if (this.f3622n != nVar.g()) {
                        this.f3622n = nVar.g();
                        i10 = 3;
                    }
                    if (this.f3623o != nVar.f()) {
                        this.f3623o = nVar.f();
                        i10 = 3;
                    }
                    if (this.f3624p != nVar.h()) {
                        this.f3624p = nVar.h();
                    } else {
                        i13 = i10;
                    }
                    if (this.f3625q != bundle.getInt("presentationDisplayId", -1)) {
                        this.f3625q = bundle.getInt("presentationDisplayId", -1);
                        i13 |= 5;
                    }
                    if (!Objects.equals(this.f3626r, bundle.getBundle("extras"))) {
                        this.f3626r = bundle.getBundle("extras");
                        i13 |= 1;
                    }
                    if (!Objects.equals(this.f3627s, (IntentSender) bundle.getParcelable("settingsIntent"))) {
                        this.f3627s = (IntentSender) bundle.getParcelable("settingsIntent");
                        i13 |= 1;
                    }
                    if (this.f3618i != bundle.getBoolean("canDisconnect", false)) {
                        this.f3618i = bundle.getBoolean("canDisconnect", false);
                        i13 |= 5;
                    }
                    List<String> listB = nVar.b();
                    ArrayList arrayList2 = new ArrayList();
                    boolean z10 = listB.size() != this.u.size();
                    for (String str : listB) {
                        d dVar = w.f3556d;
                        dVar.getClass();
                        String str2 = (String) dVar.f3568f.get(new s0.c(this.f3610a.f3608c.f3464a.flattenToShortString(), str));
                        ArrayList<g> arrayList3 = w.f3556d.f3567e;
                        int size = arrayList3.size();
                        int i14 = 0;
                        do {
                            if (i14 >= size) {
                                gVar = null;
                                break;
                            }
                            g gVar2 = arrayList3.get(i14);
                            i14++;
                            gVar = gVar2;
                        } while (!gVar.f3612c.equals(str2));
                        if (gVar != null) {
                            arrayList2.add(gVar);
                            if (!z10 && !this.u.contains(gVar)) {
                                z10 = true;
                            }
                        }
                    }
                    if (!z10) {
                        return i13;
                    }
                    this.u = arrayList2;
                    return i13 | 1;
                }
            }
            return 0;
        }

        public final void i(int i10) {
            p.e eVar;
            p.e eVar2;
            w.b();
            d dVar = w.f3556d;
            int iMin = Math.min(this.f3624p, Math.max(0, i10));
            HashMap map = dVar.u;
            if (this == dVar.f3578q && (eVar2 = dVar.f3579r) != null) {
                eVar2.g(iMin);
            } else {
                if (map.isEmpty() || (eVar = (p.e) map.get(this.f3612c)) == null) {
                    return;
                }
                eVar.g(iMin);
            }
        }

        public final void j(int i10) {
            p.e eVar;
            p.e eVar2;
            w.b();
            if (i10 != 0) {
                d dVar = w.f3556d;
                HashMap map = dVar.u;
                if (this == dVar.f3578q && (eVar2 = dVar.f3579r) != null) {
                    eVar2.j(i10);
                } else {
                    if (map.isEmpty() || (eVar = (p.e) map.get(this.f3612c)) == null) {
                        return;
                    }
                    eVar.j(i10);
                }
            }
        }

        public final boolean k(String str) {
            w.b();
            ArrayList<IntentFilter> arrayList = this.j;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                if (arrayList.get(i10).hasCategory(str)) {
                    return true;
                }
            }
            return false;
        }

        public final void l(Collection<p.b.C0031b> collection) {
            this.u.clear();
            if (this.f3629v == null) {
                this.f3629v = new v.a();
            }
            this.f3629v.clear();
            for (p.b.C0031b c0031b : collection) {
                g gVarA = this.f3610a.a(c0031b.f3457a.d());
                if (gVarA != null) {
                    this.f3629v.put(gVarA.f3612c, c0031b);
                    int i10 = c0031b.f3458b;
                    if (i10 == 2 || i10 == 3) {
                        this.u.add(gVarA);
                    }
                }
            }
            w.f3556d.f3572k.b(MediaPlayer.Event.Buffering, this);
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder();
            sb2.append("MediaRouter.RouteInfo{ uniqueId=" + this.f3612c + ", name=" + this.f3613d + ", description=" + this.f3614e + ", iconUri=" + this.f3615f + ", enabled=" + this.f3616g + ", connectionState=" + this.f3617h + ", canDisconnect=" + this.f3618i + ", playbackType=" + this.f3619k + ", playbackStream=" + this.f3620l + ", deviceType=" + this.f3621m + ", volumeHandling=" + this.f3622n + ", volume=" + this.f3623o + ", volumeMax=" + this.f3624p + ", presentationDisplayId=" + this.f3625q + ", extras=" + this.f3626r + ", settingsIntent=" + this.f3627s + ", providerPackageName=" + this.f3610a.f3608c.f3464a.getPackageName());
            if (d()) {
                sb2.append(", members=[");
                int size = this.u.size();
                for (int i10 = 0; i10 < size; i10++) {
                    if (i10 > 0) {
                        sb2.append(", ");
                    }
                    if (this.u.get(i10) != this) {
                        sb2.append(((g) this.u.get(i10)).f3612c);
                    }
                }
                sb2.append(']');
            }
            sb2.append(" }");
            return sb2.toString();
        }
    }

    public w(Context context) {
        this.f3557a = context;
    }

    public static void b() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            throw new IllegalStateException("The media router service must only be accessed on the application's main thread.");
        }
    }

    public static w c(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context must not be null");
        }
        b();
        if (f3556d == null) {
            d dVar = new d(context.getApplicationContext());
            f3556d = dVar;
            dVar.a(dVar.f3573l);
            androidx.mediarouter.media.e eVar = dVar.f3565c;
            if (eVar != null) {
                dVar.a(eVar);
            }
            t0 t0Var = new t0(dVar.f3563a, dVar);
            if (!t0Var.f3519f) {
                t0Var.f3519f = true;
                IntentFilter intentFilter = new IntentFilter();
                intentFilter.addAction("android.intent.action.PACKAGE_ADDED");
                intentFilter.addAction("android.intent.action.PACKAGE_REMOVED");
                intentFilter.addAction("android.intent.action.PACKAGE_CHANGED");
                intentFilter.addAction("android.intent.action.PACKAGE_REPLACED");
                intentFilter.addAction("android.intent.action.PACKAGE_RESTARTED");
                intentFilter.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
                t0.a aVar = t0Var.f3520g;
                Context context2 = t0Var.f3514a;
                Handler handler = t0Var.f3516c;
                context2.registerReceiver(aVar, intentFilter, null, handler);
                handler.post(t0Var.f3521h);
            }
        }
        ArrayList<WeakReference<w>> arrayList = f3556d.f3566d;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                w wVar = new w(context);
                arrayList.add(new WeakReference<>(wVar));
                return wVar;
            }
            w wVar2 = arrayList.get(size).get();
            if (wVar2 == null) {
                arrayList.remove(size);
            } else if (wVar2.f3557a == context) {
                return wVar2;
            }
        }
    }

    public static MediaSessionCompat.Token d() {
        d dVar = f3556d;
        d.C0034d c0034d = dVar.A;
        if (c0034d != null) {
            MediaSessionCompat mediaSessionCompat = c0034d.f3592a;
            if (mediaSessionCompat != null) {
                return mediaSessionCompat.f1180a.f1198b;
            }
            return null;
        }
        MediaSessionCompat mediaSessionCompat2 = dVar.B;
        if (mediaSessionCompat2 != null) {
            return mediaSessionCompat2.f1180a.f1198b;
        }
        return null;
    }

    public static g e() {
        b();
        return f3556d.e();
    }

    public static boolean f(v vVar, int i10) {
        if (vVar == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        b();
        d dVar = f3556d;
        ArrayList<g> arrayList = dVar.f3567e;
        if (!vVar.c()) {
            if ((i10 & 2) != 0 || !dVar.f3574m) {
                int size = arrayList.size();
                for (int i11 = 0; i11 < size; i11++) {
                    g gVar = arrayList.get(i11);
                    if (((i10 & 1) != 0 && gVar.c()) || !gVar.g(vVar)) {
                    }
                }
            }
            return true;
        }
        return false;
    }

    public static void h(int i10) {
        if (i10 < 0 || i10 > 3) {
            throw new IllegalArgumentException("Unsupported reason to unselect route");
        }
        b();
        g gVarC = f3556d.c();
        if (f3556d.e() != gVarC) {
            f3556d.h(gVarC, i10);
        }
    }

    public final void a(v vVar, a aVar, int i10) {
        b bVar;
        if (vVar == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        if (aVar == null) {
            throw new IllegalArgumentException("callback must not be null");
        }
        b();
        if (f3555c) {
            vVar.toString();
            aVar.toString();
            Integer.toHexString(i10);
        }
        ArrayList<b> arrayList = this.f3558b;
        int size = arrayList.size();
        boolean z10 = false;
        int i11 = 0;
        while (true) {
            if (i11 >= size) {
                i11 = -1;
                break;
            } else if (arrayList.get(i11).f3560b == aVar) {
                break;
            } else {
                i11++;
            }
        }
        if (i11 < 0) {
            bVar = new b(this, aVar);
            arrayList.add(bVar);
        } else {
            bVar = arrayList.get(i11);
        }
        boolean z11 = true;
        if (i10 != bVar.f3562d) {
            bVar.f3562d = i10;
            z10 = true;
        }
        v vVar2 = bVar.f3561c;
        vVar2.a();
        vVar.a();
        if (vVar2.f3536b.containsAll(vVar.f3536b)) {
            z11 = z10;
        } else {
            v.a aVar2 = new v.a(bVar.f3561c);
            aVar2.b(vVar);
            bVar.f3561c = aVar2.c();
        }
        if (z11) {
            f3556d.j();
        }
    }

    public final void g(a aVar) {
        if (aVar == null) {
            throw new IllegalArgumentException("callback must not be null");
        }
        b();
        if (f3555c) {
            aVar.toString();
        }
        ArrayList<b> arrayList = this.f3558b;
        int size = arrayList.size();
        int i10 = 0;
        while (true) {
            if (i10 >= size) {
                i10 = -1;
                break;
            } else if (arrayList.get(i10).f3560b == aVar) {
                break;
            } else {
                i10++;
            }
        }
        if (i10 >= 0) {
            arrayList.remove(i10);
            f3556d.j();
        }
    }
}
