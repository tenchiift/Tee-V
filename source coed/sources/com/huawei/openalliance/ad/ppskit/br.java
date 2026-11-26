package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MediaFile;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class br extends bp {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected static final Map<String, List<AdContentData>> f14051c = new ConcurrentHashMap(4);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected static final Map<String, List<AdContentData>> f14052d = new ConcurrentHashMap(4);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected static volatile boolean f14053e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f14054f = "CmdBasePlacementReq";

    public br(String str) {
        super(str);
    }

    public static void a(Context context, String str, int i10) {
        a(context, str, i10, f14051c, f14052d);
    }

    public static void a(Context context, String str, int i10, Map<String, List<AdContentData>> map, Map<String, List<AdContentData>> map2) {
        lw.b(f14054f, "startCache:" + i10);
        iz izVarA = iz.a(context);
        izVarA.a(Integer.valueOf(i10));
        izVarA.i();
        if ((map == null || map.isEmpty()) && (map2 == null || map2.isEmpty())) {
            f14053e = true;
        } else {
            a(context, str, map, i10, false);
            a(context, str, map2, i10, true);
        }
    }

    public static void a(final Context context, String str, final MediaFile mediaFile, final int i10, final boolean z10, final String str2, final String str3, final Integer num) {
        if (mediaFile == null || TextUtils.isEmpty(mediaFile.e()) || mediaFile.d() <= 0) {
            return;
        }
        if (mediaFile.e().startsWith("content://")) {
            lw.c(f14054f, "don't download local file path");
            return;
        }
        long jC = ((long) com.huawei.openalliance.ad.ppskit.handlers.af.a(context).c(str)) * 1024;
        if (!mediaFile.j() || mediaFile.d() <= jC) {
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.br.1
                @Override // java.lang.Runnable
                public void run() {
                    lw.a(br.f14054f, "download media:%s", com.huawei.openalliance.ad.ppskit.utils.dp.a(mediaFile.e()));
                    ix ixVar = new ix(mediaFile.e(), (int) mediaFile.d(), mediaFile.g() == 0, mediaFile.f(), Integer.valueOf(i10), !z10 || 1 == mediaFile.h(), 0, str2, str3, 60, z10);
                    ixVar.a(num);
                    iz.a(context).a(ixVar);
                }
            });
            return;
        }
        lw.c(f14054f, "don't download image file size bigger than:" + jC);
    }

    public static void a(Context context, String str, Map<String, List<AdContentData>> map, int i10, boolean z10) {
        List list;
        ArrayList arrayList;
        if (map == null || map.isEmpty()) {
            return;
        }
        for (Map.Entry<String, List<AdContentData>> entry : map.entrySet()) {
            ArrayList arrayList2 = new ArrayList(entry.getValue());
            String key = entry.getKey();
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(arrayList2)) {
                int size = arrayList2.size();
                for (int i11 = 0; i11 < size; i11++) {
                    AdContentData adContentData = (AdContentData) arrayList2.get(i11);
                    if (adContentData != null) {
                        String strI = adContentData.i();
                        MetaData metaDataE = adContentData.e();
                        if (metaDataE != null) {
                            if (z10) {
                                List<MediaFile> listV = metaDataE.v();
                                if (listV == null) {
                                    arrayList = new ArrayList();
                                    MediaFile mediaFileS = metaDataE.s();
                                    if (mediaFileS != null) {
                                        list = listV;
                                        list = arrayList;
                                        arrayList.add(mediaFileS);
                                        list = arrayList;
                                    }
                                }
                                list = listV;
                                list = arrayList;
                                list = listV;
                                List list2 = list;
                                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(list2)) {
                                    int size2 = list2.size();
                                    for (int i12 = 0; i12 < size2; i12++) {
                                        a(context, str, (MediaFile) list2.get(i12), i10, z10, strI, key, adContentData.ai());
                                    }
                                }
                            } else {
                                a(context, str, metaDataE.s(), i10, z10, strI, key, adContentData.ai());
                            }
                        }
                    }
                }
            }
        }
    }

    public static void c() {
        f14051c.clear();
        f14052d.clear();
    }
}
