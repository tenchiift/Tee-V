package vg;

import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.constant.et;

/* JADX INFO: loaded from: classes4.dex */
public final class b extends x {
    @Override // vg.x
    public final int O() {
        return 1;
    }

    @Override // vg.x
    public final Uri R() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String strD = aVar.f29890e;
        if (strD != null) {
            if (!xc.n.z(strD, ':')) {
                strD = strD.concat(":8000");
            }
            if (!xc.n.y(strD, "://", false)) {
                strD = androidx.appcompat.widget.y.e(et.f14871a, strD);
            }
            if (!xc.n.y(strD, "m3u8", false)) {
                if (!xc.n.B(strD, '/')) {
                    strD = a9.a.d(strD, "/");
                }
                strD = a9.a.d(strD, "playlist.m3u8");
            }
            og.a0.a aVar2 = this.f30064a;
            if (aVar2 == null) {
                aVar2 = null;
            }
            String str = aVar2.f29893h;
            if (str != null) {
                Uri.Builder builderBuildUpon = Uri.parse(strD).buildUpon();
                if (xc.n.z(str, ':')) {
                    builderBuildUpon.appendQueryParameter("auth", str);
                } else {
                    builderBuildUpon.appendQueryParameter("token", str);
                }
                return builderBuildUpon.build();
            }
        }
        return null;
    }
}
