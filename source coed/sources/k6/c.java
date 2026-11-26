package k6;

import android.net.Uri;
import com.google.android.exoplayer2.offline.StreamKey;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c implements e6.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f26245a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f26246b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f26247c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f26248d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f26249e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f26250f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f26251g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f26252h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final g4.k f26253i;
    public final l j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Uri f26254k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final h f26255l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final List<g> f26256m;

    public c(long j, long j10, long j11, boolean z10, long j12, long j13, long j14, long j15, h hVar, g4.k kVar, l lVar, Uri uri, ArrayList arrayList) {
        this.f26245a = j;
        this.f26246b = j10;
        this.f26247c = j11;
        this.f26248d = z10;
        this.f26249e = j12;
        this.f26250f = j13;
        this.f26251g = j14;
        this.f26252h = j15;
        this.f26255l = hVar;
        this.f26253i = kVar;
        this.f26254k = uri;
        this.j = lVar;
        this.f26256m = arrayList;
    }

    @Override // e6.b
    public final Object a(List list) {
        long j;
        LinkedList linkedList = new LinkedList(list);
        Collections.sort(linkedList);
        linkedList.add(new StreamKey());
        ArrayList arrayList = new ArrayList();
        long j10 = 0;
        int i10 = 0;
        while (true) {
            if (i10 >= this.f26256m.size()) {
                break;
            }
            if (((StreamKey) linkedList.peek()).f9684a != i10) {
                long jC = c(i10);
                if (jC != -9223372036854775807L) {
                    j10 += jC;
                }
            } else {
                g gVarB = b(i10);
                List<a> list2 = gVarB.f26277c;
                StreamKey streamKey = (StreamKey) linkedList.poll();
                int i11 = streamKey.f9684a;
                ArrayList arrayList2 = new ArrayList();
                while (true) {
                    int i12 = streamKey.f9685b;
                    a aVar = list2.get(i12);
                    List<j> list3 = aVar.f26237c;
                    ArrayList arrayList3 = new ArrayList();
                    do {
                        arrayList3.add(list3.get(streamKey.f9686c));
                        streamKey = (StreamKey) linkedList.poll();
                        if (streamKey.f9684a != i11) {
                            break;
                        }
                    } while (streamKey.f9685b == i12);
                    j = j10;
                    arrayList2.add(new a(aVar.f26235a, aVar.f26236b, arrayList3, aVar.f26238d, aVar.f26239e, aVar.f26240f));
                    if (streamKey.f9684a != i11) {
                        break;
                    }
                    j10 = j;
                }
                linkedList.addFirst(streamKey);
                arrayList.add(new g(gVarB.f26275a, gVarB.f26276b - j, arrayList2, gVarB.f26278d));
                j10 = j;
            }
            i10++;
        }
        long j11 = j10;
        long j12 = this.f26246b;
        return new c(this.f26245a, j12 != -9223372036854775807L ? j12 - j11 : -9223372036854775807L, this.f26247c, this.f26248d, this.f26249e, this.f26250f, this.f26251g, this.f26252h, this.f26255l, this.f26253i, this.j, this.f26254k, arrayList);
    }

    public final g b(int i10) {
        return this.f26256m.get(i10);
    }

    public final long c(int i10) {
        List<g> list = this.f26256m;
        if (i10 != list.size() - 1) {
            return list.get(i10 + 1).f26276b - list.get(i10).f26276b;
        }
        long j = this.f26246b;
        if (j == -9223372036854775807L) {
            return -9223372036854775807L;
        }
        return j - list.get(i10).f26276b;
    }

    public final long d(int i10) {
        return c5.f.b(c(i10));
    }
}
