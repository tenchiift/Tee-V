package com.huawei.hms.ads.consent.bean;

import a0.a;
import android.text.TextUtils;
import com.huawei.hms.ads.annotation.AllApi;

/* JADX INFO: loaded from: classes3.dex */
public class AdProvider {

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private String f12709id = "";
    private String name = "";
    private String serviceArea = "";
    private String privacyPolicyUrl = "";

    @AllApi
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            AdProvider adProvider = (AdProvider) obj;
            if (this.f12709id.equals(adProvider.f12709id) && this.name.equals(adProvider.name) && this.serviceArea.equals(adProvider.serviceArea) && this.privacyPolicyUrl.equals(adProvider.privacyPolicyUrl)) {
                return true;
            }
        }
        return false;
    }

    @AllApi
    public String getId() {
        return this.f12709id;
    }

    @AllApi
    public String getName() {
        return this.name;
    }

    @AllApi
    public String getPrivacyPolicyUrl() {
        return this.privacyPolicyUrl;
    }

    @AllApi
    public String getServiceArea() {
        return this.serviceArea;
    }

    @AllApi
    public int hashCode() {
        return this.privacyPolicyUrl.hashCode() + a.a(a.a(this.f12709id.hashCode() * 31, 31, this.name), 31, this.serviceArea);
    }

    @AllApi
    public void setId(String str) {
        this.f12709id = str;
    }

    @AllApi
    public void setName(String str) {
        this.name = str;
    }

    @AllApi
    public void setPrivacyPolicyUrl(String str) {
        this.privacyPolicyUrl = str;
    }

    @AllApi
    public void setServiceArea(String str) {
        this.serviceArea = str;
    }

    @AllApi
    public boolean valid() {
        return (TextUtils.isEmpty(this.f12709id) || TextUtils.isEmpty(this.name) || TextUtils.isEmpty(this.privacyPolicyUrl)) ? false : true;
    }

    @AllApi
    public boolean validPart() {
        return (TextUtils.isEmpty(this.f12709id) || TextUtils.isEmpty(this.name)) ? false : true;
    }
}
