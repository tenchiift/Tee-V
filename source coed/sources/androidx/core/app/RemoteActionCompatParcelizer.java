package androidx.core.app;

import android.app.PendingIntent;
import android.os.Parcelable;
import androidx.core.graphics.drawable.IconCompat;
import f2.b;

/* JADX INFO: loaded from: classes.dex */
public class RemoteActionCompatParcelizer {
    public static RemoteActionCompat read(b bVar) {
        RemoteActionCompat remoteActionCompat = new RemoteActionCompat();
        Object objM = remoteActionCompat.f2556a;
        if (bVar.h(1)) {
            objM = bVar.m();
        }
        remoteActionCompat.f2556a = (IconCompat) objM;
        CharSequence charSequenceG = remoteActionCompat.f2557b;
        if (bVar.h(2)) {
            charSequenceG = bVar.g();
        }
        remoteActionCompat.f2557b = charSequenceG;
        CharSequence charSequenceG2 = remoteActionCompat.f2558c;
        if (bVar.h(3)) {
            charSequenceG2 = bVar.g();
        }
        remoteActionCompat.f2558c = charSequenceG2;
        Parcelable parcelableK = remoteActionCompat.f2559d;
        if (bVar.h(4)) {
            parcelableK = bVar.k();
        }
        remoteActionCompat.f2559d = (PendingIntent) parcelableK;
        boolean zE = remoteActionCompat.f2560e;
        if (bVar.h(5)) {
            zE = bVar.e();
        }
        remoteActionCompat.f2560e = zE;
        boolean zE2 = remoteActionCompat.f2561f;
        if (bVar.h(6)) {
            zE2 = bVar.e();
        }
        remoteActionCompat.f2561f = zE2;
        return remoteActionCompat;
    }

    public static void write(RemoteActionCompat remoteActionCompat, b bVar) {
        bVar.getClass();
        IconCompat iconCompat = remoteActionCompat.f2556a;
        bVar.n(1);
        bVar.v(iconCompat);
        CharSequence charSequence = remoteActionCompat.f2557b;
        bVar.n(2);
        bVar.q(charSequence);
        CharSequence charSequence2 = remoteActionCompat.f2558c;
        bVar.n(3);
        bVar.q(charSequence2);
        PendingIntent pendingIntent = remoteActionCompat.f2559d;
        bVar.n(4);
        bVar.t(pendingIntent);
        boolean z10 = remoteActionCompat.f2560e;
        bVar.n(5);
        bVar.o(z10);
        boolean z11 = remoteActionCompat.f2561f;
        bVar.n(6);
        bVar.o(z11);
    }
}
