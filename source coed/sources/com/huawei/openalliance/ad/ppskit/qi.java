package com.huawei.openalliance.ad.ppskit;

import android.media.AudioManager;

/* JADX INFO: loaded from: classes3.dex */
public class qi {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final float f17382a = 1.0E-8f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17383b = "VolumeStrategy";

    public static float a(AudioManager audioManager, boolean z10) {
        if (audioManager != null) {
            float streamMaxVolume = audioManager.getStreamMaxVolume(3);
            int streamVolume = audioManager.getStreamVolume(1);
            int streamVolume2 = audioManager.getStreamVolume(3);
            if (streamVolume != 0 && !z10 && streamMaxVolume > 1.0E-8f) {
                return streamVolume2 / streamMaxVolume;
            }
        }
        return 0.0f;
    }
}
