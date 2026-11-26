package k7;

import android.app.AlertDialog;
import android.content.DialogInterface;
import com.google.android.gms.cast.MediaTrack;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class j0 implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l0 f26362a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l0 f26363b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ e f26364c;

    public j0(e eVar, l0 l0Var, l0 l0Var2) {
        this.f26364c = eVar;
        this.f26362a = l0Var;
        this.f26363b = l0Var2;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i10) {
        e eVar = this.f26364c;
        if (!eVar.f26344l0) {
            AlertDialog alertDialog = eVar.f26347p0;
            if (alertDialog != null) {
                alertDialog.cancel();
                eVar.f26347p0 = null;
                return;
            }
            return;
        }
        d dVar = eVar.f26348q0;
        t7.g.f(dVar);
        if (!dVar.j()) {
            AlertDialog alertDialog2 = eVar.f26347p0;
            if (alertDialog2 != null) {
                alertDialog2.cancel();
                eVar.f26347p0 = null;
                return;
            }
            return;
        }
        ArrayList arrayList = new ArrayList();
        l0 l0Var = this.f26362a;
        int i11 = l0Var.f26374b;
        MediaTrack mediaTrack = (i11 < 0 || i11 >= l0Var.getCount()) ? null : (MediaTrack) l0Var.getItem(l0Var.f26374b);
        if (mediaTrack != null) {
            long j = mediaTrack.f10484a;
            if (j != -1) {
                arrayList.add(Long.valueOf(j));
            }
        }
        l0 l0Var2 = this.f26363b;
        int i12 = l0Var2.f26374b;
        MediaTrack mediaTrack2 = (i12 < 0 || i12 >= l0Var2.getCount()) ? null : (MediaTrack) l0Var2.getItem(l0Var2.f26374b);
        if (mediaTrack2 != null) {
            arrayList.add(Long.valueOf(mediaTrack2.f10484a));
        }
        long[] jArr = eVar.o0;
        if (jArr != null && jArr.length > 0) {
            HashSet hashSet = new HashSet();
            ArrayList arrayList2 = eVar.f26346n0;
            int size = arrayList2.size();
            int i13 = 0;
            while (i13 < size) {
                Object obj = arrayList2.get(i13);
                i13++;
                hashSet.add(Long.valueOf(((MediaTrack) obj).f10484a));
            }
            ArrayList arrayList3 = eVar.f26345m0;
            int size2 = arrayList3.size();
            int i14 = 0;
            while (i14 < size2) {
                Object obj2 = arrayList3.get(i14);
                i14++;
                hashSet.add(Long.valueOf(((MediaTrack) obj2).f10484a));
            }
            for (long j10 : jArr) {
                Long lValueOf = Long.valueOf(j10);
                if (!hashSet.contains(lValueOf)) {
                    arrayList.add(lValueOf);
                }
            }
        }
        long[] jArr2 = new long[arrayList.size()];
        for (int i15 = 0; i15 < arrayList.size(); i15++) {
            jArr2[i15] = ((Long) arrayList.get(i15)).longValue();
        }
        Arrays.sort(jArr2);
        t7.g.b("Must be called from the main thread.");
        if (dVar.A()) {
            d.B(new j(dVar, jArr2));
        } else {
            d.u();
        }
        AlertDialog alertDialog3 = eVar.f26347p0;
        if (alertDialog3 != null) {
            alertDialog3.cancel();
            eVar.f26347p0 = null;
        }
    }
}
