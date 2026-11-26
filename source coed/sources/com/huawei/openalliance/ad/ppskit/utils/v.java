package com.huawei.openalliance.ad.ppskit.utils;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothProfile;
import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.BluetoothInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18812a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f18813b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18814c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18815d = 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f18816e = 2;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f18817f = 3;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f18818g = 4;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f18819h = 5;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f18820i = "BluetoothUtils";

    public interface a {
        void a(List<BluetoothInfo> list, int i10);
    }

    private static int a(BluetoothAdapter bluetoothAdapter) {
        if (bluetoothAdapter.getProfileConnectionState(2) == 2) {
            return 2;
        }
        return bluetoothAdapter.getProfileConnectionState(1) == 2 ? 1 : -1;
    }

    public static void a(Context context, final a aVar) {
        final ArrayList arrayList = new ArrayList();
        if (context == null) {
            a(aVar, arrayList, 4);
            return;
        }
        Context applicationContext = context.getApplicationContext();
        if (!cm.a(applicationContext, "android.permission.BLUETOOTH")) {
            lw.b(f18820i, "missing permissions");
            a(aVar, arrayList, 1);
            return;
        }
        final HashMap map = new HashMap();
        try {
            final BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
            if (defaultAdapter != null && defaultAdapter.isEnabled()) {
                Set<BluetoothDevice> bondedDevices = defaultAdapter.getBondedDevices();
                if (br.a(bondedDevices)) {
                    a(aVar, arrayList, 3);
                    return;
                }
                for (BluetoothDevice bluetoothDevice : bondedDevices) {
                    if (bluetoothDevice != null) {
                        BluetoothInfo bluetoothInfo = new BluetoothInfo();
                        bluetoothInfo.a(bluetoothDevice.getName());
                        bluetoothInfo.b(bluetoothDevice.getAddress());
                        arrayList.add(bluetoothInfo);
                        map.put(bluetoothInfo.b(), bluetoothInfo);
                    }
                }
                int iA = a(defaultAdapter);
                lw.b(f18820i, "BluetoothProfile: %s", Integer.valueOf(iA));
                if (iA == -1) {
                    b(aVar, arrayList);
                    return;
                } else {
                    defaultAdapter.getProfileProxy(applicationContext, new BluetoothProfile.ServiceListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.v.1
                        @Override // android.bluetooth.BluetoothProfile.ServiceListener
                        public void onServiceConnected(int i10, BluetoothProfile bluetoothProfile) {
                            BluetoothInfo bluetoothInfo2;
                            try {
                                lw.b(v.f18820i, "onServiceConnected");
                                List<BluetoothDevice> connectedDevices = bluetoothProfile.getConnectedDevices();
                                if (!br.a(connectedDevices)) {
                                    for (BluetoothDevice bluetoothDevice2 : connectedDevices) {
                                        if (bluetoothDevice2 != null) {
                                            String address = bluetoothDevice2.getAddress();
                                            if (!TextUtils.isEmpty(address) && (bluetoothInfo2 = (BluetoothInfo) map.get(address)) != null) {
                                                bluetoothInfo2.a((Integer) 1);
                                            }
                                        }
                                    }
                                }
                            } catch (Throwable th2) {
                                lw.c(v.f18820i, "onServiceConnected exception: %s", th2.getClass().getSimpleName());
                            }
                            defaultAdapter.closeProfileProxy(i10, bluetoothProfile);
                            v.b(aVar, arrayList);
                        }

                        @Override // android.bluetooth.BluetoothProfile.ServiceListener
                        public void onServiceDisconnected(int i10) {
                            lw.b(v.f18820i, "onServiceDisconnected");
                            v.b(aVar, arrayList);
                        }
                    }, iA);
                    return;
                }
            }
            lw.b(f18820i, "bluetooth service is unavailable");
            a(aVar, arrayList, 2);
        } catch (Throwable th2) {
            lw.c(f18820i, "getBondedBluetoothDevices exception: %s", th2.getClass().getSimpleName());
            a(aVar, arrayList, 5);
        }
    }

    private static void a(a aVar, List<BluetoothInfo> list, int i10) {
        if (aVar != null) {
            try {
                Collections.sort(list);
            } catch (Throwable th2) {
                lw.c(f18820i, "sort bluetoothInfos exception: %s", th2.getClass().getSimpleName());
            }
            aVar.a(list, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(a aVar, List<BluetoothInfo> list) {
        a(aVar, list, br.a(list) ? 3 : 0);
    }
}
