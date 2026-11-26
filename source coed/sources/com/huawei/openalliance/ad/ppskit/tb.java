package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MediaFile;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Precontent;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class tb {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    jx f17753a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Context f17754b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    vm f17755c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected String f17756d;

    public static class a implements Serializable, Comparator<Content> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final long f17762a = 20190620;

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(Content content, Content content2) {
            return (content.x() <= 0 || content.x() > content2.x()) ? -1 : 1;
        }
    }

    public tb(Context context, vm vmVar) {
        this.f17754b = context;
        this.f17753a = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        this.f17755c = vmVar;
    }

    public static tb a(Context context, vm vmVar, boolean z10) {
        return z10 ? new tv(context, vmVar) : new tu(context, vmVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(MediaFile mediaFile) {
        if (mediaFile == null) {
            return;
        }
        im.a(this.f17754b, com.huawei.openalliance.ad.ppskit.constant.aw.hr).j(this.f17754b, ip.b(mediaFile.e()));
    }

    public AdContentData a(ContentRecord contentRecord) {
        return AdContentData.a(this.f17754b, contentRecord);
    }

    public void a(String str) {
        this.f17756d = str;
    }

    public void a(String str, AdContentRsp adContentRsp) {
        if (adContentRsp == null) {
            this.f17755c.a(800);
        } else {
            a(str, adContentRsp.e());
            b(str, adContentRsp);
        }
    }

    public void a(final String str, final List<String> list) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tb.1
            @Override // java.lang.Runnable
            public void run() {
                MetaData metaDataD;
                for (String str2 : list) {
                    List<ContentRecord> listB = tb.this.f17753a.b(str, str2);
                    if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
                        return;
                    }
                    for (ContentRecord contentRecord : listB) {
                        if (contentRecord != null && (metaDataD = contentRecord.d()) != null) {
                            tb.this.a(metaDataD.s());
                            List<MediaFile> listV = metaDataD.v();
                            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listV)) {
                                Iterator<MediaFile> it = listV.iterator();
                                while (it.hasNext()) {
                                    tb.this.a(it.next());
                                }
                            }
                        }
                    }
                    tb.this.f17753a.b(str, str2, "deleteInValidContent");
                }
            }
        }, 0, false);
    }

    public Map<String, List<AdContentData>> b(String str, List<Precontent> list) {
        HashMap map = new HashMap(4);
        if (list != null) {
            byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f17754b);
            for (Precontent precontent : list) {
                if (precontent != null) {
                    final ContentRecord contentRecordA = tr.a(str, this.f17756d, precontent.a(), precontent, 60);
                    contentRecordA.a(bArrC);
                    com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tb.2
                        @Override // java.lang.Runnable
                        public void run() {
                            tb.this.f17753a.a(contentRecordA);
                        }
                    });
                    String strA = precontent.a();
                    if (!map.containsKey(strA)) {
                        map.put(strA, new ArrayList(4));
                    }
                    List list2 = (List) map.get(strA);
                    if (new Content(precontent).c() != null) {
                        list2.add(a(contentRecordA));
                    }
                }
            }
        }
        return map;
    }

    public abstract void b(String str, AdContentRsp adContentRsp);
}
