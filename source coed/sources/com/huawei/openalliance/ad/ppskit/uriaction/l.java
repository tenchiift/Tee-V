package com.huawei.openalliance.ad.ppskit.uriaction;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.ao;
import com.huawei.openalliance.ad.ppskit.ay;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo;
import com.huawei.openalliance.ad.ppskit.constant.ac;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.dm;
import com.huawei.openalliance.ad.ppskit.constant.z;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.xe;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class l extends xe {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18108b = "OpenArAction";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Map<String, String> f18109a;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f18110f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f18111g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ay f18112h;

    public l(Context context, ContentRecord contentRecord, boolean z10, String str, Map<String, String> map) {
        super(context, contentRecord);
        this.f18110f = str;
        this.f18111g = z10;
        this.f18112h = new ao(context);
        this.f18109a = map;
    }

    private String a(XRInfo xRInfo, String str) {
        String strE = de.e(xRInfo.b());
        File[] fileArrListFiles = new File(str).listFiles();
        if (fileArrListFiles == null) {
            return null;
        }
        int i10 = 0;
        if (de.a(strE)) {
            int length = fileArrListFiles.length;
            while (i10 < length) {
                File file = fileArrListFiles[i10];
                if (z.a(file.getName())) {
                    return file.getCanonicalPath();
                }
                i10++;
            }
        } else {
            int length2 = fileArrListFiles.length;
            while (i10 < length2) {
                File file2 = fileArrListFiles[i10];
                if (file2.getName().equals(strE)) {
                    return file2.getCanonicalPath();
                }
                i10++;
            }
        }
        return null;
    }

    private boolean a(XRInfo xRInfo) {
        String simpleName;
        String str;
        ImageInfo imageInfoA = xRInfo.a();
        if (imageInfoA == null) {
            return false;
        }
        File fileA = ip.a(this.f20140c, aw.hq);
        try {
            String str2 = fileA.getCanonicalPath() + File.separator + dm.f14754c + com.huawei.openalliance.ad.ppskit.utils.ao.g(imageInfoA.c());
            File file = new File(str2);
            if (file.exists() && file.isDirectory()) {
                if (!br.a(file.listFiles())) {
                    return !TextUtils.isEmpty(a(xRInfo, str2));
                }
                lw.b(f18108b, "unzip file dir is empty");
                return false;
            }
            lw.b(f18108b, "unzip file not exist or is not directory");
            return false;
        } catch (IOException e10) {
            simpleName = e10.getClass().getSimpleName();
            str = "IOException ar content is not prepared:";
            lw.b(f18108b, str.concat(simpleName));
        } catch (Exception e11) {
            simpleName = e11.getClass().getSimpleName();
            str = "Exception ar content is not prepared:";
            lw.b(f18108b, str.concat(simpleName));
        }
    }

    private boolean a(ContentRecord contentRecord) {
        b("arDetail");
        com.huawei.openalliance.ad.ppskit.o.a(this.f20140c, contentRecord, this.f18110f, this.f18111g, this.f18109a);
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        if (this.f20141d == null) {
            this.f18112h.d(this.f20140c.getPackageName(), this.f20141d, "contentNull");
            lw.c(f18108b, "contentRecord is null");
            return c();
        }
        try {
            if (!dh.Q(this.f20140c)) {
                this.f18112h.d(this.f20140c.getPackageName(), this.f20141d, ac.f14097f);
                lw.c(f18108b, "Xr kit IS NOT EXIST");
                return c();
            }
            MetaData metaDataD = this.f20141d.d();
            if (metaDataD == null) {
                this.f18112h.d(this.f20140c.getPackageName(), this.f20141d, ac.f14098g);
                lw.c(f18108b, "metaData is null");
                return c();
            }
            List<XRInfo> listC = metaDataD.C();
            if (br.a(listC)) {
                this.f18112h.d(this.f20140c.getPackageName(), this.f20141d, ac.f14099h);
                lw.c(f18108b, "xrInfos is null");
                return c();
            }
            String strH = com.huawei.openalliance.ad.ppskit.utils.f.h(this.f20140c);
            String strI = com.huawei.openalliance.ad.ppskit.utils.f.i(this.f20140c);
            if (de.a(strH) || de.a(strI)) {
                this.f18112h.d(this.f20140c.getPackageName(), this.f20141d, ac.f14100i);
                lw.b(f18108b, "arEngine or xrKit not exist");
                return c();
            }
            Iterator<XRInfo> it = listC.iterator();
            while (it.hasNext()) {
                if (!a(it.next())) {
                    this.f18112h.d(this.f20140c.getPackageName(), this.f20141d, ac.j);
                    lw.b(f18108b, "ar content is not prepared");
                    return c();
                }
            }
            lw.b(f18108b, "handle AR Activity action");
            return a(this.f20141d);
        } catch (Throwable unused) {
            this.f18112h.d(this.f20140c.getPackageName(), this.f20141d, ac.f14097f);
            lw.c(f18108b, "XrKitFeatureFactory IS NOT EXIST");
            return c();
        }
    }
}
