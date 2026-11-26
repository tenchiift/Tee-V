package o7;

import android.os.SystemClock;
import android.util.Log;
import com.google.android.gms.cast.MediaError;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaLiveSeekableRange;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.cast.SessionState;
import com.google.android.gms.tasks.TaskCompletionSource;
import com.huawei.openalliance.ad.constant.av;
import java.util.Iterator;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class n extends s {
    public static final String A;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f29695e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public MediaStatus f29696f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Long f29697g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public k7.f0 f29698h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f29699i;
    public final q j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final q f29700k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final q f29701l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final q f29702m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final q f29703n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final q f29704o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final q f29705p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final q f29706q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final q f29707r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f29708s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final q f29709t;
    public final q u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final q f29710v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final q f29711w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final q f29712x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final q f29713y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public TaskCompletionSource<SessionState> f29714z;

    static {
        Pattern pattern = a.f29669a;
        A = "urn:x-cast:".concat("com.google.cast.media");
    }

    public n() {
        super(A);
        this.f29699i = -1;
        q qVar = new q(86400000L);
        this.j = qVar;
        q qVar2 = new q(86400000L);
        this.f29700k = qVar2;
        q qVar3 = new q(86400000L);
        this.f29701l = qVar3;
        q qVar4 = new q(86400000L);
        this.f29702m = qVar4;
        q qVar5 = new q(10000L);
        this.f29703n = qVar5;
        q qVar6 = new q(86400000L);
        this.f29704o = qVar6;
        q qVar7 = new q(86400000L);
        this.f29705p = qVar7;
        q qVar8 = new q(86400000L);
        this.f29706q = qVar8;
        q qVar9 = new q(86400000L);
        this.f29707r = qVar9;
        q qVar10 = new q(86400000L);
        q qVar11 = new q(86400000L);
        q qVar12 = new q(86400000L);
        this.f29708s = qVar12;
        q qVar13 = new q(86400000L);
        q qVar14 = new q(86400000L);
        q qVar15 = new q(86400000L);
        this.f29709t = qVar15;
        q qVar16 = new q(86400000L);
        this.f29710v = qVar16;
        this.u = new q(86400000L);
        q qVar17 = new q(86400000L);
        this.f29711w = qVar17;
        q qVar18 = new q(86400000L);
        this.f29712x = qVar18;
        q qVar19 = new q(86400000L);
        this.f29713y = qVar19;
        a(qVar);
        a(qVar2);
        a(qVar3);
        a(qVar4);
        a(qVar5);
        a(qVar6);
        a(qVar7);
        a(qVar8);
        a(qVar9);
        a(qVar10);
        a(qVar11);
        a(qVar12);
        a(qVar13);
        a(qVar14);
        a(qVar15);
        a(qVar16);
        a(qVar16);
        a(qVar17);
        a(qVar18);
        a(qVar19);
        g();
    }

    public static m f(JSONObject jSONObject) {
        MediaError.f(jSONObject);
        m mVar = new m();
        if (jSONObject.has(av.f13216t)) {
            jSONObject.optJSONObject(av.f13216t);
        }
        return mVar;
    }

    public static int[] m(JSONArray jSONArray) throws JSONException {
        if (jSONArray == null) {
            return null;
        }
        int[] iArr = new int[jSONArray.length()];
        for (int i10 = 0; i10 < jSONArray.length(); i10++) {
            iArr[i10] = jSONArray.getInt(i10);
        }
        return iArr;
    }

    public final void d(o oVar, int i10, long j, int i11, Integer num) throws IllegalStateException, l, IllegalArgumentException {
        if (j != -1 && j < 0) {
            StringBuilder sb2 = new StringBuilder(53);
            sb2.append("playPosition cannot be negative: ");
            sb2.append(j);
            throw new IllegalArgumentException(sb2.toString());
        }
        JSONObject jSONObject = new JSONObject();
        long jB = b();
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "QUEUE_UPDATE");
            jSONObject.put("mediaSessionId", p());
            if (i10 != 0) {
                jSONObject.put("currentItemId", i10);
            }
            if (i11 != 0) {
                jSONObject.put("jump", i11);
            }
            String strB = p7.a.b(num);
            if (strB != null) {
                jSONObject.put("repeatMode", strB);
            }
            if (j != -1) {
                jSONObject.put("currentTime", j / 1000.0d);
            }
            int i12 = this.f29699i;
            if (i12 != -1) {
                jSONObject.put("sequenceNumber", i12);
            }
        } catch (JSONException unused) {
        }
        c(jB, jSONObject.toString());
        this.f29708s.a(jB, new k(this, oVar));
    }

    public final long e(double d10, long j, long j10) {
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f29695e;
        if (jElapsedRealtime < 0) {
            jElapsedRealtime = 0;
        }
        if (jElapsedRealtime == 0) {
            return j;
        }
        long j11 = j + ((long) (jElapsedRealtime * d10));
        if (j10 > 0 && j11 > j10) {
            return j10;
        }
        if (j11 >= 0) {
            return j11;
        }
        return 0L;
    }

    public final void g() {
        this.f29695e = 0L;
        this.f29696f = null;
        Iterator<q> it = this.f29726d.iterator();
        while (it.hasNext()) {
            it.next().f(2002);
        }
    }

    public final void h(JSONObject jSONObject, String str) {
        if (jSONObject.has("sequenceNumber")) {
            this.f29699i = jSONObject.optInt("sequenceNumber", -1);
        } else {
            b bVar = this.f29723a;
            Log.w(bVar.f29671a, bVar.d(str.concat(" message is missing a sequence number."), new Object[0]));
        }
    }

    public final void i() {
        k7.f0 f0Var = this.f29698h;
        if (f0Var != null) {
            k7.d dVar = f0Var.f26350a;
            Iterator it = dVar.f26338g.iterator();
            while (it.hasNext()) {
                ((k7.d.b) it.next()).b();
            }
            Iterator it2 = dVar.f26339h.iterator();
            while (it2.hasNext()) {
                ((k7.d.a) it2.next()).getClass();
            }
        }
    }

    public final void j() {
        k7.f0 f0Var = this.f29698h;
        if (f0Var != null) {
            k7.d dVar = f0Var.f26350a;
            Iterator it = dVar.f26338g.iterator();
            while (it.hasNext()) {
                ((k7.d.b) it.next()).l();
            }
            Iterator it2 = dVar.f26339h.iterator();
            while (it2.hasNext()) {
                ((k7.d.a) it2.next()).getClass();
            }
        }
    }

    public final void k() {
        k7.f0 f0Var = this.f29698h;
        if (f0Var != null) {
            k7.d dVar = f0Var.f26350a;
            Iterator it = dVar.f26338g.iterator();
            while (it.hasNext()) {
                ((k7.d.b) it.next()).d();
            }
            Iterator it2 = dVar.f26339h.iterator();
            while (it2.hasNext()) {
                ((k7.d.a) it2.next()).b();
            }
        }
    }

    public final void l() {
        k7.f0 f0Var = this.f29698h;
        if (f0Var != null) {
            k7.d dVar = f0Var.f26350a;
            for (k7.h0 h0Var : dVar.j.values()) {
                if (dVar.j() && !h0Var.f26356d) {
                    com.google.android.gms.internal.cast.i0 i0Var = h0Var.f26357e.f26333b;
                    k7.g0 g0Var = h0Var.f26355c;
                    i0Var.removeCallbacks(g0Var);
                    h0Var.f26356d = true;
                    i0Var.postDelayed(g0Var, h0Var.f26354b);
                } else if (!dVar.j() && h0Var.f26356d) {
                    h0Var.f26357e.f26333b.removeCallbacks(h0Var.f26355c);
                    h0Var.f26356d = false;
                }
                if (h0Var.f26356d && (dVar.k() || dVar.x() || dVar.n() || dVar.m())) {
                    dVar.z(h0Var.f26353a);
                }
            }
            Iterator it = dVar.f26338g.iterator();
            while (it.hasNext()) {
                ((k7.d.b) it.next()).n();
            }
            Iterator it2 = dVar.f26339h.iterator();
            while (it2.hasNext()) {
                ((k7.d.a) it2.next()).d();
            }
        }
    }

    public final void n() {
        synchronized (this.f29726d) {
            try {
                Iterator<q> it = this.f29726d.iterator();
                while (it.hasNext()) {
                    it.next().f(2002);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        g();
    }

    public final long o() {
        MediaLiveSeekableRange mediaLiveSeekableRange;
        MediaStatus mediaStatus = this.f29696f;
        MediaInfo mediaInfo = mediaStatus == null ? null : mediaStatus.f10463a;
        long jE = 0;
        if (mediaInfo != null && mediaStatus != null) {
            Long l10 = this.f29697g;
            if (l10 != null) {
                if (l10.equals(4294967296000L)) {
                    MediaStatus mediaStatus2 = this.f29696f;
                    if (mediaStatus2.u != null) {
                        long jLongValue = l10.longValue();
                        MediaStatus mediaStatus3 = this.f29696f;
                        if (mediaStatus3 != null && (mediaLiveSeekableRange = mediaStatus3.u) != null) {
                            long j = mediaLiveSeekableRange.f10418b;
                            jE = !mediaLiveSeekableRange.f10420d ? e(1.0d, j, -1L) : j;
                        }
                        return Math.min(jLongValue, jE);
                    }
                    MediaInfo mediaInfo2 = mediaStatus2 == null ? null : mediaStatus2.f10463a;
                    if ((mediaInfo2 != null ? mediaInfo2.f10401e : 0L) >= 0) {
                        long jLongValue2 = l10.longValue();
                        MediaStatus mediaStatus4 = this.f29696f;
                        MediaInfo mediaInfo3 = mediaStatus4 != null ? mediaStatus4.f10463a : null;
                        return Math.min(jLongValue2, mediaInfo3 != null ? mediaInfo3.f10401e : 0L);
                    }
                }
                return l10.longValue();
            }
            if (this.f29695e != 0) {
                double d10 = mediaStatus.f10466d;
                long j10 = mediaStatus.f10469g;
                return (d10 == 0.0d || mediaStatus.f10467e != 2) ? j10 : e(d10, j10, mediaInfo.f10401e);
            }
        }
        return 0L;
    }

    public final long p() throws l {
        MediaStatus mediaStatus = this.f29696f;
        if (mediaStatus != null) {
            return mediaStatus.f10464b;
        }
        throw new l();
    }
}
