package vg;

import android.net.Uri;
import com.applovin.impl.v8;
import java.io.File;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class y extends x {
    @Override // vg.x
    public final Uri R() {
        return Uri.fromFile(V());
    }

    public final File V() {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        File filesDir = studio.scillarium.ottnavigator.b.a.a().getFilesDir();
        og.a0.a aVar = this.f30064a;
        String strC = (aVar != null ? aVar : null).f29890e;
        if (strC == null) {
            if (aVar == null) {
                aVar = null;
            }
            strC = v8.c(aVar.f29886a, ".playlist");
        }
        return new File(filesDir, strC);
    }

    @Override // vg.x, og.m
    public final boolean t() {
        File fileV = V();
        int iT = (int) g3.f26752t1.t(true);
        Integer numValueOf = Integer.valueOf(iT);
        if (iT <= 0) {
            numValueOf = null;
        }
        if (fileV.exists() && fileV.length() > 100) {
            return numValueOf == null || fileV.length() < ((long) (numValueOf.intValue() * 1048576));
        }
        return false;
    }
}
