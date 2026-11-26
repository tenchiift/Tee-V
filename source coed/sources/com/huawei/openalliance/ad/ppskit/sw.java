package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo;
import com.huawei.openalliance.ad.ppskit.constant.dm;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class sw extends te {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f17612i = "ARContentProcessor";

    public sw(Context context) {
        super(context);
    }

    public sw(Context context, List<ContentRecord> list, boolean z10, int i10) {
        super(context, list, z10, i10);
        lw.b(f17612i, "ARContentProcessor - content records size: %d isPreContent: %s", Integer.valueOf(list != null ? list.size() : 0), Boolean.valueOf(z10));
    }

    private boolean a(XRInfo xRInfo, boolean z10) {
        ImageInfo imageInfoA = xRInfo.a();
        if (imageInfoA == null) {
            lw.a(f17612i, "xrFile Path not exist");
            return false;
        }
        File fileA = ip.a(this.f17792f, com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        try {
            String str = fileA.getCanonicalPath() + File.separator + dm.f14754c + com.huawei.openalliance.ad.ppskit.utils.ao.g(imageInfoA.c());
            File file = new File(str);
            if (file.exists() && file.isDirectory()) {
                if (com.huawei.openalliance.ad.ppskit.utils.br.a(file.listFiles())) {
                    lw.b(f17612i, "unzip file dir is empty");
                    return false;
                }
                if (TextUtils.isEmpty(a(xRInfo, str))) {
                    return false;
                }
                if (z10) {
                    if (!a(xRInfo.d(), false)) {
                        lw.b(f17612i, "checkbgFil false");
                        return false;
                    }
                    if (!a(xRInfo.e(), true)) {
                        return false;
                    }
                }
                return true;
            }
            lw.b(f17612i, "unzip file not exist or is not directory");
            return false;
        } catch (IOException e10) {
            lw.b(f17612i, "IOException ar content is not prepared:".concat(e10.getClass().getSimpleName()));
            return false;
        } catch (Exception e11) {
            lw.b(f17612i, "Exception ar content is not prepared:".concat(e11.getClass().getSimpleName()));
            return false;
        }
    }

    private boolean a(ContentRecord contentRecord, boolean z10) {
        if (contentRecord.d() == null) {
            return false;
        }
        List<XRInfo> listC = contentRecord.d().C();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
            lw.b(f17612i, "xRInfos is empty");
            return false;
        }
        Iterator<XRInfo> it = listC.iterator();
        while (it.hasNext()) {
            if (!a(it.next(), z10)) {
                return false;
            }
        }
        return true;
    }

    private void c(ContentRecord contentRecord, long j, byte[] bArr, int i10) {
        if (contentRecord == null) {
            lw.c(f17612i, "downloadOneArContent, contentRecord in null");
            return;
        }
        if (b(contentRecord, j, bArr, i10) && a(contentRecord, true)) {
            lw.a(f17612i, "down load ar xrfile success");
            if (this.f17789c != 60) {
                com.huawei.openalliance.ad.ppskit.utils.f.b(this.f17792f, contentRecord.ax());
                this.f17791e.a(contentRecord);
                lw.a(f17612i, "ar xrfile insert Or Update Content");
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.te, com.huawei.openalliance.ad.ppskit.vd
    public void a(long j, int i10) {
        lw.b(f17612i, "deal Ar contents start, adtype is " + this.f17789c);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f17787a)) {
            lw.c(f17612i, "deal Ar contents, content records is empty");
            return;
        }
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f17792f);
        Iterator<ContentRecord> it = this.f17787a.iterator();
        while (it.hasNext()) {
            a(it.next(), j, bArrC, i10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.te, com.huawei.openalliance.ad.ppskit.vd
    public void a(ContentRecord contentRecord, long j, byte[] bArr, int i10) {
        jx jxVarA;
        if (contentRecord.d() == null || com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecord.d().C())) {
            lw.a(f17612i, "XRInfoList is null, is not ar ad");
            return;
        }
        if (contentRecord.aV() == -1 || contentRecord.aV() == 2) {
            jxVarA = com.huawei.openalliance.ad.ppskit.handlers.m.a(this.f17792f);
        } else {
            if (contentRecord.aV() != 3) {
                lw.c(f17612i, "api ver can not be identified");
                return;
            }
            jxVarA = com.huawei.openalliance.ad.ppskit.handlers.n.b(this.f17792f);
        }
        this.f17791e = jxVarA;
        String strH = contentRecord.h();
        lw.b(f17612i, "downloadOneArContent: %s xrfile isExist: %s isPreContent: %s", strH, Boolean.valueOf(a(contentRecord, true)), Boolean.valueOf(this.f17790d));
        if (this.f17790d) {
            if (a(contentRecord, true) && this.f17789c != 60) {
                ArrayList arrayList = new ArrayList();
                arrayList.add("updateTime");
                this.f17791e.a(contentRecord, arrayList, strH);
                a(strH, contentRecord.ar(), com.huawei.openalliance.ad.ppskit.constant.aw.hq);
            }
            c(contentRecord, j, bArr, i10);
            return;
        }
        if (!a(contentRecord, true)) {
            contentRecord.h((List<XRInfo>) null);
            ArrayList arrayList2 = new ArrayList();
            arrayList2.add(ContentRecord.XRINFOLIST);
            this.f17791e.a(contentRecord, arrayList2, contentRecord.h());
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.f.b(this.f17792f, contentRecord.ax());
        ArrayList arrayList3 = new ArrayList();
        arrayList3.add(ContentRecord.XRINFOLIST);
        this.f17791e.a(contentRecord, arrayList3, contentRecord.h());
        a(strH, contentRecord.ar(), com.huawei.openalliance.ad.ppskit.constant.aw.hq);
    }
}
