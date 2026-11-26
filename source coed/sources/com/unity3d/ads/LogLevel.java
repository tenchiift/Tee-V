package com.unity3d.ads;

/* JADX INFO: loaded from: classes3.dex */
public enum LogLevel {
    DISABLED(0),
    ERROR(1),
    INFO(2),
    DEBUG(3),
    TRACE(4);

    private final int level;

    LogLevel(int i10) {
        this.level = i10;
    }

    public final int getLevel$unity_ads_defaultRelease() {
        return this.level;
    }
}
