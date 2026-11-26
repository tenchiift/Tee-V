package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SpareCheckResult;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo;
import com.huawei.openalliance.ad.ppskit.constant.dm;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.db.bean.a;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.sourcefetch.b;
import com.huawei.openalliance.ad.ppskit.sourcefetch.d;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes3.dex */
public class te implements vd {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f17786i = "ContentProcessor";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected List<ContentRecord> f17787a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected List<String> f17788b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected int f17789c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected boolean f17790d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected jx f17791e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected Context f17792f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected ay f17793g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected ip f17794h;
    private kg j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private kl f17795k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f17796l;

    public te() {
        this.f17789c = 1;
        this.f17796l = false;
    }

    public te(Context context) {
        this.f17789c = 1;
        this.f17796l = false;
        this.f17790d = false;
        this.f17792f = context.getApplicationContext();
        this.f17791e = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
    }

    public te(Context context, List<ContentRecord> list, boolean z10, int i10) {
        this.f17789c = 1;
        this.f17796l = false;
        lw.b(f17786i, "ContentProcessor - content records size: %d isPreContent: %s", Integer.valueOf(list != null ? list.size() : 0), Boolean.valueOf(z10));
        this.f17792f = context.getApplicationContext();
        this.f17787a = list;
        this.f17790d = z10;
        this.j = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f17795k = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        this.f17791e = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        this.f17793g = new ao(context);
        this.f17794h = im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        this.f17789c = i10;
    }

