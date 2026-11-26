package l6;

import android.net.Uri;
import android.text.TextUtils;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.hls.HlsTrackMetadataEntry;
import com.unity3d.services.core.device.MimeTypes;
import d7.g0;
import d7.s;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import v5.c0;

/* JADX INFO: loaded from: classes.dex */
public final class d implements h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f27393c = {8, 13, 11, 2, 0, 1, 7};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f27394b;

    public d(int i10) {
        this.f27394b = i10;
    }

    public static void b(int i10, ArrayList arrayList) {
        int i11 = 0;
        while (true) {
            if (i11 >= 7) {
                i11 = -1;
                break;
            } else if (f27393c[i11] == i10) {
                break;
            } else {
                i11++;
            }
        }
        if (i11 == -1 || arrayList.contains(Integer.valueOf(i10))) {
            return;
        }
        arrayList.add(Integer.valueOf(i10));
    }

    @Override // l6.h
    public final b a(Uri uri, Format format, List list, g0 g0Var, Map map, l5.e eVar) throws IOException {
        int i10;
        boolean zF;
        boolean z10;
        List listSingletonList;
        int iK = a1.h.k(format.f9425l);
        List list2 = (List) map.get("Content-Type");
        int iK2 = a1.h.k((list2 == null || list2.isEmpty()) ? null : (String) list2.get(0));
        int iL = a1.h.l(uri);
        int i11 = 7;
        ArrayList arrayList = new ArrayList(7);
        b(iK, arrayList);
        b(iK2, arrayList);
        b(iL, arrayList);
        for (int i12 = 0; i12 < 7; i12++) {
            b(f27393c[i12], arrayList);
        }
        eVar.f27332f = 0;
        l5.h aVar = null;
        int i13 = 0;
        while (i13 < arrayList.size()) {
            int iIntValue = ((Integer) arrayList.get(i13)).intValue();
            if (iIntValue == 0) {
                aVar = aVar;
                iIntValue = iIntValue;
                i10 = 11;
                aVar = new v5.a();
            } else if (iIntValue == 1) {
                aVar = aVar;
                iIntValue = iIntValue;
                i10 = 11;
                aVar = new v5.c();
            } else if (iIntValue == 2) {
                aVar = aVar;
                iIntValue = iIntValue;
                i10 = 11;
                aVar = new v5.e(0);
            } else if (iIntValue == i11) {
                aVar = aVar;
                iIntValue = iIntValue;
                i10 = 11;
                aVar = new r5.d(0, 0L);
            } else if (iIntValue == 8) {
                aVar = aVar;
                Metadata metadata = format.j;
                if (metadata == null) {
                    z10 = false;
                    break;
                }
                int i14 = 0;
                while (true) {
                    Metadata.Entry[] entryArr = metadata.f9548a;
                    if (i14 >= entryArr.length) {
                        z10 = false;
                        break;
                    }
                    Metadata.Entry entry = entryArr[i14];
                    if (entry instanceof HlsTrackMetadataEntry) {
                        z10 = !((HlsTrackMetadataEntry) entry).f9825c.isEmpty();
                        break;
                    }
                    i14++;
                }
                iIntValue = iIntValue;
                i10 = 11;
                aVar = new s5.d(z10 ? 4 : 0, g0Var, null, list != null ? list : Collections.EMPTY_LIST, null);
            } else if (iIntValue != 11) {
                aVar = iIntValue != 13 ? null : new n(format.f9417c, g0Var);
                i10 = 11;
            } else {
                int i15 = this.f27394b;
                int i16 = i15 | 16;
                if (list != null) {
                    i16 = i15 | 48;
                    listSingletonList = list;
                } else {
                    Format.b bVar = new Format.b();
                    bVar.f9448k = "application/cea-608";
                    listSingletonList = Collections.singletonList(new Format(bVar));
                }
                String str = format.f9423i;
                if (!TextUtils.isEmpty(str)) {
                    if (s.b(str, "audio/mp4a-latm") == null) {
                        i16 |= 2;
                    }
                    if (s.b(str, MimeTypes.VIDEO_H264) == null) {
                        i16 |= 4;
                    }
                }
                aVar = aVar;
                aVar = new c0(2, g0Var, new v5.g(i16, listSingletonList));
                i10 = 11;
                iIntValue = iIntValue;
            }
            aVar.getClass();
            try {
                zF = aVar.f(eVar);
                eVar.f27332f = 0;
            } catch (EOFException unused) {
                eVar.f27332f = 0;
                zF = false;
            } catch (Throwable th2) {
                eVar.f27332f = 0;
                throw th2;
            }
            if (zF) {
                return new b(aVar, format, g0Var);
            }
            if (aVar != null || (iIntValue != iK && iIntValue != iK2 && iIntValue != iL && iIntValue != i10)) {
                aVar = aVar;
            }
            i13++;
            i11 = 7;
        }
        l5.h hVar = aVar;
        hVar.getClass();
        return new b(hVar, format, g0Var);
    }
}
