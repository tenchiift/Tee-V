package k7;

import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.cast.AdBreakStatus;
import com.google.android.gms.cast.MediaError;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaQueueItem;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.SessionState;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.BasePendingResult;
import com.google.android.gms.tasks.TaskCompletionSource;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import org.checkerframework.checker.initialization.qual.NotOnlyInitialized;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class d implements i7.a.d {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f26331k = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final o7.n f26334c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final y f26335d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    @NotOnlyInitialized
    public final k7.b f26336e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public i7.x0 f26337f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final CopyOnWriteArrayList f26338g = new CopyOnWriteArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CopyOnWriteArrayList f26339h = new CopyOnWriteArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ConcurrentHashMap f26340i = new ConcurrentHashMap();
    public final ConcurrentHashMap j = new ConcurrentHashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f26332a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final com.google.android.gms.internal.cast.i0 f26333b = new com.google.android.gms.internal.cast.i0(Looper.getMainLooper());

    public static abstract class a {
        public void b() {
        }

        public void d() {
        }

        public void e(@RecentlyNonNull int[] iArr) {
        }

        public void l(int i10, @RecentlyNonNull int[] iArr) {
        }

        public void n(@RecentlyNonNull MediaQueueItem[] mediaQueueItemArr) {
        }

        public void p(@RecentlyNonNull int[] iArr) {
        }

        public void q(int i10, @RecentlyNonNull ArrayList arrayList, @RecentlyNonNull ArrayList arrayList2) {
        }

        public void r(@RecentlyNonNull int[] iArr) {
        }

        public void s() {
        }
    }

    @Deprecated
    public interface b {
        void a();

        void b();

        void d();

        void e();

        void l();

        void n();
    }

    public interface c extends r7.h {
    }

    /* JADX INFO: renamed from: k7.d$d, reason: collision with other inner class name */
    public interface InterfaceC0260d {
        void a(long j);
    }

    static {
        String str = o7.n.A;
    }

    public d(o7.n nVar) {
        y yVar = new y(this);
        this.f26335d = yVar;
        this.f26334c = nVar;
        nVar.f29698h = new f0(this);
        nVar.f29725c = yVar;
        this.f26336e = new k7.b(this);
    }

    public static final void B(d0 d0Var) {
        try {
            d0Var.m();
        } catch (IllegalArgumentException e10) {
            throw e10;
        } catch (Throwable unused) {
            d0Var.f(new c0(new Status(2100, null)));
        }
    }

    @RecentlyNonNull
    public static a0 u() {
        a0 a0Var = new a0(0);
        a0Var.f(new z(new Status(17, null)));
        return a0Var;
    }

    public final boolean A() {
        return this.f26337f != null;
    }

    @Override // i7.a.d
    public final void a(@RecentlyNonNull String str) {
        boolean z10;
        int i10;
        int i11;
        MediaStatus mediaStatus;
        int[] iArrM;
        o7.n nVar = this.f26334c;
        o7.q qVar = nVar.f29705p;
        o7.q qVar2 = nVar.f29704o;
        o7.q qVar3 = nVar.j;
        List<o7.q> list = nVar.f29726d;
        o7.b bVar = nVar.f29723a;
        bVar.a("message received: %s", str);
        String str2 = bVar.f29671a;
        try {
            JSONObject jSONObject = new JSONObject(str);
            String string = jSONObject.getString("type");
            long jOptLong = jSONObject.optLong("requestId", -1L);
            switch (string) {
                case "LOAD_CANCELLED":
                    qVar3.b(jOptLong, 2101, o7.n.f(jSONObject));
                    return;
                case "QUEUE_ITEMS":
                    nVar.u.b(jOptLong, 0, null);
                    nVar.h(jSONObject, "QUEUE_ITEMS");
                    if (nVar.f29698h != null) {
                        JSONArray jSONArray = jSONObject.getJSONArray("items");
                        MediaQueueItem[] mediaQueueItemArr = new MediaQueueItem[jSONArray.length()];
                        for (int i12 = 0; i12 < jSONArray.length(); i12++) {
                            mediaQueueItemArr[i12] = new MediaQueueItem.a(jSONArray.getJSONObject(i12)).a();
                        }
                        Iterator it = nVar.f29698h.f26350a.f26339h.iterator();
                        while (it.hasNext()) {
                            ((a) it.next()).n(mediaQueueItemArr);
                        }
                        return;
                    }
                    return;
                case "INVALID_REQUEST":
                    Log.w(str2, bVar.d("received unexpected error: Invalid Request.", new Object[0]));
                    Iterator<o7.q> it2 = list.iterator();
                    while (it2.hasNext()) {
                        it2.next().b(jOptLong, 2001, o7.n.f(jSONObject));
                    }
                    return;
                case "LOAD_FAILED":
                    qVar3.b(jOptLong, 2100, o7.n.f(jSONObject));
                    return;
                case "SESSION_STATE":
                    nVar.f29713y.b(jOptLong, 0, null);
                    if (nVar.f29714z != null) {
                        JSONObject jSONObjectOptJSONObject = jSONObject.has("sessionState") ? jSONObject.optJSONObject("sessionState") : null;
                        if (jSONObjectOptJSONObject != null) {
                            nVar.f29714z.setResult(SessionState.f(jSONObjectOptJSONObject));
                            return;
                        }
                        return;
                    }
                    return;
                case "ERROR":
                    Iterator<o7.q> it3 = list.iterator();
                    while (it3.hasNext()) {
                        it3.next().b(jOptLong, 2100, o7.n.f(jSONObject));
                    }
                    if (nVar.f29698h == null) {
                        return;
                    }
                    MediaError.f(jSONObject);
                    Iterator it4 = nVar.f29698h.f26350a.f26339h.iterator();
                    while (it4.hasNext()) {
                        ((a) it4.next()).getClass();
                    }
                    return;
                case "QUEUE_CHANGE":
                    nVar.f29710v.b(jOptLong, 0, null);
                    nVar.h(jSONObject, "QUEUE_CHANGE");
                    if (nVar.f29698h != null) {
                        String string2 = jSONObject.getString("changeType");
                        int[] iArrM2 = o7.n.m(jSONObject.getJSONArray("itemIds"));
                        int iOptInt = jSONObject.optInt("insertBefore", 0);
                        if (iArrM2 != null) {
                            switch (string2) {
                                case "INSERT":
                                    Iterator it5 = nVar.f29698h.f26350a.f26339h.iterator();
                                    while (it5.hasNext()) {
                                        ((a) it5.next()).l(iOptInt, iArrM2);
                                    }
                                    return;
                                case "REMOVE":
                                    Iterator it6 = nVar.f29698h.f26350a.f26339h.iterator();
                                    while (it6.hasNext()) {
                                        ((a) it6.next()).p(iArrM2);
                                    }
                                    return;
                                case "UPDATE":
                                    int[] iArrM3 = o7.n.m(jSONObject.getJSONArray("itemIds"));
                                    t7.g.g(iArrM3, "A list of item IDs is expected in a QUEUE UPDATE message.");
                                    JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("reorderItemIds");
                                    if (jSONArrayOptJSONArray == null) {
                                        Iterator it7 = nVar.f29698h.f26350a.f26339h.iterator();
                                        while (it7.hasNext()) {
                                            ((a) it7.next()).e(iArrM3);
                                        }
                                        return;
                                    }
                                    ArrayList arrayListC = o7.a.c(iArrM3);
                                    int iOptInt2 = jSONObject.optInt("insertBefore", 0);
                                    int[] iArrM4 = o7.n.m(jSONArrayOptJSONArray);
                                    t7.g.f(iArrM4);
                                    ArrayList arrayListC2 = o7.a.c(iArrM4);
                                    Iterator it8 = nVar.f29698h.f26350a.f26339h.iterator();
                                    while (it8.hasNext()) {
                                        ((a) it8.next()).q(iOptInt2, arrayListC, arrayListC2);
                                    }
                                    return;
                                case "ITEMS_CHANGE":
                                    Iterator it9 = nVar.f29698h.f26350a.f26339h.iterator();
                                    while (it9.hasNext()) {
                                        ((a) it9.next()).r(iArrM2);
                                    }
                                    return;
                                default:
                                    return;
                            }
                        }
                        return;
                    }
                    return;
                case "INVALID_PLAYER_STATE":
                    Log.w(str2, bVar.d("received unexpected error: Invalid Player State.", new Object[0]));
                    Iterator<o7.q> it10 = list.iterator();
                    while (it10.hasNext()) {
                        it10.next().b(jOptLong, 2100, o7.n.f(jSONObject));
                    }
                    return;
                case "MEDIA_STATUS":
                    JSONArray jSONArray2 = jSONObject.getJSONArray("status");
                    if (jSONArray2.length() > 0) {
                        JSONObject jSONObject2 = jSONArray2.getJSONObject(0);
                        boolean zD = qVar3.d(jOptLong);
                        qVar2.getClass();
                        synchronized (o7.q.f29717g) {
                            z10 = qVar2.f29720c != -1;
                            break;
                        }
                        if (!z10 || qVar2.d(jOptLong)) {
                            i10 = (!qVar.c() || qVar.d(jOptLong)) ? 0 : 1;
                        }
                        if (zD || (mediaStatus = nVar.f29696f) == null) {
                            MediaStatus mediaStatus2 = new MediaStatus(null, 0L, 0, 0.0d, 0, 0, 0L, 0L, 0.0d, false, null, 0, 0, null, 0, null, false, null, null, null, null);
                            mediaStatus2.i(jSONObject2, 0);
                            nVar.f29696f = mediaStatus2;
                            nVar.f29695e = SystemClock.elapsedRealtime();
                            i11 = 127;
                        } else {
                            i11 = mediaStatus.i(jSONObject2, i10);
                        }
                        if ((i11 & 1) != 0) {
                            nVar.f29695e = SystemClock.elapsedRealtime();
                            nVar.f29699i = -1;
                            nVar.l();
                        }
                        if ((i11 & 2) != 0) {
                            nVar.f29695e = SystemClock.elapsedRealtime();
                            nVar.l();
                        }
                        if ((i11 & 128) != 0) {
                            nVar.f29695e = SystemClock.elapsedRealtime();
                        }
                        if ((i11 & 4) != 0) {
                            nVar.i();
                        }
                        if ((i11 & 8) != 0) {
                            nVar.k();
                        }
                        if ((i11 & 16) != 0) {
                            nVar.j();
                        }
                        if ((i11 & 32) != 0) {
                            nVar.f29695e = SystemClock.elapsedRealtime();
                            f0 f0Var = nVar.f29698h;
                            if (f0Var != null) {
                                d dVar = f0Var.f26350a;
                                Iterator it11 = dVar.f26338g.iterator();
                                while (it11.hasNext()) {
                                    ((b) it11.next()).a();
                                }
                                Iterator it12 = dVar.f26339h.iterator();
                                while (it12.hasNext()) {
                                    ((a) it12.next()).getClass();
                                }
                            }
                        }
                        if ((i11 & 64) != 0) {
                            nVar.f29695e = SystemClock.elapsedRealtime();
                            nVar.l();
                        }
                    } else {
                        nVar.f29696f = null;
                        nVar.l();
                        nVar.i();
                        nVar.k();
                        nVar.j();
                    }
                    Iterator<o7.q> it13 = list.iterator();
                    while (it13.hasNext()) {
                        it13.next().b(jOptLong, 0, null);
                    }
                    return;
                case "QUEUE_ITEM_IDS":
                    nVar.f29709t.b(jOptLong, 0, null);
                    nVar.h(jSONObject, "QUEUE_ITEM_IDS");
                    if (nVar.f29698h == null || (iArrM = o7.n.m(jSONObject.getJSONArray("itemIds"))) == null) {
                        return;
                    }
                    Iterator it14 = nVar.f29698h.f26350a.f26339h.iterator();
                    while (it14.hasNext()) {
                        ((a) it14.next()).e(iArrM);
                    }
                    return;
                default:
                    return;
            }
        } catch (JSONException e10) {
            Log.w(str2, bVar.d("Message is malformed (%s); ignoring: %s", e10.getMessage(), str));
        }
        Log.w(str2, bVar.d("Message is malformed (%s); ignoring: %s", e10.getMessage(), str));
    }

    public final void b(@RecentlyNonNull InterfaceC0260d interfaceC0260d, long j) {
        t7.g.b("Must be called from the main thread.");
        if (interfaceC0260d != null) {
            ConcurrentHashMap concurrentHashMap = this.f26340i;
            if (concurrentHashMap.containsKey(interfaceC0260d)) {
                return;
            }
            Long lValueOf = Long.valueOf(j);
            ConcurrentHashMap concurrentHashMap2 = this.j;
            h0 h0Var = (h0) concurrentHashMap2.get(lValueOf);
            if (h0Var == null) {
                h0Var = new h0(this, j);
                concurrentHashMap2.put(lValueOf, h0Var);
            }
            h0Var.f26353a.add(interfaceC0260d);
            concurrentHashMap.put(interfaceC0260d, h0Var);
            if (j()) {
                com.google.android.gms.internal.cast.i0 i0Var = h0Var.f26357e.f26333b;
                g0 g0Var = h0Var.f26355c;
                i0Var.removeCallbacks(g0Var);
                h0Var.f26356d = true;
                i0Var.postDelayed(g0Var, h0Var.f26354b);
            }
        }
    }

    public final long c() {
        long jE;
        MediaStatus mediaStatus;
        AdBreakStatus adBreakStatus;
        synchronized (this.f26332a) {
            t7.g.b("Must be called from the main thread.");
            o7.n nVar = this.f26334c;
            jE = 0;
            if (nVar.f29695e != 0 && (mediaStatus = nVar.f29696f) != null && (adBreakStatus = mediaStatus.f10480s) != null) {
                double d10 = mediaStatus.f10466d;
                double d11 = 0.0d;
                if (d10 == 0.0d) {
                    d10 = 1.0d;
                }
                if (mediaStatus.f10467e == 2) {
                    d11 = d10;
                }
                jE = nVar.e(d11, adBreakStatus.f10352b, 0L);
            }
        }
        return jE;
    }

    public final long d() {
        long jO;
        synchronized (this.f26332a) {
            t7.g.b("Must be called from the main thread.");
            jO = this.f26334c.o();
        }
        return jO;
    }

    @RecentlyNullable
    public final MediaQueueItem e() {
        t7.g.b("Must be called from the main thread.");
        MediaStatus mediaStatusG = g();
        if (mediaStatusG == null) {
            return null;
        }
        return mediaStatusG.g(mediaStatusG.f10473l);
    }

    @RecentlyNullable
    public final MediaInfo f() {
        MediaInfo mediaInfo;
        synchronized (this.f26332a) {
            t7.g.b("Must be called from the main thread.");
            MediaStatus mediaStatus = this.f26334c.f29696f;
            mediaInfo = mediaStatus == null ? null : mediaStatus.f10463a;
        }
        return mediaInfo;
    }

    @RecentlyNullable
    public final MediaStatus g() {
        MediaStatus mediaStatus;
        synchronized (this.f26332a) {
            t7.g.b("Must be called from the main thread.");
            mediaStatus = this.f26334c.f29696f;
        }
        return mediaStatus;
    }

    public final int h() {
        int i10;
        synchronized (this.f26332a) {
            try {
                t7.g.b("Must be called from the main thread.");
                MediaStatus mediaStatusG = g();
                i10 = mediaStatusG != null ? mediaStatusG.f10467e : 1;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return i10;
    }

    public final long i() {
        long j;
        synchronized (this.f26332a) {
            t7.g.b("Must be called from the main thread.");
            MediaStatus mediaStatus = this.f26334c.f29696f;
            MediaInfo mediaInfo = mediaStatus == null ? null : mediaStatus.f10463a;
            j = mediaInfo != null ? mediaInfo.f10401e : 0L;
        }
        return j;
    }

    public final boolean j() {
        t7.g.b("Must be called from the main thread.");
        return k() || x() || o() || n() || m();
    }

    public final boolean k() {
        t7.g.b("Must be called from the main thread.");
        MediaStatus mediaStatusG = g();
        return mediaStatusG != null && mediaStatusG.f10467e == 4;
    }

    public final boolean l() {
        t7.g.b("Must be called from the main thread.");
        MediaInfo mediaInfoF = f();
        return mediaInfoF != null && mediaInfoF.f10398b == 2;
    }

    public final boolean m() {
        t7.g.b("Must be called from the main thread.");
        MediaStatus mediaStatusG = g();
        return (mediaStatusG == null || mediaStatusG.f10473l == 0) ? false : true;
    }

    public final boolean n() {
        int i10;
        t7.g.b("Must be called from the main thread.");
        MediaStatus mediaStatusG = g();
        if (mediaStatusG == null) {
            return false;
        }
        if (mediaStatusG.f10467e == 3) {
            return true;
        }
        if (!l()) {
            return false;
        }
        synchronized (this.f26332a) {
            try {
                t7.g.b("Must be called from the main thread.");
                MediaStatus mediaStatusG2 = g();
                i10 = mediaStatusG2 != null ? mediaStatusG2.f10468f : 0;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return i10 == 2;
    }

    public final boolean o() {
        t7.g.b("Must be called from the main thread.");
        MediaStatus mediaStatusG = g();
        return mediaStatusG != null && mediaStatusG.f10467e == 2;
    }

    public final boolean p() {
        t7.g.b("Must be called from the main thread.");
        MediaStatus mediaStatusG = g();
        return mediaStatusG != null && mediaStatusG.f10479r;
    }

    public final void q(@RecentlyNonNull InterfaceC0260d interfaceC0260d) {
        t7.g.b("Must be called from the main thread.");
        h0 h0Var = (h0) this.f26340i.remove(interfaceC0260d);
        if (h0Var != null) {
            HashSet hashSet = h0Var.f26353a;
            hashSet.remove(interfaceC0260d);
            if (hashSet.isEmpty()) {
                this.j.remove(Long.valueOf(h0Var.f26354b));
                h0Var.f26357e.f26333b.removeCallbacks(h0Var.f26355c);
                h0Var.f26356d = false;
            }
        }
    }

    @RecentlyNonNull
    @Deprecated
    public final BasePendingResult r(long j) {
        return s(new i7.e(j, false));
    }

    @RecentlyNonNull
    public final BasePendingResult s(@RecentlyNonNull i7.e eVar) {
        t7.g.b("Must be called from the main thread.");
        if (!A()) {
            return u();
        }
        v vVar = new v(this, eVar);
        B(vVar);
        return vVar;
    }

    public final void t() {
        t7.g.b("Must be called from the main thread.");
        int iH = h();
        if (iH == 4 || iH == 2) {
            t7.g.b("Must be called from the main thread.");
            if (A()) {
                B(new r(this));
                return;
            } else {
                u();
                return;
            }
        }
        t7.g.b("Must be called from the main thread.");
        if (A()) {
            B(new u(this));
        } else {
            u();
        }
    }

    public final void v() {
        i7.x0 x0Var = this.f26337f;
        if (x0Var == null) {
            return;
        }
        t7.g.b("Must be called from the main thread.");
        String str = this.f26334c.f29724b;
        i7.c0 c0Var = (i7.c0) x0Var;
        o7.a.b(str);
        synchronized (c0Var.B) {
            c0Var.B.put(str, this);
        }
        com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
        aVarA.f10763a = new i7.r(c0Var, str, this);
        aVarA.f10766d = 8413;
        c0Var.c(1, aVarA.a());
        t7.g.b("Must be called from the main thread.");
        if (A()) {
            B(new i(this));
        } else {
            u();
        }
    }

    public final void w(i7.c0 c0Var) {
        final i7.a.d dVar;
        i7.x0 x0Var = this.f26337f;
        if (x0Var == c0Var) {
            return;
        }
        if (x0Var != null) {
            this.f26334c.n();
            this.f26336e.b();
            t7.g.b("Must be called from the main thread.");
            final String str = this.f26334c.f29724b;
            final i7.c0 c0Var2 = (i7.c0) x0Var;
            if (TextUtils.isEmpty(str)) {
                throw new IllegalArgumentException("Channel namespace cannot be null or empty");
            }
            synchronized (c0Var2.B) {
                dVar = (i7.a.d) c0Var2.B.remove(str);
            }
            com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
            aVarA.f10763a = new com.google.android.gms.common.api.internal.l() { // from class: i7.q
                @Override // com.google.android.gms.common.api.internal.l
                public final void accept(Object obj, Object obj2) throws RemoteException {
                    o7.h0 h0Var = (o7.h0) obj;
                    TaskCompletionSource taskCompletionSource = (TaskCompletionSource) obj2;
                    t7.g.h("Not active connection", c0Var2.E != 1);
                    if (dVar != null) {
                        o7.e eVar = (o7.e) h0Var.v();
                        Parcel parcelU0 = eVar.U0();
                        parcelU0.writeString(str);
                        eVar.u1(parcelU0, 12);
                    }
                    taskCompletionSource.setResult(null);
                }
            };
            aVarA.f10766d = 8414;
            c0Var2.c(1, aVarA.a());
            this.f26335d.f26408a = null;
            this.f26333b.removeCallbacksAndMessages(null);
        }
        this.f26337f = c0Var;
        if (c0Var != null) {
            this.f26335d.f26408a = c0Var;
        }
    }

    public final boolean x() {
        t7.g.b("Must be called from the main thread.");
        MediaStatus mediaStatusG = g();
        return mediaStatusG != null && mediaStatusG.f10467e == 5;
    }

    public final boolean y() {
        t7.g.b("Must be called from the main thread.");
        if (!l()) {
            return true;
        }
        MediaStatus mediaStatusG = g();
        return (mediaStatusG == null || !mediaStatusG.h(2L) || mediaStatusG.u == null) ? false : true;
    }

    public final void z(Set<InterfaceC0260d> set) {
        HashSet<InterfaceC0260d> hashSet = new HashSet(set);
        if (o() || n() || k() || x()) {
            for (InterfaceC0260d interfaceC0260d : hashSet) {
                long jD = d();
                i();
                interfaceC0260d.a(jD);
            }
            return;
        }
        if (!m()) {
            Iterator it = hashSet.iterator();
            while (it.hasNext()) {
                ((InterfaceC0260d) it.next()).a(0L);
            }
            return;
        }
        MediaQueueItem mediaQueueItemE = e();
        if (mediaQueueItemE == null || mediaQueueItemE.f10453a == null) {
            return;
        }
        Iterator it2 = hashSet.iterator();
        while (it2.hasNext()) {
            ((InterfaceC0260d) it2.next()).a(0L);
        }
    }
}
