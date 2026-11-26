package com.unity3d.ads.core.data.datasource;

import cd.d;
import gatewayprotocol.v1.DynamicDeviceInfoOuterClass;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface DynamicDeviceInfoDataSource {
    DynamicDeviceInfoOuterClass.DynamicDeviceInfo fetch();

    String getConnectionTypeStr();

    int getCurrentUiTheme();

    List<String> getLocaleList();

    String getOrientation();

    int getRingerMode();

    d<VolumeSettingsChange> getVolumeSettingsChange();

    boolean hasInternet();
}
