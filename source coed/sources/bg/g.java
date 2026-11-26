package bg;

import ag.g0;
import android.database.Cursor;
import android.os.Bundle;
import android.text.format.DateUtils;
import cd.j0;
import cd.k0;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaLiveSeekableRange;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.cast.MediaQueueItem;
import com.google.android.gms.cast.MediaStatus;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.IOException;
import java.text.DateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Set;
import java.util.regex.Pattern;
import o7.n;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.Response;
import pc.l;
import zc.z1;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Callback, j0, cd.d, y3.g.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f4694a;

    public g(k0 k0Var, z1 z1Var) {
        this.f4694a = k0Var;
    }

    public /* synthetic */ g(Object obj) {
        this.f4694a = obj;
    }

    public static final String o(long j) {
        if (j >= 0) {
            return DateUtils.formatElapsedTime(j / 1000);
        }
        String strValueOf = String.valueOf(DateUtils.formatElapsedTime((-j) / 1000));
        return strValueOf.length() != 0 ? aw.ky.concat(strValueOf) : new String(aw.ky);
    }

    public int a() {
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar != null && dVar.j()) {
            k7.d dVar2 = (k7.d) this.f4694a;
            if (dVar2.l() || !dVar2.m()) {
                int iD = (int) (dVar2.d() - g());
                if (dVar2.y()) {
                    int iE = e();
                    int iD2 = d();
                    Pattern pattern = o7.a.f29669a;
                    iD = Math.min(Math.max(iD, iE), iD2);
                }
                int iB = b();
                Pattern pattern2 = o7.a.f29669a;
                return Math.min(Math.max(iD, 0), iB);
            }
        }
        return 0;
    }

    @Override // y3.g.a
    public Object apply(Object obj) {
        HashMap map = (HashMap) this.f4694a;
        Cursor cursor = (Cursor) obj;
        p3.b bVar = y3.g.f37062e;
        while (cursor.moveToNext()) {
            long j = cursor.getLong(0);
            Set hashSet = (Set) map.get(Long.valueOf(j));
            if (hashSet == null) {
                hashSet = new HashSet();
                map.put(Long.valueOf(j), hashSet);
            }
            hashSet.add(new y3.g.b(cursor.getString(1), cursor.getString(2)));
        }
        return null;
    }

    public int b() {
        MediaInfo mediaInfo;
        k7.d dVar = (k7.d) this.f4694a;
        long jLongValue = 1;
        if (dVar != null && dVar.j()) {
            k7.d dVar2 = (k7.d) this.f4694a;
            if (dVar2.l()) {
                Long lJ = j();
                if (lJ != null) {
                    jLongValue = lJ.longValue();
                } else {
                    Long lH = h();
                    jLongValue = lH != null ? lH.longValue() : Math.max(dVar2.d(), 1L);
                }
            } else if (dVar2.m()) {
                MediaQueueItem mediaQueueItemE = dVar2.e();
                if (mediaQueueItemE != null && (mediaInfo = mediaQueueItemE.f10453a) != null) {
                    jLongValue = Math.max(mediaInfo.f10401e, 1L);
                }
            } else {
                jLongValue = Math.max(dVar2.i(), 1L);
            }
        }
        return Math.max((int) (jLongValue - g()), 1);
    }

    @Override // cd.d
    public Object collect(cd.e eVar, gc.d dVar) {
        ((k0) this.f4694a).collect(eVar, dVar);
        return hc.a.f23978a;
    }

    public int d() {
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar == null || !dVar.j() || !((k7.d) this.f4694a).l()) {
            return b();
        }
        if (!((k7.d) this.f4694a).y()) {
            return 0;
        }
        Long lH = h();
        t7.g.f(lH);
        int iLongValue = (int) (lH.longValue() - g());
        int iB = b();
        Pattern pattern = o7.a.f29669a;
        return Math.min(Math.max(iLongValue, 0), iB);
    }

    public int e() {
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar == null || !dVar.j() || !((k7.d) this.f4694a).l() || !((k7.d) this.f4694a).y()) {
            return 0;
        }
        Long lI = i();
        t7.g.f(lI);
        int iLongValue = (int) (lI.longValue() - g());
        int iB = b();
        Pattern pattern = o7.a.f29669a;
        return Math.min(Math.max(iLongValue, 0), iB);
    }

    public long g() {
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar == null || !dVar.j() || !((k7.d) this.f4694a).l()) {
            return 0L;
        }
        k7.d dVar2 = (k7.d) this.f4694a;
        Long lK = k();
        if (lK != null) {
            return lK.longValue();
        }
        Long lI = i();
        return lI != null ? lI.longValue() : dVar2.d();
    }

    public Long h() {
        k7.d dVar;
        MediaStatus mediaStatusG;
        long jE;
        MediaLiveSeekableRange mediaLiveSeekableRange;
        k7.d dVar2 = (k7.d) this.f4694a;
        if (dVar2 == null || !dVar2.j() || !((k7.d) this.f4694a).l() || !((k7.d) this.f4694a).y() || (mediaStatusG = (dVar = (k7.d) this.f4694a).g()) == null || mediaStatusG.u == null) {
            return null;
        }
        synchronized (dVar.f26332a) {
            t7.g.b("Must be called from the main thread.");
            n nVar = dVar.f26334c;
            MediaStatus mediaStatus = nVar.f29696f;
            jE = 0;
            if (mediaStatus != null && (mediaLiveSeekableRange = mediaStatus.u) != null) {
                long j = mediaLiveSeekableRange.f10418b;
                jE = !mediaLiveSeekableRange.f10420d ? nVar.e(1.0d, j, -1L) : j;
            }
        }
        return Long.valueOf(jE);
    }

    public Long i() {
        k7.d dVar;
        MediaStatus mediaStatusG;
        long jE;
        MediaLiveSeekableRange mediaLiveSeekableRange;
        k7.d dVar2 = (k7.d) this.f4694a;
        if (dVar2 == null || !dVar2.j() || !((k7.d) this.f4694a).l() || !((k7.d) this.f4694a).y() || (mediaStatusG = (dVar = (k7.d) this.f4694a).g()) == null || mediaStatusG.u == null) {
            return null;
        }
        synchronized (dVar.f26332a) {
            t7.g.b("Must be called from the main thread.");
            n nVar = dVar.f26334c;
            MediaStatus mediaStatus = nVar.f29696f;
            jE = 0;
            if (mediaStatus != null && (mediaLiveSeekableRange = mediaStatus.u) != null) {
                long j = mediaLiveSeekableRange.f10417a;
                jE = mediaLiveSeekableRange.f10419c ? nVar.e(1.0d, j, -1L) : j;
                if (mediaLiveSeekableRange.f10420d) {
                    jE = Math.min(jE, mediaLiveSeekableRange.f10418b);
                }
            }
        }
        return Long.valueOf(jE);
    }

    public Long j() {
        Long lK;
        MediaInfo mediaInfoF;
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar != null && dVar.j() && ((k7.d) this.f4694a).l()) {
            k7.d dVar2 = (k7.d) this.f4694a;
            MediaMetadata mediaMetadata = (dVar2 == null || !dVar2.j() || (mediaInfoF = ((k7.d) this.f4694a).f()) == null) ? null : mediaInfoF.f10400d;
            if (mediaMetadata != null) {
                Bundle bundle = mediaMetadata.f10436b;
                if (bundle.containsKey("com.google.android.gms.cast.metadata.SECTION_DURATION") && (lK = k()) != null) {
                    long jLongValue = lK.longValue();
                    MediaMetadata.g(5, "com.google.android.gms.cast.metadata.SECTION_DURATION");
                    return Long.valueOf(bundle.getLong("com.google.android.gms.cast.metadata.SECTION_DURATION") + jLongValue);
                }
            }
        }
        return null;
    }

    public Long k() {
        MediaInfo mediaInfoF;
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar != null && dVar.j() && ((k7.d) this.f4694a).l()) {
            k7.d dVar2 = (k7.d) this.f4694a;
            MediaInfo mediaInfoF2 = dVar2.f();
            k7.d dVar3 = (k7.d) this.f4694a;
            MediaMetadata mediaMetadata = (dVar3 == null || !dVar3.j() || (mediaInfoF = ((k7.d) this.f4694a).f()) == null) ? null : mediaInfoF.f10400d;
            if (mediaInfoF2 != null && mediaMetadata != null) {
                Bundle bundle = mediaMetadata.f10436b;
                if (bundle.containsKey("com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA") && (bundle.containsKey("com.google.android.gms.cast.metadata.SECTION_DURATION") || dVar2.y())) {
                    MediaMetadata.g(5, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA");
                    return Long.valueOf(bundle.getLong("com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA"));
                }
            }
        }
        return null;
    }

    public Long l() {
        MediaInfo mediaInfoF;
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar != null && dVar.j() && ((k7.d) this.f4694a).l() && (mediaInfoF = ((k7.d) this.f4694a).f()) != null) {
            long j = mediaInfoF.f10408m;
            if (j != -1) {
                return Long.valueOf(j);
            }
        }
        return null;
    }

    public String m(long j) {
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar == null || !dVar.j()) {
            return null;
        }
        k7.d dVar2 = (k7.d) this.f4694a;
        if (((dVar2 == null || !dVar2.j() || !((k7.d) this.f4694a).l() || l() == null) ? 1 : 2) - 1 != 1) {
            return (dVar2.l() && k() == null) ? o(j) : o(j - g());
        }
        Long l10 = l();
        t7.g.f(l10);
        return DateFormat.getTimeInstance().format(new Date(l10.longValue() + j));
    }

    public boolean n(long j) {
        k7.d dVar = (k7.d) this.f4694a;
        if (dVar != null && dVar.j() && ((k7.d) this.f4694a).y()) {
            return (g() + ((long) d())) - j < 10000;
        }
        return false;
    }

    @Override // okhttp3.Callback
    public void onFailure(Call call, IOException iOException) {
    }

    @Override // okhttp3.Callback
    public void onResponse(Call call, Response response) {
        try {
            ((l) this.f4694a).invoke(response);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
