package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: loaded from: classes3.dex */
public class ap {
    private static ap B = null;
    private static final String Code = "hiad_sp_properties_cache_sdk";
    private static final String I = "PropertiesCache";
    private static final String V = "cache_data";
    private static final byte[] Z = new byte[0];
    private SharedPreferences C;
    private a F;
    private final byte[] S = new byte[0];

    public static final class a implements Cloneable {

        @com.huawei.openalliance.ad.annotations.b
        String B;

        @com.huawei.openalliance.ad.annotations.b
        Integer C;

        @com.huawei.openalliance.ad.annotations.b
        String Code;

        @com.huawei.openalliance.ad.annotations.b
        String D;

        @com.huawei.openalliance.ad.annotations.b
        String F;

        @com.huawei.openalliance.ad.annotations.b
        String I;

        @com.huawei.openalliance.ad.annotations.b
        String L;

        @com.huawei.openalliance.ad.annotations.b
        Boolean S;

        @com.huawei.openalliance.ad.annotations.b
        Boolean V;

        @com.huawei.openalliance.ad.annotations.b
        Boolean Z;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        @com.huawei.openalliance.ad.annotations.b
        Integer f20348a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        @com.huawei.openalliance.ad.annotations.b
        Integer f20349b;

        @com.huawei.openalliance.ad.annotations.b
        public a() {
        }

        /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
        public a clone() {
            a aVar = new a();
            aVar.Code = this.Code;
            aVar.V = this.V;
            aVar.I = this.I;
            aVar.Z = this.Z;
            aVar.B = this.B;
            aVar.C = this.C;
            aVar.S = this.S;
            aVar.F = this.F;
            aVar.D = this.D;
            aVar.L = this.L;
            aVar.f20348a = this.f20348a;
            aVar.f20349b = this.f20349b;
            return aVar;
        }
    }

    private ap(Context context) {
        this.C = context.getSharedPreferences(Code, 0);
    }

    public static ap Code(Context context) {
        ap apVar;
        synchronized (Z) {
            try {
                if (B == null) {
                    B = new ap(context);
                }
                apVar = B;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return apVar;
    }

    private void Code(a aVar) {
        if (aVar == null) {
            return;
        }
        final a aVarClone = aVar.clone();
        g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.ap.1
            @Override // java.lang.Runnable
            public void run() {
                SharedPreferences.Editor editorEdit = ap.this.C.edit();
                editorEdit.putString(ap.V, aa.V(aVarClone));
                editorEdit.apply();
            }
        });
    }

    private void d() {
        if (this.F == null) {
            a aVar = null;
            String string = this.C.getString(V, null);
            if (string != null && string.length() > 0) {
                aVar = (a) aa.V(string, a.class, new Class[0]);
            }
            if (aVar == null) {
                aVar = new a();
            }
            this.F = aVar;
        }
    }

    public Boolean B() {
        synchronized (this.S) {
            try {
                d();
                Boolean bool = this.F.Z;
                if (bool != null) {
                    return bool;
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void B(boolean z10) {
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar != null) {
                    aVar.L = String.valueOf(z10);
                    Code(this.F);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String C() {
        String str;
        synchronized (this.S) {
            d();
            str = this.F.B;
        }
        return str;
    }

    public void Code() {
        synchronized (this.S) {
            d();
        }
    }

    public void Code(int i10) {
        synchronized (this.S) {
            d();
            this.F.C = Integer.valueOf(i10);
            Code(this.F);
        }
    }

    public void Code(Boolean bool) {
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar != null) {
                    aVar.S = bool;
                    Code(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(Integer num) {
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar != null) {
                    aVar.f20348a = num;
                    Code(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(String str) {
        synchronized (this.S) {
            d();
            a aVar = this.F;
            aVar.I = str;
            Code(aVar);
        }
    }

    public void Code(boolean z10) {
        synchronized (this.S) {
            d();
            this.F.V = Boolean.valueOf(z10);
            Code(this.F);
        }
    }

    public String D() {
        String str;
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                str = aVar == null ? "" : aVar.F;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    public Boolean F() {
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar == null) {
                    return null;
                }
                return aVar.S;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String I() {
        synchronized (this.S) {
            try {
                d();
                String str = this.F.I;
                if (str != null) {
                    return str;
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void I(String str) {
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar != null) {
                    aVar.F = str;
                    Code(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void I(boolean z10) {
        synchronized (this.S) {
            d();
            this.F.Z = Boolean.valueOf(z10);
            Code(this.F);
        }
    }

    public String L() {
        String str;
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar == null || (str = aVar.D) == null) {
                    return null;
                }
                return str;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Integer S() {
        synchronized (this.S) {
            try {
                d();
                Integer num = this.F.C;
                if (num != null) {
                    return num;
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void V(Integer num) {
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar != null) {
                    aVar.f20349b = num;
                    Code(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void V(String str) {
        synchronized (this.S) {
            d();
            a aVar = this.F;
            aVar.B = str;
            Code(aVar);
        }
    }

    public void V(boolean z10) {
        synchronized (this.S) {
            d();
            this.F.Code = String.valueOf(z10);
            Code(this.F);
        }
    }

    public boolean V() {
        synchronized (this.S) {
            try {
                d();
                Boolean bool = this.F.V;
                if (bool == null) {
                    return false;
                }
                return bool.booleanValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String Z() {
        String str;
        synchronized (this.S) {
            d();
            str = this.F.Code;
        }
        return str;
    }

    public void Z(boolean z10) {
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar != null) {
                    aVar.D = String.valueOf(z10);
                    Code(this.F);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String a() {
        String str;
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar == null || (str = aVar.L) == null) {
                    return null;
                }
                return str;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Integer b() {
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar == null) {
                    return null;
                }
                return aVar.f20348a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Integer c() {
        Integer num;
        synchronized (this.S) {
            try {
                d();
                a aVar = this.F;
                if (aVar == null || (num = aVar.f20349b) == null) {
                    return null;
                }
                return num;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