    public te(Context context, boolean z10, int i10) {
        this.f17789c = 1;
        this.f17796l = false;
        lw.b(f17786i, "ContentProcessor - isPreContent: %s", Boolean.valueOf(z10));
        this.f17792f = context.getApplicationContext();
        this.f17790d = z10;
        this.j = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f17795k = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        this.f17791e = com.huawei.openalliance.ad.ppskit.handlers.m.a(context);
        this.f17793g = new ao(context);
        this.f17794h = im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        this.f17789c = i10;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x006e  */
    private ContentRecord a(ContentRecord contentRecord, long j) {
        SourceParam sourceParamA;
        String strA;
        lw.b(f17786i, "downloadAndSaveContent");
        if (contentRecord.O() == null && contentRecord.N() == null) {
            lw.a(f17786i, "no material");
            return null;
        }
        int iZ = contentRecord.z();
        if (iZ == 9 || iZ == 12) {
            VideoInfo videoInfoO = contentRecord.O();
            if (a(videoInfoO, contentRecord.ac())) {
                sourceParamA = a(videoInfoO, contentRecord, j);
            } else {
                ap.a(this.f17792f, contentRecord);
                lw.b(f17786i, "video content can only download in wifi");
                sourceParamA = null;
            }
        } else {
            sourceParamA = a(contentRecord.N(), contentRecord, j);
        }
        if (sourceParamA != null) {
            sourceParamA.a(contentRecord);
            sourceParamA.c(contentRecord.a() != 16);
            d dVarA = this.j.a(sourceParamA);
            if (dVarA != null) {
                strA = dVarA.a();
            } else {
                strA = null;
            }
        } else {
            strA = null;
        }
        if (de.a(strA)) {
            return null;
        }
        contentRecord.i(strA);
        contentRecord.a(this.f17791e.d(contentRecord.ac(), contentRecord.i()));
        this.f17791e.a(contentRecord);
        return contentRecord;
    }

    private ContentRecord a(ContentRecord contentRecord, long j, int i10) {
        String strH = contentRecord.h();
        boolean zA = a(this.f17792f, contentRecord.ac(), contentRecord.h(), contentRecord.g(), contentRecord);
        lw.b(f17786i, "downContent: %s isExist: %s isPreContent: %s preload source: %s", strH, Boolean.valueOf(zA), Boolean.valueOf(this.f17790d), Integer.valueOf(i10));
        if (zA && !this.f17790d) {
            b(contentRecord, strH);
            c(contentRecord);
            return contentRecord;
        }
        if (!zA) {
            int i11 = this.f17789c;
            if (1 == i11 || i11 == 18 || 16 == i11) {
                contentRecord.p(a(contentRecord, i10));
                return a(contentRecord, j);
            }
            this.f17791e.a(contentRecord);
            return contentRecord;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add("updateTime");
        if (TextUtils.isEmpty(contentRecord.g())) {
            this.f17791e.a(contentRecord, arrayList, strH);
        } else {
            this.f17791e.a(contentRecord, arrayList);
        }
        a(strH, contentRecord.ar(), com.huawei.openalliance.ad.ppskit.constant.aw.hr);
        a(strH, contentRecord.ar(), com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        c(contentRecord);
        return contentRecord;
    }

    private SourceParam a(ImageInfo imageInfo, ContentRecord contentRecord, long j) {
        if (imageInfo == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.a(contentRecord);
        sourceParam.c(imageInfo.c());
        sourceParam.b(imageInfo.a());
        sourceParam.b(imageInfo.h() == 0);
        sourceParam.c(true);
        sourceParam.a(Long.valueOf(j));
        sourceParam.a("gif".equals(imageInfo.b()) ? this.f17795k.b(contentRecord.ac()) : this.f17795k.c(contentRecord.ac()));
        return sourceParam;
    }

    private SourceParam a(VideoInfo videoInfo, ContentRecord contentRecord, long j) {
        if (videoInfo == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.a(contentRecord);
        sourceParam.c(videoInfo.a());
        sourceParam.b(videoInfo.h());
        sourceParam.b(videoInfo.j() == 0);
        sourceParam.c(true);
        sourceParam.a(Long.valueOf(j));
        sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.jF);
        return sourceParam;
    }

    private String a(ContentRecord contentRecord, int i10) {
        String strA = com.huawei.openalliance.ad.ppskit.utils.e.a(this.f17792f, contentRecord);
        if (de.a(strA)) {
            return com.huawei.openalliance.ad.ppskit.utils.f.a(i10);
        }
        List<ContentResource> listB = com.huawei.openalliance.ad.ppskit.handlers.o.a(this.f17792f).b(com.huawei.openalliance.ad.ppskit.utils.da.a(strA), com.huawei.openalliance.ad.ppskit.constant.aw.hr);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB) || listB.get(0) == null) {
            return com.huawei.openalliance.ad.ppskit.utils.f.a(i10);
        }
        String strValueOf = String.valueOf(listB.get(0).l());
        lw.a(f17786i, "resource record exists: %s", strValueOf);
        return strValueOf;
    }

    private String a(ContentRecord contentRecord, XRInfo xRInfo, String str, String str2, String str3) {
        try {
            if (com.huawei.openalliance.ad.ppskit.utils.ao.a(str, str2)) {
                lw.b(f17786i, "unzip ar success");
                String strA = a(xRInfo, str2);
                this.f17794h.b(this.f17792f, str3, 1);
                if (!de.a(strA)) {
                    return strA;
                }
                this.f17793g.c(contentRecord.ac(), contentRecord, "2");
            } else {
                this.f17793g.c(contentRecord.ac(), contentRecord, "1");
                lw.b(f17786i, "unzip has failed");
            }
        } catch (IOException e10) {
            lw.c(f17786i, "IOException unZipArFile:".concat(e10.getClass().getSimpleName()));
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "IOException unZipArFile:", f17786i);
        }
        this.f17794h.j(this.f17792f, str);
        return null;
    }

    private void a(String str, String str2, long j) {
        if (TextUtils.isEmpty(str2)) {
            return;
        }
        List<ContentRecord> listB = this.f17791e.b(str, str2);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listB)) {
            return;
        }
        for (ContentRecord contentRecord : listB) {
            if (contentRecord != null) {
                ArrayList arrayList = new ArrayList();
                arrayList.add(ContentRecord.INVALID_TIME);
                contentRecord.d(j);
                this.f17791e.a(contentRecord, arrayList, contentRecord.h());
            }
        }
    }

    private void a(String str, String str2, String str3, String str4) {
        if (TextUtils.isEmpty(str3)) {
            this.f17791e.b(str, str2, str4);
        } else {
            this.f17791e.b(str, str2, str3, str4);
        }
    }

    private boolean a(final Context context, final String str, final ContentRecord contentRecord) {
        boolean zBooleanValue;
        if (contentRecord == null || de.a(str)) {
            return false;
        }
        boolean zB = com.huawei.openalliance.ad.ppskit.utils.ay.b(context);
        Future futureA = com.huawei.openalliance.ad.ppskit.utils.dg.a(new Callable<Boolean>() { // from class: com.huawei.openalliance.ad.ppskit.te.3
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public Boolean call() {
                return Boolean.valueOf(te.this.b(str, contentRecord.h(), contentRecord.g()));
            }
        });
        Future futureA2 = com.huawei.openalliance.ad.ppskit.utils.dg.a(new Callable<Boolean>() { // from class: com.huawei.openalliance.ad.ppskit.te.4
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public Boolean call() {
                Context context2 = context;
                ContentRecord contentRecord2 = contentRecord;
                return Boolean.valueOf(com.huawei.openalliance.ad.ppskit.utils.e.a(context2, contentRecord2, com.huawei.openalliance.ad.ppskit.utils.e.a(context2, contentRecord2)));
            }
        });
        try {
            Boolean bool = (Boolean) futureA.get();
            zBooleanValue = bool.booleanValue();
            try {
                lw.b(f17786i, "sdk res: %s", bool);
            } catch (Throwable th2) {
                th = th2;
                lw.c(f17786i, "sdk res err: %s", th.getClass().getSimpleName());
            }
        } catch (Throwable th3) {
            th = th3;
            zBooleanValue = false;
        }
        if (!zBooleanValue && !zB) {
            try {
                Boolean bool2 = (Boolean) futureA2.get();
                zBooleanValue = bool2.booleanValue();
                if (zBooleanValue) {
                    this.f17791e.a(contentRecord);
                }
                lw.b(f17786i, "kit res: %s", bool2);
            } catch (Throwable th4) {
                lw.c(f17786i, "kit res err: %s", th4.getClass().getSimpleName());
            }
        }
        return zBooleanValue;
    }

    private boolean a(Context context, String str, String str2, String str3, ContentRecord contentRecord) {
        return a(context, str3) ? b(str, str2, str3) : a(context, str, contentRecord);
    }

    private boolean a(ImageInfo imageInfo) {
        if (imageInfo == null) {
            lw.a(f17786i, "xrFile Path not exist");
            return false;
        }
        File fileA = ip.a(this.f17792f, com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        try {
            File file = new File(fileA.getCanonicalPath() + File.separator + dm.f14754c + com.huawei.openalliance.ad.ppskit.utils.ao.g(imageInfo.c()));
            if (file.exists() && file.isDirectory()) {
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(file.listFiles())) {
                    return true;
                }
                lw.b(f17786i, "unzip file dir is empty");
                return false;
            }
            lw.b(f17786i, "unzip file not exist or is not directory");
            return false;
        } catch (IOException e10) {
            lw.b(f17786i, "IOException ar content is not prepared:".concat(e10.getClass().getSimpleName()));
            return false;
        } catch (Exception e11) {
            lw.b(f17786i, "Exception ar content is not prepared:".concat(e11.getClass().getSimpleName()));
            return false;
        }
    }

    private boolean a(VideoInfo videoInfo, String str) {
        if (videoInfo == null) {
            return false;
        }
        return a(videoInfo.m(), str);
    }

    private boolean a(String str, String str2, String str3, ContentRecord contentRecord) {
        String str4;
        if (contentRecord == null) {
            return false;
        }
        String strV = contentRecord.v();
        if (de.a(strV)) {
            str4 = "isExist - filepath is empty";
        } else {
            if (com.huawei.openalliance.ad.ppskit.utils.ao.d(this.f17792f, strV, com.huawei.openalliance.ad.ppskit.constant.aw.hr)) {
                return true;
            }
            com.huawei.openalliance.ad.ppskit.utils.ao.a(this.f17792f, strV);
            str4 = "isExist - file not exist";
        }
        a(str, str2, str3, str4);
        return false;
    }

    private boolean b(int i10) {
        int i11 = this.f17789c;
        if (1 == i11 || i11 == 18) {
            return 2 == i10 || 4 == i10 || 9 == i10 || 12 == i10;
        }
        return 16 == i11 && 9 == i10;
    }

    private ContentRecord c(String str, String str2, String str3) {
        return TextUtils.isEmpty(str3) ? this.f17791e.a(str, str2) : this.f17791e.a(str, str2, str3);
    }

    private void c(final ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.te.1
            @Override // java.lang.Runnable
            public void run() {
                ip ipVarA = im.a(te.this.f17792f, com.huawei.openalliance.ad.ppskit.constant.aw.hr);
                String strD = ipVarA.d(te.this.f17792f, com.huawei.openalliance.ad.ppskit.utils.e.a(te.this.f17792f, contentRecord));
                if (com.huawei.openalliance.ad.ppskit.utils.ao.c(ipVarA.c(te.this.f17792f, strD))) {
                    ipVarA.h(te.this.f17792f, strD);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public SpareCheckResult a(ContentRecord contentRecord) {
        String strAc = contentRecord.ac();
        String strH = contentRecord.h();
        String strG = contentRecord.g();
        ContentRecord contentRecordA = this.f17791e.a(strAc, strH, strG);
        if (contentRecordA == null) {
            return new SpareCheckResult(false, "cachedContentRecord is null", "");
        }
        String strV = contentRecordA.v();
        if (de.a(strV)) {
            lw.b(f17786i, "delete content %s because of media not exist.", strH);
            this.f17791e.b(strAc, strH, strG, "isExist - filepath is empty");
            return new SpareCheckResult(false, "filePath is blank", strV);
        }
        if (com.huawei.openalliance.ad.ppskit.utils.ao.d(this.f17792f, strV, com.huawei.openalliance.ad.ppskit.constant.aw.hr)) {
            return new SpareCheckResult(true, strV);
        }
        lw.b(f17786i, "delete content %s because of media not valid.", strH);
        com.huawei.openalliance.ad.ppskit.utils.ao.a(this.f17792f, strV);
        this.f17791e.b(strAc, strH, strG, "isExist - file not exist");
        return new SpareCheckResult(false, strV, ip.c(strV) ? im.a(this.f17792f, com.huawei.openalliance.ad.ppskit.constant.aw.hr).c(this.f17792f, strV) : strV);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public ContentRecord a(ContentRecord contentRecord, int i10, long j) {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public ContentRecord a(ContentRecord contentRecord, int i10, long j, byte[] bArr, int i11) {
        lw.b(f17786i, "downloadOneContent start");
        if (contentRecord == null) {
            lw.c(f17786i, "downloadOneContent, contentRecord in null");
            return null;
        }
        contentRecord.p(this.f17796l ? 1 : 0);
        if (9 != contentRecord.z() && 12 != contentRecord.z() && this.f17790d && tf.a(contentRecord.T()) && !com.huawei.openalliance.ad.ppskit.utils.cf.c(this.f17792f)) {
            lw.b(f17786i, "downloadOneContent, pre content only download in wifi");
            return null;
        }
        if (!b(contentRecord.z()) && contentRecord.e() == 1) {
            lw.b(f17786i, "downloadOneContent - content creativeType %d not supported", Integer.valueOf(contentRecord.z()));
            return null;
        }
        contentRecord.a(bArr);
        ContentRecord contentRecordA = a(contentRecord, j, i11);
        lw.b(f17786i, "downloadOneContent, showContentId:%s", contentRecordA != null ? contentRecordA.h() : null);
        return contentRecordA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public ContentRecord a(String str, int i10, String str2, long j) {
        return this.f17791e.a(str, i10, str2, j);
    }

    public String a(ImageInfo imageInfo, ContentRecord contentRecord, long j, boolean z10) {
        if (!de.i(imageInfo.c())) {
            return null;
        }
        SourceParam sourceParamA = a(imageInfo, contentRecord, j);
        sourceParamA.e(com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        sourceParamA.d(z10);
        d dVarA = this.j.a(sourceParamA);
        if (dVarA != null) {
            return dVarA.a();
        }
        lw.b(f17786i, "download image failed");
        return null;
    }

    public String a(XRInfo xRInfo, String str) {
        String strE = de.e(xRInfo.b());
        File[] fileArrListFiles = new File(str).listFiles();
        int i10 = 0;
        if (de.a(strE)) {
            int length = fileArrListFiles.length;
            while (i10 < length) {
                File file = fileArrListFiles[i10];
                if (com.huawei.openalliance.ad.ppskit.constant.z.a(file.getName())) {
                    return file.getCanonicalPath();
                }
                i10++;
            }
            return null;
        }
        int length2 = fileArrListFiles.length;
        while (i10 < length2) {
            File file2 = fileArrListFiles[i10];
            if (file2.getName().equals(strE)) {
                return file2.getCanonicalPath();
            }
            i10++;
        }
        return null;
    }

    public String a(String str, ContentRecord contentRecord, XRInfo xRInfo) {
        lw.b(f17786i, "try download ar");
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(true);
        sourceParam.c(str);
        ImageInfo imageInfoA = xRInfo.a();
        sourceParam.b(imageInfoA.h() == 0);
        sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.jF);
        sourceParam.b(imageInfoA.a());
        sourceParam.d(dm.f14754c);
        sourceParam.a(contentRecord);
        sourceParam.e(com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        d dVarA = new b(this.f17792f, sourceParam).a();
        if (dVarA == null) {
            lw.b(f17786i, "download ar failed");
            return null;
        }
        String strA = dVarA.a();
        if (com.huawei.openalliance.ad.ppskit.utils.ao.d(this.f17792f, strA, com.huawei.openalliance.ad.ppskit.constant.aw.hq)) {
            try {
                String str2 = ip.a(this.f17792f, com.huawei.openalliance.ad.ppskit.constant.aw.hq).getCanonicalPath() + File.separator + dm.f14754c + com.huawei.openalliance.ad.ppskit.utils.ao.g(str);
                File file = new File(str2);
                if (file.exists() && file.isFile()) {
                    com.huawei.openalliance.ad.ppskit.utils.ao.b(file);
                }
                if (file.exists()) {
                    lw.b(f17786i, "unzipFilePath is exist");
                    if (file.isDirectory()) {
                        if (com.huawei.openalliance.ad.ppskit.utils.br.a(file.listFiles())) {
                            lw.b(f17786i, "unzipFilePath is exist, but no files, unzip ar file again");
                            String strA2 = a(contentRecord, xRInfo, this.f17794h.c(this.f17792f, strA), str2, strA);
                            if (strA2 != null) {
                                return strA2;
                            }
                        } else if (this.f17794h.i(this.f17792f, strA) == 1) {
                            String strA3 = a(xRInfo, str2);
                            if (!de.a(strA3)) {
                                return strA3;
                            }
                            this.f17793g.c(contentRecord.ac(), contentRecord, "2");
                        } else {
                            com.huawei.openalliance.ad.ppskit.utils.ao.h(file);
                            com.huawei.openalliance.ad.ppskit.utils.ao.f(new File(str2));
                            lw.b(f17786i, "unzipFilePath is exist, but unavailable, unzip ar file again");
                            String strA4 = a(contentRecord, xRInfo, this.f17794h.c(this.f17792f, strA), str2, strA);
                            if (!de.a(strA4)) {
                                return strA4;
                            }
                        }
                    }
                } else {
                    try {
                        com.huawei.openalliance.ad.ppskit.utils.ao.f(new File(str2));
                        lw.b(f17786i, "unzip ar file");
                        String strA5 = a(contentRecord, xRInfo, this.f17794h.c(this.f17792f, strA), str2, strA);
                        if (strA5 != null) {
                            return strA5;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        androidx.appcompat.widget.q.e("Exception unzip ar zip:", f17786i, th);
                    }
                }
            } catch (Throwable th3) {
                th = th3;
            }
        }
        lw.b(f17786i, "download ar fail");
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a() {
        List<ContentRecord> listA = this.f17791e.a(this.f17789c);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
            return;
        }
        for (ContentRecord contentRecord : listA) {
            if (contentRecord != null) {
                a(this.f17792f, contentRecord.ac(), contentRecord.h(), contentRecord.g(), contentRecord);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(int i10) {
        this.f17789c = i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(long j) {
        Iterator<ContentRecord> it = this.f17791e.a(j).iterator();
        while (it.hasNext()) {
            a(it.next(), "deleteExpireContents");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(long j, int i10) {
        lw.b(f17786i, "download Ar contents start");
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f17787a)) {
            lw.c(f17786i, "download Ar contents, content records is empty");
            return;
        }
        byte[] bArrC = com.huawei.openalliance.ad.ppskit.utils.cw.c(this.f17792f);
        Iterator<ContentRecord> it = this.f17787a.iterator();
        while (it.hasNext()) {
            a(it.next(), j, bArrC, i10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(ContentRecord contentRecord, long j, byte[] bArr, int i10) {
        lw.b(f17786i, "downloadOneArContent start");
        if (contentRecord == null) {
            lw.c(f17786i, "downloadOneArContent, contentRecord in null");
        } else if (this.f17789c != 1) {
            lw.b(f17786i, "downloadOneArContent, pre content should be supported for splash mode");
        } else {
            b(contentRecord, j, bArr, i10);
        }
    }

    public void a(ContentRecord contentRecord, String str) {
        if (contentRecord == null) {
            lw.d(f17786i, "fail to delete content, content is null");
            return;
        }
        String strV = contentRecord.v();
        int i10 = this.f17789c;
        if ((1 == i10 || i10 == 18) && !de.a(strV)) {
            com.huawei.openalliance.ad.ppskit.utils.ao.a(this.f17792f, strV);
        }
        this.f17791e.b(contentRecord.ac(), contentRecord.h(), contentRecord.g(), str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(String str, long j) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f17788b)) {
            lw.b(f17786i, "invalidContentIds is empty");
            return;
        }
        for (String str2 : this.f17788b) {
            if (str2 != null) {
                a(str, str2, j);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        List<ContentRecord> listA = this.f17791e.a(str);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
            lw.a(f17786i, "delete content records is empty");
            return;
        }
        Iterator<ContentRecord> it = listA.iterator();
        while (it.hasNext()) {
            a(it.next(), str2);
        }
    }

    public void a(final String str, String str2, final String str3) {
        final Integer numF;
        if (de.a(str) || de.a(str2) || (numF = de.f(str2)) == null) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.te.2
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ppskit.handlers.o.a(te.this.f17792f).a(str, numF.intValue(), str3);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(List<String> list) {
        this.f17788b = list;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(final List<ContentRecord> list, final String str, final long j) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            lw.a(f17786i, " contentRecords is null, update Priority And UpdateTime fail");
        } else {
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.te.6
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.ppskit.handlers.o oVarA = com.huawei.openalliance.ad.ppskit.handlers.o.a(te.this.f17792f);
                    for (ContentRecord contentRecord : list) {
                        if (contentRecord != null) {
                            String strH = contentRecord.h();
                            oVarA.a(strH, contentRecord.ar() == null ? io.a(contentRecord.a()) : de.f(contentRecord.ar()).intValue(), str);
                            oVarA.a(strH, j, str);
                        }
                    }
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(final List<ContentRecord> list, final List<String> list2) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            lw.a(f17786i, " contentRecords is null,insertOrUpdateContents fail");
        } else {
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.te.7
                @Override // java.lang.Runnable
                public void run() {
                    te.this.f17791e.a(list, list2);
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void a(boolean z10) {
        this.f17796l = z10;
    }

    public boolean a(int i10, String str) {
        String strY = this.f17795k.Y(str);
        if (!TextUtils.isEmpty(strY)) {
            try {
                int i11 = Integer.parseInt(strY);
                if (1 == i11) {
                    return true;
                }
                if (i11 == 0) {
                    return com.huawei.openalliance.ad.ppskit.utils.cf.c(this.f17792f);
                }
            } catch (NumberFormatException e10) {
                lw.c(f17786i, "exception happen: ".concat(e10.getClass().getSimpleName()));
            }
        }
        if (i10 == 1) {
            return true;
        }
        return i10 == 0 && com.huawei.openalliance.ad.ppskit.utils.cf.c(this.f17792f);
    }

    public boolean a(Context context, String str) {
        return true;
    }

    public boolean a(ImageInfo imageInfo, boolean z10) {
        String strC;
        if (imageInfo == null) {
            lw.a(f17786i, "Image file Path not exist");
            return true;
        }
        try {
            if (z10) {
                strC = this.f17794h.c(this.f17792f, ip.b(imageInfo.c()));
            } else {
                strC = this.f17794h.c(this.f17792f, ip.b(imageInfo.c())) + com.huawei.openalliance.ad.ppskit.utils.ao.i(imageInfo.c());
            }
            if (com.huawei.openalliance.ad.ppskit.utils.ao.c(strC)) {
                return true;
            }
            lw.a(f17786i, "check Image file not exist");
            return false;
        } catch (Exception e10) {
            lw.b(f17786i, "Exception ar content is not prepared:".concat(e10.getClass().getSimpleName()));
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void b() {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(this.f17788b)) {
            lw.b(f17786i, "invalidContentIds is empty");
            return;
        }
        for (String str : this.f17788b) {
            if (str != null) {
                a(str, "deleteInvalidContents");
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void b(long j) {
        Iterator<ContentRecord> it = this.f17791e.b(j).iterator();
        while (it.hasNext()) {
            a(it.next(), "deleteExpireContents");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void b(final ContentRecord contentRecord) {
        if (contentRecord == null) {
            lw.a(f17786i, " contentRecords is null, update DisPlayCount fail");
        } else {
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.te.5
                @Override // java.lang.Runnable
                public void run() {
                    ContentRecord contentRecord2 = contentRecord;
                    contentRecord2.g(contentRecord2.t() + 1);
                    lw.a(te.f17786i, "content : %s update DisplayCount to %s", contentRecord.h(), Integer.valueOf(contentRecord.t()));
                    ArrayList arrayList = new ArrayList();
                    arrayList.add(ContentRecord.DISPLAY_COUNT);
                    te.this.f17791e.a(contentRecord, arrayList);
                }
            });
        }
    }

    public void b(ContentRecord contentRecord, String str) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(a.ID);
        arrayList.add(ContentRecord.DISPLAY_COUNT);
        arrayList.add(ContentRecord.DISPLAY_DATE);
        arrayList.add(ContentRecord.SPLASH_MEDIA_PATH);
        arrayList.add(ContentRecord.LAST_SHOW_TIME);
        arrayList.add(ContentRecord.FC_CTRL_DATE);
        arrayList.add("contentDownMethod");
        com.huawei.openalliance.ad.ppskit.utils.f.b(this.f17792f, contentRecord.ax());
        this.f17791e.b(contentRecord, arrayList);
        a(str, contentRecord.ar(), com.huawei.openalliance.ad.ppskit.constant.aw.hr);
        a(str, contentRecord.ar(), com.huawei.openalliance.ad.ppskit.constant.aw.hq);
    }

    public boolean b(XRInfo xRInfo, String str) {
        if (xRInfo == null) {
            return false;
        }
        return a(xRInfo.h(), str);
    }

    public boolean b(ContentRecord contentRecord, long j, byte[] bArr, int i10) {
        String str;
        te teVar;
        ContentRecord contentRecord2;
        long j10;
        String str2;
        lw.b(f17786i, "downloadOneArContent, isPreLoad: %s", Boolean.valueOf(this.f17790d));
        contentRecord.a(bArr);
        contentRecord.p(com.huawei.openalliance.ad.ppskit.utils.f.a(i10));
        List<XRInfo> listAx = this.f17790d ? contentRecord.ax() : contentRecord.d() != null ? contentRecord.d().C() : null;
        if (!com.huawei.openalliance.ad.ppskit.utils.br.a(listAx)) {
            for (XRInfo xRInfo : listAx) {
                if (b(xRInfo, contentRecord.ac())) {
                    if (xRInfo.a() != null) {
                        String strE = de.e(xRInfo.b());
                        if (de.a(strE) || com.huawei.openalliance.ad.ppskit.constant.z.a(strE)) {
                            if (this.f17790d || !a(xRInfo.a())) {
                                String strC = xRInfo.a().c();
                                if (de.i(strC)) {
                                    if (TextUtils.isEmpty(a(strC, contentRecord, xRInfo))) {
                                        str = "ar not ready";
                                    } else {
                                        str2 = "ar model file is ready";
                                    }
                                }
                            } else {
                                str2 = "ar model file not need download";
                            }
                            lw.b(f17786i, str2);
                        } else {
                            this.f17793g.c(contentRecord.ac(), contentRecord, "3");
                        }
                    }
                    if (xRInfo.e() == null) {
                        teVar = this;
                        contentRecord2 = contentRecord;
                        j10 = j;
                    } else if (this.f17790d || !a(xRInfo.e(), true)) {
                        teVar = this;
                        contentRecord2 = contentRecord;
                        j10 = j;
                        lw.b(f17786i, TextUtils.isEmpty(teVar.a(xRInfo.e(), contentRecord2, j10, false)) ? "thumbnail not ready" : "thumbnail is ready");
                    } else {
                        lw.b(f17786i, "thumbnail not need download");
                        teVar = this;
                        contentRecord2 = contentRecord;
                        j10 = j;
                    }
                    if (xRInfo.d() != null) {
                        lw.b(f17786i, (teVar.f17790d || !a(xRInfo.d(), false)) ? TextUtils.isEmpty(teVar.a(xRInfo.d(), contentRecord2, j10, true)) ? "bg not ready" : "bg is ready" : "bg not need download");
                    }
                    contentRecord = contentRecord2;
                    j = j10;
                } else {
                    str = "downloadOneArContent, content should be downloaded in wifi";
                }
            }
            return true;
        }
        str = "xRInfos is empty";
        lw.b(f17786i, str);
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public boolean b(String str, String str2, String str3) {
        return a(str, str2, str3, c(str, str2, str3));
    }

    @Override // com.huawei.openalliance.ad.ppskit.vd
    public void c(long j) {
        Iterator<ContentRecord> it = this.f17791e.c(j).iterator();
        while (it.hasNext()) {
            a(it.next(), "deleteExpireAndInvalidInsreContents");
        }
    }
}
