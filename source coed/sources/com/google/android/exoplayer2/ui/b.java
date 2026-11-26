package com.google.android.exoplayer2.ui;

import android.content.res.Resources;
import android.text.TextUtils;
import com.google.android.exoplayer2.Format;
import d7.j0;
import d7.s;
import g6.b0;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class b implements k, b0, r6.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f10196a;

    public b(Resources resources) {
        resources.getClass();
        this.f10196a = resources;
    }

    @Override // r6.d
    public int a(long j) {
        return -1;
    }

    @Override // r6.d
    public List b(long j) {
        return (List) this.f10196a;
    }

    @Override // r6.d
    public long d(int i10) {
        return 0L;
    }

    @Override // r6.d
    public int e() {
        return 1;
    }

    @Override // g6.b0
    public long g() {
        long jMin = Long.MAX_VALUE;
        for (b0 b0Var : (b0[]) this.f10196a) {
            long jG = b0Var.g();
            if (jG != Long.MIN_VALUE) {
                jMin = Math.min(jMin, jG);
            }
        }
        if (jMin == Long.MAX_VALUE) {
            return Long.MIN_VALUE;
        }
        return jMin;
    }

    @Override // g6.b0
    public long i() {
        long jMin = Long.MAX_VALUE;
        for (b0 b0Var : (b0[]) this.f10196a) {
            long jI = b0Var.i();
            if (jI != Long.MIN_VALUE) {
                jMin = Math.min(jMin, jI);
            }
        }
        if (jMin == Long.MAX_VALUE) {
            return Long.MIN_VALUE;
        }
        return jMin;
    }

    @Override // g6.b0
    public boolean isLoading() {
        for (b0 b0Var : (b0[]) this.f10196a) {
            if (b0Var.isLoading()) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0028  */
    /* JADX WARN: Code duplicated, block: B:7:0x0020  */
    @Override // com.google.android.exoplayer2.ui.k
    public String j(Format format) {
        String strM;
        String string;
        Resources resources = (Resources) this.f10196a;
        String str = format.f9425l;
        int i10 = format.f9422h;
        int i11 = format.f9437y;
        int i12 = format.f9431r;
        int i13 = format.f9430q;
        String str2 = format.f9423i;
        int iH = s.h(str);
        if (iH == -1) {
            if (s.i(str2) != null) {
                iH = 2;
            } else if (s.a(str2) != null) {
                iH = 1;
            } else if (i13 != -1 || i12 != -1) {
                iH = 2;
            } else if (i11 == -1 && format.f9438z == -1) {
                iH = -1;
            } else {
                iH = 1;
            }
        }
        if (iH == 2) {
            strM = r(p(format), (i13 == -1 || i12 == -1) ? "" : resources.getString(R.string.exo_track_resolution, Integer.valueOf(i13), Integer.valueOf(i12)), i10 != -1 ? resources.getString(R.string.exo_track_bitrate, Float.valueOf(i10 / 1000000.0f)) : "");
        } else if (iH == 1) {
            String strM2 = m(format);
            if (i11 == -1 || i11 < 1) {
                string = "";
            } else if (i11 == 1) {
                string = resources.getString(R.string.exo_track_mono);
            } else if (i11 == 2) {
                string = resources.getString(R.string.exo_track_stereo);
            } else if (i11 == 6 || i11 == 7) {
                string = resources.getString(R.string.exo_track_surround_5_point_1);
            } else {
                string = i11 != 8 ? resources.getString(R.string.exo_track_surround) : resources.getString(R.string.exo_track_surround_7_point_1);
            }
            strM = r(strM2, string, i10 != -1 ? resources.getString(R.string.exo_track_bitrate, Float.valueOf(i10 / 1000000.0f)) : "");
        } else {
            strM = m(format);
        }
        return strM.length() == 0 ? resources.getString(R.string.exo_track_unknown) : strM;
    }

    public String m(Format format) {
        String displayName;
        String str = format.f9417c;
        String str2 = format.f9416b;
        if (TextUtils.isEmpty(str) || "und".equals(str)) {
            displayName = "";
        } else {
            displayName = (j0.f21513a >= 21 ? Locale.forLanguageTag(str) : new Locale(str)).getDisplayName();
        }
        String strR = r(displayName, p(format));
        if (TextUtils.isEmpty(strR)) {
            return TextUtils.isEmpty(str2) ? "" : str2;
        }
        return strR;
    }

    @Override // g6.b0
    public boolean o(long j) {
        boolean zO;
        boolean z10 = false;
        do {
            long jI = i();
            if (jI == Long.MIN_VALUE) {
                return z10;
            }
            zO = false;
            for (b0 b0Var : (b0[]) this.f10196a) {
                long jI2 = b0Var.i();
                boolean z11 = jI2 != Long.MIN_VALUE && jI2 <= j;
                if (jI2 == jI || z11) {
                    zO |= b0Var.o(j);
                }
            }
            z10 |= zO;
        } while (zO);
        return z10;
    }

    public String p(Format format) {
        Resources resources = (Resources) this.f10196a;
        int i10 = format.f9419e;
        int i11 = format.f9419e;
        String string = (i10 & 2) != 0 ? resources.getString(R.string.exo_track_role_alternate) : "";
        if ((i11 & 4) != 0) {
            string = r(string, resources.getString(R.string.exo_track_role_supplementary));
        }
        if ((i11 & 8) != 0) {
            string = r(string, resources.getString(R.string.exo_track_role_commentary));
        }
        return (i11 & 1088) != 0 ? r(string, resources.getString(R.string.exo_track_role_closed_captions)) : string;
    }

    public String r(String... strArr) {
        String string = "";
        for (String str : strArr) {
            if (str.length() > 0) {
                string = TextUtils.isEmpty(string) ? str : ((Resources) this.f10196a).getString(R.string.exo_item_list, string, str);
            }
        }
        return string;
    }

    @Override // g6.b0
    public void t(long j) {
        for (b0 b0Var : (b0[]) this.f10196a) {
            b0Var.t(j);
        }
    }
}
