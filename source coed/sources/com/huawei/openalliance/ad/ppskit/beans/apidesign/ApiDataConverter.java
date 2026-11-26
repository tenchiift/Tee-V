package com.huawei.openalliance.ad.ppskit.beans.apidesign;

import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.InstallConfig;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Monitor;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ParamFromServer;
import com.huawei.openalliance.ad.ppskit.beans.metadata.VideoInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ApiDataConverter {
    public static AdSource a(ApiAdSourceInfo apiAdSourceInfo) {
        if (apiAdSourceInfo == null) {
            return null;
        }
        AdSource adSource = new AdSource();
        adSource.a(apiAdSourceInfo.b());
        adSource.b(apiAdSourceInfo.a());
        adSource.a(apiAdSourceInfo.c());
        return adSource;
    }

    public static ApkInfo a(ApiApkInfo apiApkInfo) {
        if (apiApkInfo == null) {
            return null;
        }
        ApkInfo apkInfo = new ApkInfo();
        apkInfo.d(apiApkInfo.a());
        apkInfo.b(apiApkInfo.b());
        apkInfo.a(apiApkInfo.c().longValue());
        apkInfo.g(apiApkInfo.d());
        apkInfo.a(apiApkInfo.e());
        apkInfo.i(apiApkInfo.f());
        apkInfo.j(apiApkInfo.g());
        InstallConfig installConfigA = a(apiApkInfo.h());
        if (installConfigA != null) {
            apkInfo.a(installConfigA);
        }
        apkInfo.k(apiApkInfo.i());
        apkInfo.l(apiApkInfo.j());
        apkInfo.c(apiApkInfo.k());
        apkInfo.w(apiApkInfo.l());
        apkInfo.n(apiApkInfo.m());
        apkInfo.b(apiApkInfo.n());
        apkInfo.p(apiApkInfo.o());
        apkInfo.o(apiApkInfo.p());
        apkInfo.c(apiApkInfo.q());
        apkInfo.d(apiApkInfo.r());
        apkInfo.a(apiApkInfo.s());
        apkInfo.e(apiApkInfo.t());
        apkInfo.m(apiApkInfo.u());
        apkInfo.a(Integer.valueOf(apiApkInfo.v()));
        apkInfo.s(apiApkInfo.w());
        apkInfo.t(apiApkInfo.x());
        apkInfo.q(apiApkInfo.y());
        apkInfo.r(apiApkInfo.z());
        apkInfo.y(apiApkInfo.A());
        apkInfo.z(apiApkInfo.B());
        Integer numC = apiApkInfo.C();
        if (numC != null) {
            apkInfo.f(numC.intValue());
        }
        apkInfo.u(apiApkInfo.D());
        apkInfo.v(apiApkInfo.E());
        Integer numF = apiApkInfo.F();
        apkInfo.g(numF != null ? numF.intValue() : 1);
        apkInfo.e(apiApkInfo.G());
        apkInfo.f(apiApkInfo.H());
        return apkInfo;
    }

    public static ImageInfo a(ApiImageInfo apiImageInfo) {
        if (apiImageInfo == null) {
            return null;
        }
        ImageInfo imageInfo = new ImageInfo();
        imageInfo.c(apiImageInfo.a());
        imageInfo.a(apiImageInfo.b());
        imageInfo.b(apiImageInfo.c());
        imageInfo.a(apiImageInfo.d());
        imageInfo.d(apiImageInfo.e());
        return imageInfo;
    }

    public static InstallConfig a(ApiInstallConfig apiInstallConfig) {
        if (apiInstallConfig == null) {
            return null;
        }
        InstallConfig installConfig = new InstallConfig();
        installConfig.a(apiInstallConfig.a());
        installConfig.b(apiInstallConfig.b());
        return installConfig;
    }

    public static MetaData a(ApiMetaData apiMetaData) {
        if (apiMetaData == null) {
            return null;
        }
        MetaData metaData = new MetaData();
        metaData.d(apiMetaData.a());
        ArrayList arrayList = new ArrayList();
        List<ApiImageInfo> listB = apiMetaData.b();
        if (!br.a(listB)) {
            Iterator<ApiImageInfo> it = listB.iterator();
            while (it.hasNext()) {
                arrayList.add(a(it.next()));
            }
        }
        if (!br.a(arrayList)) {
            metaData.b(arrayList);
        }
        VideoInfo videoInfoA = a(apiMetaData.c());
        if (videoInfoA != null) {
            metaData.a(videoInfoA);
        }
        ApkInfo apkInfoA = a(apiMetaData.d());
        if (apkInfoA != null) {
            metaData.a(apkInfoA);
        }
        ArrayList arrayList2 = new ArrayList();
        List<ApiAdSourceInfo> listH = apiMetaData.h();
        if (!br.a(listH)) {
            Iterator<ApiAdSourceInfo> it2 = listH.iterator();
            while (it2.hasNext()) {
                arrayList2.add(a(it2.next()));
            }
        }
        if (!br.a(arrayList2)) {
            metaData.g(arrayList2);
        }
        metaData.m(apiMetaData.e());
        metaData.o(apiMetaData.f());
        metaData.h(apiMetaData.g());
        metaData.p(apiMetaData.i());
        return metaData;
    }

    public static Monitor a(ApiMonitor apiMonitor) {
        if (apiMonitor == null) {
            return null;
        }
        Monitor monitor = new Monitor();
        monitor.a(apiMonitor.a());
        monitor.a(apiMonitor.b());
        monitor.a(apiMonitor.c());
        return monitor;
    }

    public static VideoInfo a(ApiVideoInfo apiVideoInfo) {
        if (apiVideoInfo == null) {
            return null;
        }
        VideoInfo videoInfo = new VideoInfo();
        videoInfo.a(apiVideoInfo.a());
        videoInfo.a(apiVideoInfo.b());
        videoInfo.b(apiVideoInfo.c());
        videoInfo.c(apiVideoInfo.d());
        videoInfo.d(apiVideoInfo.e());
        videoInfo.c(apiVideoInfo.f());
        videoInfo.e(apiVideoInfo.g());
        videoInfo.d(apiVideoInfo.h());
        videoInfo.e(apiVideoInfo.i());
        videoInfo.a(Integer.valueOf(apiVideoInfo.j()));
        videoInfo.b(Integer.valueOf(apiVideoInfo.k()));
        videoInfo.a(apiVideoInfo.l());
        return videoInfo;
    }

    public static ContentRecord a(ApiAdData apiAdData) {
        int iF;
        if (apiAdData == null) {
            return null;
        }
        ContentRecord contentRecord = new ContentRecord();
        contentRecord.e(apiAdData.a());
        contentRecord.C(apiAdData.b());
        contentRecord.a(apiAdData.c());
        contentRecord.j(apiAdData.d());
        contentRecord.d(apiAdData.e());
        contentRecord.b(apiAdData.f().longValue());
        ParamFromServer paramFromServerG = apiAdData.g();
        if (paramFromServerG != null) {
            contentRecord.k(bq.b(paramFromServerG));
        }
        MetaData metaDataA = a(apiAdData.h());
        if (metaDataA != null) {
            contentRecord.b(bq.b(metaDataA));
            contentRecord.l(metaDataA.l());
            contentRecord.j(metaDataA.f());
            contentRecord.f(metaDataA.t());
            VideoInfo videoInfoB = metaDataA.b();
            if (videoInfoB != null) {
                Float fN = videoInfoB.n();
                if (fN != null) {
                    iF = (int) ((720 * 1.0f) / fN.floatValue());
                    contentRecord.e(720);
                    contentRecord.f(iF);
                }
            } else {
                List<ImageInfo> listM = metaDataA.m();
                if (listM != null && listM.size() > 0) {
                    ImageInfo imageInfo = listM.get(0);
                    contentRecord.i(imageInfo.c());
                    contentRecord.e(imageInfo.e());
                    iF = imageInfo.f();
                    contentRecord.f(iF);
                }
            }
            contentRecord.v(metaDataA.z());
            contentRecord.w(metaDataA.B());
            contentRecord.h(metaDataA.C());
        }
        ArrayList arrayList = new ArrayList();
        List<ApiMonitor> listJ = apiAdData.j();
        if (!br.a(listJ)) {
            Iterator<ApiMonitor> it = listJ.iterator();
            while (it.hasNext()) {
                arrayList.add(a(it.next()));
            }
        }
        if (!br.a(arrayList)) {
            contentRecord.d(arrayList);
        }
        contentRecord.f(apiAdData.i());
        contentRecord.k(apiAdData.k());
        contentRecord.q(apiAdData.l());
        contentRecord.r(apiAdData.m());
        contentRecord.s(apiAdData.n());
        contentRecord.u(apiAdData.o());
        contentRecord.e(apiAdData.p().longValue());
        contentRecord.x(apiAdData.q());
        contentRecord.U(apiAdData.s());
        contentRecord.T(apiAdData.r());
        return contentRecord;
    }
}
