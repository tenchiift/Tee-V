package com.huawei.hms.ads;

/* JADX INFO: loaded from: classes3.dex */
public enum jp {
    BACK("back"),
    FORWARD("forward"),
    SAVE_PAGE("savePage"),
    REFRESH("refresh"),
    ADD_TO("addTo"),
    FIND_IN_PAGE("findInPage"),
    TRANSLATE("translate"),
    OPEN_IN_BROWSER("openInBrowser"),
    NONE("none");

    private String L;

    jp(String str) {
        this.L = str;
    }

    public String Code() {
        return this.L;
    }
}
