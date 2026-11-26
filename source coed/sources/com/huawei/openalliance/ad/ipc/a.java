package com.huawei.openalliance.ad.ipc;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.utils.bd;

/* JADX INFO: loaded from: classes3.dex */
public class a {
    private static final int Code = 60000;
    private static final String I = "Monitor";
    private static final String V = "unbindTask";
    private final String B = V + hashCode();
    private int C = 0;
    private Context F;
    private String S;
    private InterfaceC0144a Z;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ipc.a$a, reason: collision with other inner class name */
    public interface InterfaceC0144a {
        void Code();
    }

    public a(Context context, String str, InterfaceC0144a interfaceC0144a) {
        this.F = context.getApplicationContext();
        this.S = str;
        this.Z = interfaceC0144a;
    }

    private int B() {
        return TextUtils.equals("com.huawei.intelligent", this.F.getPackageName()) ? 0 : 60000;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void C() {
        ex.V(Z(), "unbindService");
        try {
            this.Z.Code();
        } catch (Throwable th2) {
            ex.I(I, "unbindService err: %s", th2.getClass().getSimpleName());
        }
    }

    private String Z() {
        return "Monitor_" + this.S;
    }

    public Context Code() {
        return this.F;
    }

    public synchronized void I() {
        try {
            int i10 = this.C - 1;
            this.C = i10;
            if (i10 < 0) {
                this.C = 0;
            }
            ex.Code(Z(), "dec count: %d", Integer.valueOf(this.C));
            if (this.C <= 0) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.ipc.a.1
                    @Override // java.lang.Runnable
                    public void run() {
                        a.this.C();
                    }
                }, this.B, B());
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public synchronized void V() {
        this.C++;
        bd.Code(this.B);
        ex.V(Z(), "inc count: " + this.C);
    }
}
