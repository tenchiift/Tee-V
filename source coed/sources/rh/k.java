package rh;

import ah.r4;
import ah.s4;
import ah.y0;
import android.content.Context;
import android.view.GestureDetector;
import com.huawei.openalliance.ad.ppskit.constant.cz;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import kg.e3;
import kg.g3;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f32219a;

    static {
        boolean z10 = m1.f35931a;
        f32219a = m1.m(100);
    }

    public static GestureDetector a(Context context, pc.a aVar, pc.l lVar, pc.a aVar2, y0 y0Var, r4 r4Var, s4 s4Var, int i10) {
        if ((i10 & 16) != 0) {
            y0Var = null;
        }
        if ((i10 & 32) != 0) {
            r4Var = null;
        }
        return new GestureDetector(context, new j(y0Var, aVar, r4Var, lVar, aVar2, (i10 & 64) != 0 ? null : s4Var));
    }

    /* JADX WARN: Code duplicated, block: B:55:0x0095  */
    public static e3 b(String str) {
        g3 g3Var;
        int iHashCode = str.hashCode();
        if (iHashCode != 98) {
            if (iHashCode != 99) {
                if (iHashCode != 108) {
                    if (iHashCode != 114) {
                        if (iHashCode != 116) {
                            if (iHashCode != 3146) {
                                if (iHashCode != 3152) {
                                    if (iHashCode != 3704) {
                                        if (iHashCode == 3710 && str.equals(cz.f14672a)) {
                                            g3Var = g3.B0;
                                        } else {
                                            g3Var = null;
                                        }
                                    } else if (str.equals("tl")) {
                                        g3Var = g3.f26784z0;
                                    } else {
                                        g3Var = null;
                                    }
                                } else if (str.equals("br")) {
                                    g3Var = g3.H0;
                                } else {
                                    g3Var = null;
                                }
                            } else if (str.equals("bl")) {
                                g3Var = g3.F0;
                            } else {
                                g3Var = null;
                            }
                        } else if (str.equals("t")) {
                            g3Var = g3.A0;
                        } else {
                            g3Var = null;
                        }
                    } else if (str.equals(AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ)) {
                        g3Var = g3.E0;
                    } else {
                        g3Var = null;
                    }
                } else if (str.equals("l")) {
                    g3Var = g3.C0;
                } else {
                    g3Var = null;
                }
            } else if (str.equals("c")) {
                g3Var = g3.D0;
            } else {
                g3Var = null;
            }
        } else if (str.equals("b")) {
            g3Var = g3.G0;
        } else {
            g3Var = null;
        }
        if (g3Var != null) {
            return g3Var.u();
        }
        return null;
    }

    public static String c(Float f10, Float f11, int i10, int i11) {
        int iIntValue = f10.intValue();
        int i12 = f32219a;
        if (iIntValue >= 0 && iIntValue <= i12) {
            int iIntValue2 = f11.intValue();
            if (iIntValue2 < 0 || iIntValue2 > i12) {
                return dc.s.U(uc.j.s(i11, i11 - i12), Integer.valueOf(iIntValue2)) ? "bl" : "l";
            }
            return "tl";
        }
        if (dc.s.U(uc.j.s(i10, i10 - i12), Integer.valueOf(iIntValue))) {
            int iIntValue3 = f11.intValue();
            if (iIntValue3 < 0 || iIntValue3 > i12) {
                return dc.s.U(uc.j.s(i11, i11 - i12), Integer.valueOf(iIntValue3)) ? "br" : AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ;
            }
            return cz.f14672a;
        }
        int iIntValue4 = f11.intValue();
        if (iIntValue4 < 0 || iIntValue4 > i12) {
            return dc.s.U(uc.j.s(i11, i11 - i12), Integer.valueOf(iIntValue4)) ? "b" : "c";
        }
        return "t";
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0031  */
    public static e3 d(String str, boolean z10, boolean z11) {
        g3 g3Var;
        int iHashCode = str.hashCode();
        if (iHashCode != 98) {
            if (iHashCode != 99) {
                if (iHashCode != 108) {
                    if (iHashCode != 114) {
                        if (iHashCode == 116 && str.equals("t") && z10) {
                            g3Var = z11 ? g3.H3 : g3.I3;
                        } else {
                            g3Var = null;
                        }
                    } else if (str.equals(AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ) && !z10) {
                        g3Var = z11 ? g3.N3 : g3.O3;
                    } else {
                        g3Var = null;
                    }
                } else if (str.equals("l") && !z10) {
                    g3Var = z11 ? g3.L3 : g3.M3;
                } else {
                    g3Var = null;
                }
            } else if (!str.equals("c")) {
                g3Var = null;
            } else if (z10 && z11) {
                g3Var = g3.F3;
            } else if (z10) {
                g3Var = g3.G3;
            } else {
                g3Var = z11 ? g3.J3 : g3.K3;
            }
        } else if (str.equals("b") && z10) {
            g3Var = z11 ? g3.D3 : g3.E3;
        } else {
            g3Var = null;
        }
        if (g3Var != null) {
            return g3Var.u();
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:43:0x0072  */
    public static e3 e(String str) {
        g3 g3Var;
        int iHashCode = str.hashCode();
        if (iHashCode != 98) {
            if (iHashCode != 99) {
                if (iHashCode != 116) {
                    if (iHashCode != 3146) {
                        if (iHashCode != 3152) {
                            if (iHashCode != 3704) {
                                if (iHashCode == 3710 && str.equals(cz.f14672a)) {
                                    g3Var = g3.S3;
                                } else {
                                    g3Var = null;
                                }
                            } else if (str.equals("tl")) {
                                g3Var = g3.Q3;
                            } else {
                                g3Var = null;
                            }
                        } else if (str.equals("br")) {
                            g3Var = g3.W3;
                        } else {
                            g3Var = null;
                        }
                    } else if (str.equals("bl")) {
                        g3Var = g3.U3;
                    } else {
                        g3Var = null;
                    }
                } else if (str.equals("t")) {
                    g3Var = g3.R3;
                } else {
                    g3Var = null;
                }
            } else if (str.equals("c")) {
                g3Var = g3.T3;
            } else {
                g3Var = null;
            }
        } else if (str.equals("b")) {
            g3Var = g3.V3;
        } else {
            g3Var = null;
        }
        if (g3Var != null) {
            return g3Var.u();
        }
        return null;
    }
}
