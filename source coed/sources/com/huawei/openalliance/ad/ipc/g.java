package com.huawei.openalliance.ad.ipc;

import android.content.ComponentName;
import android.content.Context;
import android.os.IBinder;
import android.os.RemoteException;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.utils.bf;
import com.huawei.openalliance.ad.utils.w;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class g extends c<f> {
    private static final String B = "com.huawei.android.hms.ppskit.PpsCoreService";
    private static final String C = "Decouple.PPSApiServiceManager";
    private static final byte[] D = new byte[0];
    private static g F = null;
    private static final String S = "AidlConnectMonitorMethod";
    private static final String Z = "com.huawei.android.hms.ppskit.PPS_API_SERVICE";
    private long L;

    public static class a<T> extends c.a<f> {
        private String Code;
        private RemoteCallResultCallback<T> I;
        private String V;
        private Class<T> Z;

        public a(String str, String str2, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
            this.Code = str;
            this.V = str2;
            this.I = remoteCallResultCallback;
            this.Z = cls;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void Code(final RemoteCallResultCallback remoteCallResultCallback, final String str, final CallResult callResult) {
            if (callResult != null) {
                ex.V(g.C, "call %s code: %s msg: %s", str, Integer.valueOf(callResult.getCode()), callResult.getMsg());
            }
            if (remoteCallResultCallback != null) {
                com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.ipc.g.a.2
                    @Override // java.lang.Runnable
                    public void run() {
                        remoteCallResultCallback.onRemoteCallResult(str, callResult);
                    }
                });
            }
        }

        private void V(String str) {
            ex.I(g.C, str);
            CallResult callResult = new CallResult();
            callResult.setCode(-1);
            callResult.setMsg(str);
            Code(this.I, this.Code, callResult);
        }

        @Override // com.huawei.openalliance.ad.ipc.c.a
        public void Code(f fVar) {
            String strConcat;
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("sdk_version", "13.4.66.300");
                jSONObject.put("content", this.V);
                fVar.Code(this.Code, jSONObject.toString(), new e.a() { // from class: com.huawei.openalliance.ad.ipc.g.a.1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // com.huawei.openalliance.ad.ipc.e
                    public void Code(String str, int i10, String str2) {
                        String strConcat2;
                        if (ex.Code()) {
                            ex.Code(g.C, "call: %s code: %s result: %s", str, Integer.valueOf(i10), bf.Code(str2));
                        }
                        CallResult callResult = new CallResult();
                        callResult.setCode(i10);
                        try {
                            if (i10 == 200) {
                                callResult.setData(i.Code(str2, a.this.Z));
                            } else {
                                callResult.setMsg(str2);
                            }
                        } catch (IllegalArgumentException e10) {
                            e = e10;
                            strConcat2 = "onCallResult IllegalArgumentException";
                            ex.I(g.C, strConcat2);
                            callResult.setCode(-1);
                            callResult.setMsg(e.getMessage());
                        } catch (Throwable th2) {
                            e = th2;
                            strConcat2 = "onCallResult ".concat(e.getClass().getSimpleName());
                            ex.I(g.C, strConcat2);
                            callResult.setCode(-1);
                            callResult.setMsg(e.getMessage());
                        }
                        a aVar = a.this;
                        aVar.Code(aVar.I, str, callResult);
                    }
                });
            } catch (RemoteException unused) {
                strConcat = "remote call RemoteException";
                V(strConcat);
            } catch (Throwable th2) {
                strConcat = "remote call ".concat(th2.getClass().getSimpleName());
                V(strConcat);
            }
        }

        @Override // com.huawei.openalliance.ad.ipc.c.a
        public void Code(String str) {
            V("onServiceCallFailed");
        }
    }

    public g(Context context) {
        super(context);
    }

    public static g V(Context context) {
        g gVar;
        synchronized (D) {
            try {
                if (F == null) {
                    F = new g(context);
                }
                gVar = F;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return gVar;
    }

    @Override // com.huawei.openalliance.ad.ipc.c
    public void B() {
        this.L = System.currentTimeMillis();
    }

    @Override // com.huawei.openalliance.ad.ipc.c
    public void Code(ComponentName componentName) {
        long jCurrentTimeMillis = System.currentTimeMillis() - this.L;
        w.V(componentName.getPackageName());
        Code("AidlConnectMonitorMethod", String.valueOf(jCurrentTimeMillis), null, null);
    }

    public <T> void Code(String str, String str2, RemoteCallResultCallback<T> remoteCallResultCallback, Class<T> cls) {
        ex.V(V(), "call remote method: " + str);
        if (ex.Code()) {
            ex.Code(V(), "paramContent: %s", bf.Code(str2));
        }
        Code(new a(str, str2, remoteCallResultCallback, cls), 3000L);
    }

    @Override // com.huawei.openalliance.ad.ipc.c
    public String F() {
        return "com.huawei.android.hms.ppskit.PpsCoreService";
    }

    @Override // com.huawei.openalliance.ad.ipc.c
    public String I() {
        return Z;
    }

    @Override // com.huawei.openalliance.ad.ipc.c
    /* JADX INFO: renamed from: V, reason: merged with bridge method [inline-methods] */
    public f Code(IBinder iBinder) {
        return f.a.Code(iBinder);
    }

    @Override // com.huawei.openalliance.ad.ipc.c
    public String V() {
        return C;
    }

    @Override // com.huawei.openalliance.ad.ipc.c
    public String Z() {
        return w.Z(this.V);
    }
}
