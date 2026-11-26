package com.huawei.openalliance.ad.ppskit.db.bean;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.cw;
import com.huawei.openalliance.ad.ppskit.utils.j;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class EncryptionField<DATA> implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15242a = "EncryptionField";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final long f15243b = 30413300;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Class f15244c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Class f15245d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private DATA f15246e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f15247f;

    public EncryptionField(Class cls) {
        this.f15244c = cls;
    }

    public EncryptionField(Class cls, Class cls2) {
        this.f15244c = cls;
        this.f15245d = cls2;
    }

    public DATA a() {
        return this.f15246e;
    }

    public DATA a(Context context) {
        DATA data;
        try {
            if (this.f15244c == String.class) {
                if (TextUtils.isEmpty((String) this.f15246e)) {
                    data = (DATA) j.c(this.f15247f, cw.c(context));
                    this.f15246e = data;
                }
            } else if (this.f15246e == null) {
                data = (DATA) bq.b(j.c(this.f15247f, cw.c(context)), this.f15244c, this.f15245d);
                this.f15246e = data;
            }
            return this.f15246e;
        } catch (Throwable th2) {
            lw.c(f15242a, "cbcDecrypt failed: %s, reset ", th2.getClass().getSimpleName());
            lw.a(3, th2);
            cw.c();
            return null;
        }
    }

    public DATA a(byte[] bArr) {
        DATA data;
        try {
            if (this.f15244c == String.class) {
                if (TextUtils.isEmpty((String) this.f15246e)) {
                    data = (DATA) j.c(this.f15247f, bArr);
                    this.f15246e = data;
                }
            } else if (this.f15246e == null) {
                data = (DATA) bq.b(j.c(this.f15247f, bArr), this.f15244c, this.f15245d);
                this.f15246e = data;
            }
            return this.f15246e;
        } catch (Throwable th2) {
            lw.c(f15242a, "cbcDecrypt failed: %s, reset ", th2.getClass().getSimpleName());
            lw.a(3, th2);
            cw.c();
            return null;
        }
    }

    public void a(DATA data) {
        this.f15246e = data;
    }

    public void a(String str) {
        this.f15247f = str;
    }

    public String b() {
        return this.f15247f;
    }

    public String b(byte[] bArr) {
        DATA dataA = a(bArr);
        this.f15247f = j.a(dataA instanceof String ? (String) dataA : bq.b(dataA), bArr);
        return this.f15247f;
    }

    public boolean c() {
        DATA data = this.f15246e;
        if (data instanceof String) {
            return !TextUtils.isEmpty((String) data);
        }
        return data != null;
    }

    public boolean d() {
        return !TextUtils.isEmpty(this.f15247f);
    }
}
