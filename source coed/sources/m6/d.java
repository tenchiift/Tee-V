package m6;

import android.net.Uri;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.offline.StreamKey;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class d extends f {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final d f28160n;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<Uri> f28161d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List<b> f28162e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final List<a> f28163f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final List<a> f28164g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List<a> f28165h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final List<a> f28166i;
    public final Format j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final List<Format> f28167k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Map<String, String> f28168l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final List<DrmInitData> f28169m;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f28170a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Format f28171b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f28172c;

        public a(Uri uri, Format format, String str) {
            this.f28170a = uri;
            this.f28171b = format;
            this.f28172c = str;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f28173a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Format f28174b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f28175c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f28176d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f28177e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f28178f;

        public b(Uri uri, Format format, String str, String str2, String str3, String str4) {
            this.f28173a = uri;
            this.f28174b = format;
            this.f28175c = str;
            this.f28176d = str2;
            this.f28177e = str3;
            this.f28178f = str4;
        }
    }

    static {
        List list = Collections.EMPTY_LIST;
        f28160n = new d("", list, list, list, list, list, list, null, list, false, Collections.EMPTY_MAP, list);
    }

    public d(String str, List<String> list, List<b> list2, List<a> list3, List<a> list4, List<a> list5, List<a> list6, Format format, List<Format> list7, boolean z10, Map<String, String> map, List<DrmInitData> list8) {
        super(str, list, z10);
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < list2.size(); i10++) {
            Uri uri = list2.get(i10).f28173a;
            if (!arrayList.contains(uri)) {
                arrayList.add(uri);
            }
        }
        b(arrayList, list3);
        b(arrayList, list4);
        b(arrayList, list5);
        b(arrayList, list6);
        this.f28161d = DesugarCollections.unmodifiableList(arrayList);
        this.f28162e = DesugarCollections.unmodifiableList(list2);
        this.f28163f = DesugarCollections.unmodifiableList(list3);
        this.f28164g = DesugarCollections.unmodifiableList(list4);
        this.f28165h = DesugarCollections.unmodifiableList(list5);
        this.f28166i = DesugarCollections.unmodifiableList(list6);
        this.j = format;
        this.f28167k = list7 != null ? DesugarCollections.unmodifiableList(list7) : null;
        this.f28168l = DesugarCollections.unmodifiableMap(map);
        this.f28169m = DesugarCollections.unmodifiableList(list8);
    }

    public static void b(ArrayList arrayList, List list) {
        for (int i10 = 0; i10 < list.size(); i10++) {
            Uri uri = ((a) list.get(i10)).f28170a;
            if (!arrayList.contains(uri)) {
                arrayList.add(uri);
            }
        }
    }

    public static ArrayList c(List list, int i10, List list2) {
        ArrayList arrayList = new ArrayList(list2.size());
        for (int i11 = 0; i11 < list.size(); i11++) {
            Object obj = list.get(i11);
            for (int i12 = 0; i12 < list2.size(); i12++) {
                StreamKey streamKey = (StreamKey) list2.get(i12);
                if (streamKey.f9685b == i10 && streamKey.f9686c == i11) {
                    arrayList.add(obj);
                    break;
                }
            }
        }
        return arrayList;
    }

    @Override // e6.b
    public final Object a(List list) {
        ArrayList arrayListC = c(this.f28162e, 0, list);
        List list2 = Collections.EMPTY_LIST;
        return new d(this.f28217a, this.f28218b, arrayListC, list2, c(this.f28164g, 1, list), c(this.f28165h, 2, list), list2, this.j, this.f28167k, this.f28219c, this.f28168l, this.f28169m);
    }
}
