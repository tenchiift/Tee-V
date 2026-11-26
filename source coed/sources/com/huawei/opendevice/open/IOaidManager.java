package com.huawei.opendevice.open;

/* JADX INFO: loaded from: classes3.dex */
public interface IOaidManager {
    void disableOaidCollection(boolean z10);

    String getOpenAnonymousID(String str);

    boolean isDisableOaidCollection();

    boolean isLimitTracking(String str);

    String resetAnonymousId(Boolean bool);

    void setResetOaid(boolean z10);
}
