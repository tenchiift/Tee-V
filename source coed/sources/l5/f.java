package l5;

import android.net.Uri;
import d7.g0;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import v5.c0;

/* JADX INFO: loaded from: classes.dex */
public final class f implements l {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f27334c = {5, 4, 12, 8, 3, 10, 9, 11, 6, 2, 0, 1, 7, 14};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Constructor<? extends h> f27335d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f27336a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f27337b;

    static {
        Constructor<? extends h> constructor = null;
        try {
            if (Boolean.TRUE.equals(Class.forName("com.google.android.exoplayer2.ext.flac.FlacLibrary").getMethod("isAvailable", null).invoke(null, null))) {
                constructor = Class.forName("com.google.android.exoplayer2.ext.flac.FlacExtractor").asSubclass(h.class).getConstructor(Integer.TYPE);
            }
        } catch (ClassNotFoundException unused) {
        } catch (Exception e10) {
            throw new RuntimeException("Error instantiating FLAC extension", e10);
        }
        f27335d = constructor;
    }

    public final void a(int i10, ArrayList arrayList) {
        switch (i10) {
            case 0:
                arrayList.add(new v5.a());
                return;
            case 1:
                arrayList.add(new v5.c());
                return;
            case 2:
                arrayList.add(new v5.e(this.f27336a ? 1 : 0));
                return;
            case 3:
                arrayList.add(new m5.a(this.f27336a ? 1 : 0));
                return;
            case 4:
                Constructor<? extends h> constructor = f27335d;
                if (constructor == null) {
                    arrayList.add(new n5.b());
                    return;
                }
                try {
                    arrayList.add(constructor.newInstance(0));
                    return;
                } catch (Exception e10) {
                    throw new IllegalStateException("Unexpected error creating FLAC extractor", e10);
                }
            case 5:
                arrayList.add(new o5.b());
                return;
            case 6:
                arrayList.add(new q5.b(0));
                return;
            case 7:
                arrayList.add(new r5.d(this.f27336a ? 1 : 0));
                return;
            case 8:
                arrayList.add(new s5.d(0, null, null, Collections.EMPTY_LIST, null));
                arrayList.add(new s5.f(0));
                return;
            case 9:
                arrayList.add(new t5.c());
                return;
            case 10:
                arrayList.add(new v5.w());
                return;
            case 11:
                arrayList.add(new c0(1, new g0(0L), new v5.g(this.f27337b)));
                return;
            case 12:
                w5.a aVar = new w5.a();
                aVar.f36105d = -1;
                aVar.f36106e = -1L;
                arrayList.add(aVar);
                return;
            case 13:
            default:
                return;
            case 14:
                arrayList.add(new p5.a());
                return;
        }
    }

    @Override // l5.l
    public final synchronized h[] b(Uri uri, Map<String, List<String>> map) {
        ArrayList arrayList;
        try {
            arrayList = new ArrayList(14);
            List<String> list = map.get("Content-Type");
            int iK = a1.h.k((list == null || list.isEmpty()) ? null : list.get(0));
            if (iK != -1) {
                a(iK, arrayList);
            }
            int iL = a1.h.l(uri);
            if (iL != -1 && iL != iK) {
                a(iL, arrayList);
            }
            int[] iArr = f27334c;
            for (int i10 = 0; i10 < 14; i10++) {
                int i11 = iArr[i10];
                if (i11 != iK && i11 != iL) {
                    a(i11, arrayList);
                }
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return (h[]) arrayList.toArray(new h[arrayList.size()]);
    }

    public final synchronized void c() {
        this.f27336a = true;
    }

    public final synchronized void d(int i10) {
        this.f27337b = i10;
    }
}
