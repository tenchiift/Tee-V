package com.huawei.openalliance.ad.ppskit.db.bean;

import android.content.ContentValues;
import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.e;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.k;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AdSampleRecord extends SampleRecord {

    @e
    private MetaData metaData;

    public static class MetaData {
        private String appPkgName;
        private String clickSuccessDestination;
        private String clientAdRequestId;
        private List<String> closeReason;
        private String contentId;
        private String countryCode;
        private String description;
        private String encryptL;
        private String encryptP;
        private String impSource;
        private String isHarmony;
        private Integer limitAdTracking;
        private Integer maxShowRatio;
        private Integer nonPersonalizedAd;
        private Integer orientation;
        private Integer parentCtrlUser;
        private String promotedAppPkg;
        private Integer screenX;
        private Integer screenY;
        private String showId;
        private Long showTimeDuration;
        private String title;
        private Long videoDuration;
        private Integer videoPlayEndProgress;
        private Long videoPlayEndTime;
        private Integer videoPlayStartProgress;
        private Long videoPlayStartTime;
        private int adType = -1;
        private int creativeType = 2;
        private int deviceType = 4;

        public Integer A() {
            return this.maxShowRatio;
        }

        public String B() {
            return this.impSource;
        }

        public String C() {
            return this.encryptP;
        }

        public String D() {
            return this.promotedAppPkg;
        }

        public int a() {
            return this.adType;
        }

        public void a(int i10) {
            this.adType = i10;
        }

        public void a(Integer num) {
            this.screenX = num;
        }

        public void a(Long l10) {
            this.videoDuration = l10;
        }

        public void a(String str) {
            this.clientAdRequestId = str;
        }

        public void a(List<String> list) {
            this.closeReason = list;
        }

        public String b() {
            return this.clientAdRequestId;
        }

        public void b(int i10) {
            this.creativeType = i10;
        }

        public void b(Integer num) {
            this.screenY = num;
        }

        public void b(Long l10) {
            this.videoPlayStartTime = l10;
        }

        public void b(String str) {
            this.contentId = str;
        }

        public String c() {
            return this.contentId;
        }

        public void c(int i10) {
            this.deviceType = i10;
        }

        public void c(Integer num) {
            this.orientation = num;
        }

        public void c(Long l10) {
            this.videoPlayEndTime = l10;
        }

        public void c(String str) {
            this.appPkgName = str;
        }

        public String d() {
            return this.appPkgName;
        }

        public void d(Integer num) {
            this.videoPlayStartProgress = num;
        }

        public void d(Long l10) {
            this.showTimeDuration = l10;
        }

        public void d(String str) {
            this.title = str;
        }

        public int e() {
            return this.creativeType;
        }

        public void e(Integer num) {
            this.videoPlayEndProgress = num;
        }

        public void e(String str) {
            this.description = str;
        }

        public String f() {
            return this.title;
        }

        public void f(Integer num) {
            this.parentCtrlUser = num;
        }

        public void f(String str) {
            this.clickSuccessDestination = str;
        }

        public String g() {
            return this.description;
        }

        public void g(Integer num) {
            this.limitAdTracking = num;
        }

        public void g(String str) {
            this.encryptL = str;
        }

        public Integer h() {
            return this.screenX;
        }

        public void h(Integer num) {
            this.nonPersonalizedAd = num;
        }

        public void h(String str) {
            this.isHarmony = str;
        }

        public Integer i() {
            return this.screenY;
        }

        public void i(Integer num) {
            this.maxShowRatio = num;
        }

        public void i(String str) {
            this.countryCode = str;
        }

        public Integer j() {
            return this.orientation;
        }

        public void j(String str) {
            this.showId = str;
        }

        public List<String> k() {
            return this.closeReason;
        }

        public void k(String str) {
            this.impSource = str;
        }

        public Long l() {
            return this.videoDuration;
        }

        public void l(String str) {
            this.encryptP = str;
        }

        public Long m() {
            return this.videoPlayStartTime;
        }

        public void m(String str) {
            this.promotedAppPkg = str;
        }

        public Long n() {
            return this.videoPlayEndTime;
        }

        public Integer o() {
            return this.videoPlayStartProgress;
        }

        public Integer p() {
            return this.videoPlayEndProgress;
        }

        public String q() {
            return this.clickSuccessDestination;
        }

        public String r() {
            return this.encryptL;
        }

        public Integer s() {
            return this.parentCtrlUser;
        }

        public Integer t() {
            return this.limitAdTracking;
        }

        public Integer u() {
            return this.nonPersonalizedAd;
        }

        public String v() {
            return this.isHarmony;
        }

        public String w() {
            return this.countryCode;
        }

        public String x() {
            return this.showId;
        }

        public int y() {
            return this.deviceType;
        }

        public Long z() {
            return this.showTimeDuration;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.db.bean.a
    public ContentValues a(Context context) {
        b(d() ? k.a(aw.jj, bq.b(this.metaData)) : bq.b(this.metaData));
        return super.a(context);
    }

    public MetaData a() {
        MetaData metaData = this.metaData;
        if (metaData != null) {
            return metaData;
        }
        if (!TextUtils.isEmpty(f())) {
            this.metaData = (MetaData) bq.b(d() ? k.b(aw.jj, f()) : f(), MetaData.class, new Class[0]);
        }
        MetaData metaData2 = this.metaData;
        return metaData2 == null ? new MetaData() : metaData2;
    }

    public void a(MetaData metaData) {
        this.metaData = metaData;
    }
}
