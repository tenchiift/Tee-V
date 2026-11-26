package studio.scillarium.ottnavigator.search;

import ag.g0;
import ah.d1;
import ah.d5;
import ah.e2;
import ah.f0;
import ah.i0;
import ah.i4;
import ah.u3;
import android.app.Activity;
import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.UriMatcher;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import androidx.appcompat.widget.y;
import cc.n;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import dc.s;
import dc.u;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import jh.j;
import kg.g3;
import ng.b;
import ng.c;
import ng.e;
import ng.h;
import og.a0;
import og.m;
import pc.r;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class GlobalSearchProvider extends ContentProvider {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String[] f33624d = {com.huawei.openalliance.ad.ppskit.db.bean.a.ID, "suggest_text_1", "suggest_text_2", "suggest_result_card_image", "suggest_content_type", "suggest_video_width", "suggest_video_height", "suggest_production_year", "suggest_duration", "suggest_intent_action", "suggest_intent_data", "suggest_intent_data_id", "suggest_intent_extra_data"};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final n f33625a = new n(new i4(this, 1));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n f33626b = new n(new f0(this, 3));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f33627c = new a();

    public static final class a implements d1.a {
        public a() {
        }

        @Override // ah.d1.a
        public final void a() {
        }

        @Override // ah.d1.a
        public final void b(Activity activity) {
        }

        @Override // ah.d1.a
        public final void c() {
        }

        @Override // ah.d1.a
        public final void d() {
        }

        @Override // ah.d1.a
        public final void e() {
            GlobalSearchProvider.a(GlobalSearchProvider.this);
        }

        @Override // ah.d1.a
        public final void f() {
            GlobalSearchProvider.a(GlobalSearchProvider.this);
        }

        @Override // ah.d1.a
        public final void g() {
        }

        @Override // ah.d1.a
        public final void h() {
            GlobalSearchProvider.a(GlobalSearchProvider.this);
        }

        @Override // ah.d1.a
        public final void i() {
        }

        @Override // ah.d1.a
        public final void j() {
            GlobalSearchProvider.a(GlobalSearchProvider.this);
        }

        @Override // ah.d1.a
        public final void k(h hVar) {
        }

        @Override // ah.d1.a
        public final void l(String str, String str2) {
        }

        @Override // ah.d1.a
        public final void m() {
        }

        @Override // ah.d1.a
        public final void n(BaseTopLevelActivity baseTopLevelActivity) {
        }

        @Override // ah.d1.a
        public final void o() {
        }

        @Override // ah.d1.a
        public final void p() {
        }
    }

    public static final void a(GlobalSearchProvider globalSearchProvider) {
        n nVar = g0.f588c;
        Integer num = 100;
        g0.c(num.longValue(), new u3(globalSearchProvider, 2));
    }

    public static Object[] b(int i10, e eVar) {
        String str;
        Integer numValueOf = Integer.valueOf(i10);
        String strDisplayName = eVar.displayName();
        c cVar = eVar.f29048f;
        if (cVar == null || (str = cVar.f29018b) == null) {
            str = "Live TV";
        }
        return new Object[]{numValueOf, strDisplayName, str, eVar.f29047e, "video/broadcast", 1920, 1080, null, null, "android.intent.action.VIEW", y.e("ottnav://channel/", eVar.f29043a), eVar.f29043a, LocalChannelInfo.KEY_CHANNEL};
    }

    public static Object[] c(String str) {
        return new Object[]{-1, a0.a.b("Loading ", str, " content..."), a0.a.b("Please wait while OTT loads ", str, " data"), null, com.huawei.openalliance.ad.ppskit.net.http.c.f17101l, 0, 0, null, null, null, null, null, "loading"};
    }

    public static Object[] d(int i10, j jVar) {
        String strE = jVar.f25967c.e();
        return new Object[]{Integer.valueOf(i10), jVar.f25967c.f22868a, "VOD Content", jVar.f25973i, "video/*", 1920, 1080, null, null, "android.intent.action.VIEW", y.e("ottnav://vod/", strE), strE, "vod"};
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        if (((UriMatcher) this.f33626b.getValue()).match(uri) == 1) {
            return "vnd.android.cursor.dir/vnd.android.search.suggest";
        }
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.a(this.f33627c);
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        String lastPathSegment;
        List list;
        if (((UriMatcher) this.f33626b.getValue()).match(uri) != 1 || (lastPathSegment = uri.getLastPathSegment()) == null) {
            return null;
        }
        String lowerCase = lastPathSegment.toLowerCase(Locale.ROOT);
        MatrixCursor matrixCursor = new MatrixCursor(f33624d);
        int i10 = 0;
        int i11 = 50;
        if ((jg.a.f25653b & 2) == 2) {
            try {
                e2.f761a.getClass();
                int i12 = 0;
                for (e eVar : i0.l(e2.f765e, (c) b.f29013b.getValue(), false, 62)) {
                    Locale locale = Locale.ROOT;
                    if (xc.n.y(eVar.displayName().toLowerCase(locale), lowerCase.toLowerCase(locale), false)) {
                        int i13 = i12 + 1;
                        matrixCursor.addRow(b(i12, eVar));
                        if (i13 >= 50) {
                            break;
                        }
                        i12 = i13;
                    }
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        } else {
            matrixCursor.addRow(c("live"));
        }
        if ((jg.a.f25653b & 128) == 128) {
            try {
                int iT = (int) g3.f26713m3.t(true);
                if (iT <= 50) {
                    i11 = iT;
                }
                AtomicInteger atomicInteger = new AtomicInteger(1);
                List<a0.a> list2 = a0.f29884c;
                int i14 = 1000;
                if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                    Iterator<T> it = list2.iterator();
                    while (it.hasNext()) {
                        m mVar = ((a0.a) it.next()).j;
                        if (mVar == null) {
                            mVar = null;
                        }
                        if (mVar.k() != null) {
                            if (lowerCase.length() >= 3) {
                                List<a0.a> list3 = a0.f29884c;
                                ArrayList arrayList = new ArrayList();
                                for (Object obj : list3) {
                                    m mVar2 = ((a0.a) obj).j;
                                    if (mVar2 == null) {
                                        mVar2 = null;
                                    }
                                    if (mVar2.k() != null) {
                                        arrayList.add(obj);
                                    }
                                }
                                int size = arrayList.size();
                                loop3: while (i10 < size) {
                                    Object obj2 = arrayList.get(i10);
                                    i10++;
                                    try {
                                        m mVar3 = ((a0.a) obj2).j;
                                        if (mVar3 == null) {
                                            mVar3 = null;
                                        }
                                        r<Integer, AtomicInteger, String, Integer, List<j>> rVarK = mVar3.k();
                                        Iterator it2 = ((rVarK == null || (list = (List) rVarK.a(Integer.valueOf(atomicInteger.get()), atomicInteger, lowerCase, Integer.valueOf(i11))) == null) ? u.f21755a : s.s0(list, i11)).iterator();
                                        while (it2.hasNext()) {
                                            int i15 = i14 + 1;
                                            try {
                                                matrixCursor.addRow(d(i14, (j) it2.next()));
                                                if (i15 >= i11 + 1000) {
                                                    break loop3;
                                                }
                                                i14 = i15;
                                            } catch (Exception e11) {
                                                e = e11;
                                                i14 = i15;
                                                g0.b(e, null);
                                            }
                                        }
                                    } catch (Exception e12) {
                                        e = e12;
                                    }
                                }
                            }
                        }
                    }
                }
                e2.f761a.getClass();
                int i16 = 1000;
                for (j jVar : d5.r(e2.f768h, null, 3)) {
                    Locale locale2 = Locale.ROOT;
                    if (xc.n.y(jVar.f25967c.f22868a.toLowerCase(locale2), lowerCase.toLowerCase(locale2), false)) {
                        int i17 = i16 + 1;
                        matrixCursor.addRow(d(i16, jVar));
                        if (i17 >= i11 + 1000) {
                            break;
                        }
                        i16 = i17;
                    }
                }
            } catch (Exception e13) {
                g0.b(e13, null);
            }
        } else {
            matrixCursor.addRow(c("vod"));
        }
        return matrixCursor;
    }

    @Override // android.content.ContentProvider
    public final void shutdown() {
        CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
        d1.f732a.remove(this.f33627c);
        super.shutdown();
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
