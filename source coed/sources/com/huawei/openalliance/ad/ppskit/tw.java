package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.views.web.c;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class tw {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17958a = "PreloadWebViewProcessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f17959b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ContentRecord f17960c;

    public tw(Context context) {
        this.f17959b = context.getApplicationContext();
    }

    private boolean a(List<Integer> list, String str) {
        ArrayList arrayList = new ArrayList();
        Iterator<Integer> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(String.valueOf(it.next()));
        }
        String strBO = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17959b).bO(str);
        if (TextUtils.isEmpty(strBO)) {
            return true;
        }
        return Collections.disjoint(Arrays.asList(strBO.split(",")), arrayList);
    }

    public void a() {
        ContentRecord contentRecord = this.f17960c;
        if (contentRecord == null) {
            lw.b(f17958a, "contentRecord is null");
            return;
        }
        final String strW = contentRecord.w();
        int iAQ = this.f17960c.aQ();
        String strAc = this.f17960c.ac();
        final int iBM = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17959b).bM(strAc);
        if (iAQ == 0) {
            lw.b(f17958a, "not preload url. enablePreload: %s", Integer.valueOf(iAQ));
            return;
        }
        List<Integer> listJ = this.f17960c.J();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listJ) || a(listJ, strAc)) {
            lw.b(f17958a, "not preload url. ClickActionList not support");
            return;
        }
        int iBN = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17959b).bN(strAc);
        if (iBN == 1 || (iBN == 0 && com.huawei.openalliance.ad.ppskit.utils.cf.a(this.f17959b))) {
            lw.b(f17958a, "preLoad");
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tw.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        c.a(tw.this.f17959b).a(strW, iBM);
                    } catch (Throwable unused) {
                        lw.c(tw.f17958a, "preLoad fail");
                    }
                }
            });
        }
    }

    public void a(ContentRecord contentRecord) {
        this.f17960c = contentRecord;
    }
}
