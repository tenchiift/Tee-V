package androidx.appcompat.widget;

import android.content.ContentProviderClient;
import android.content.res.TypedArray;
import android.database.Cursor;
import android.drm.DrmManagerClient;
import android.media.MediaDrm;
import android.media.MediaMetadataRetriever;
import android.telephony.CellSignalStrengthNr;
import java.io.IOException;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z implements c6.a.InterfaceC0052a, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2179a = 3;

    public /* synthetic */ z() {
    }

    public /* synthetic */ z(d5.b.a aVar, int i10) {
    }

    public /* synthetic */ z(d5.b.a aVar, g6.k kVar, g6.n nVar, IOException iOException, boolean z10) {
    }

    public /* synthetic */ z(d5.b.a aVar, Exception exc) {
    }

    public static /* bridge */ /* synthetic */ CellSignalStrengthNr c(Object obj) {
        return (CellSignalStrengthNr) obj;
    }

    public static String d(int i10, int i11, String str) {
        return str.substring(i11, str.length() - i10);
    }

    public static String e(int i10, String str, String str2) {
        return i10 + str + str2;
    }

    public static StringBuilder f(String str, int i10, String str2, int i11, String str3) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(i10);
        sb2.append(str2);
        sb2.append(i11);
        sb2.append(str3);
        return sb2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void h(Cursor cursor) throws Exception {
        if (cursor instanceof AutoCloseable) {
            cursor.close();
            return;
        }
        if (cursor instanceof ExecutorService) {
            k0.e.a((ExecutorService) cursor);
            return;
        }
        if (cursor instanceof TypedArray) {
            ((TypedArray) cursor).recycle();
            return;
        }
        if (cursor instanceof MediaMetadataRetriever) {
            ((MediaMetadataRetriever) cursor).release();
            return;
        }
        if (cursor instanceof MediaDrm) {
            ((MediaDrm) cursor).release();
        } else if (cursor instanceof DrmManagerClient) {
            ((DrmManagerClient) cursor).release();
        } else {
            if (!(cursor instanceof ContentProviderClient)) {
                throw new IllegalArgumentException();
            }
            ((ContentProviderClient) cursor).release();
        }
    }

    @Override // c6.a.InterfaceC0052a
    public boolean a(int i10, int i11, int i12, int i13, int i14) {
        return false;
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f2179a) {
            case 6:
                bVar.i0();
                break;
            case 7:
                bVar.F();
                break;
            default:
                bVar.Y();
                break;
        }
    }
}
