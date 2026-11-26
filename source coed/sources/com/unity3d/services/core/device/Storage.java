package com.unity3d.services.core.device;

import cc.r;
import cd.g0;
import cd.t0;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.misc.JsonStorage;
import com.unity3d.services.core.misc.Utilities;
import com.unity3d.services.core.webview.WebViewApp;
import com.unity3d.services.core.webview.WebViewEventCategory;
import dc.m;
import dc.s;
import dc.u;
import java.io.File;
import java.io.FileNotFoundException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.g;
import org.json.JSONObject;
import pc.l;
import xc.a;

/* JADX INFO: loaded from: classes3.dex */
public class Storage extends JsonStorage {
    public static final Companion Companion = new Companion(null);
    private static final g0<List<l<StorageEventInfo, r>>> onStorageEventCallbacks = t0.a(u.f21755a);
    private final String _targetFileName;
    private final StorageManager.StorageType type;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        public final void addStorageEventCallback(l<? super StorageEventInfo, r> lVar) {
            Object value;
            g0 g0Var = Storage.onStorageEventCallbacks;
            do {
                value = g0Var.getValue();
            } while (!g0Var.f(value, s.m0((List) value, lVar)));
        }

        public final void removeStorageEventCallback(l<? super StorageEventInfo, r> lVar) {
            Object value;
            ArrayList arrayList;
            g0 g0Var = Storage.onStorageEventCallbacks;
            do {
                value = g0Var.getValue();
                List list = (List) value;
                arrayList = new ArrayList(m.O(list));
                boolean z10 = false;
                for (Object obj : list) {
                    boolean z11 = true;
                    if (!z10 && kotlin.jvm.internal.l.a(obj, lVar)) {
                        z10 = true;
                        z11 = false;
                    }
                    if (z11) {
                        arrayList.add(obj);
                    }
                }
            } while (!g0Var.f(value, arrayList));
        }
    }

    public Storage(String str, StorageManager.StorageType storageType) {
        this._targetFileName = str;
        this.type = storageType;
    }

    public synchronized boolean clearStorage() {
        clearData();
        return new File(this._targetFileName).delete();
    }

    public final StorageManager.StorageType getType() {
        return this.type;
    }

    public final synchronized boolean initStorage() {
        readStorage();
        super.initData();
        return true;
    }

    public synchronized boolean readStorage() {
        try {
            boolean z10 = true;
            try {
                try {
                    byte[] fileBytes = Utilities.readFileBytes(new File(this._targetFileName));
                    if (fileBytes == null) {
                        return false;
                    }
                    setData(new JSONObject(new String(fileBytes, a.f36811b)));
                } catch (FileNotFoundException e10) {
                    DeviceLog.debug("Storage JSON file not found in local cache:", e10);
                    z10 = false;
                }
            } catch (Exception e11) {
                DeviceLog.debug("Failed to read storage JSON file:", e11);
                z10 = false;
            }
            return z10;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized void sendEvent(StorageEvent storageEvent, Object obj) {
        List list = (List) onStorageEventCallbacks.getValue();
        if (list.isEmpty()) {
            if (!(WebViewApp.getCurrentApp() != null ? WebViewApp.getCurrentApp().sendEvent(WebViewEventCategory.STORAGE, storageEvent, this.type.name(), obj) : false)) {
                DeviceLog.debug("Couldn't send storage event to WebApp");
            }
        } else {
            StorageEventInfo storageEventInfo = new StorageEventInfo(storageEvent, this.type, obj);
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ((l) it.next()).invoke(storageEventInfo);
            }
        }
    }

    public final synchronized boolean storageFileExists() {
        return new File(this._targetFileName).exists();
    }

    public synchronized boolean writeStorage() {
        File file = new File(this._targetFileName);
        if (getData() == null) {
            return false;
        }
        return Utilities.writeFile(file, getData().toString());
    }
}
