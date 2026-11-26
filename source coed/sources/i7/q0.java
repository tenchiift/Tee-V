package i7;

import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.common.images.WebImage;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class q0 implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        String strE2 = null;
        ArrayList<String> arrayListF = null;
        String strE3 = null;
        Uri uri = null;
        String strE4 = null;
        String strE5 = null;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 2:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 3:
                    strE2 = u7.a.e(parcel, i10);
                    break;
                case 4:
                    u7.a.h(parcel, i10, WebImage.CREATOR);
                    break;
                case 5:
                    arrayListF = u7.a.f(parcel, i10);
                    break;
                case 6:
                    strE3 = u7.a.e(parcel, i10);
                    break;
                case 7:
                    uri = (Uri) u7.a.d(parcel, i10, Uri.CREATOR);
                    break;
                case '\b':
                    strE4 = u7.a.e(parcel, i10);
                    break;
                case '\t':
                    strE5 = u7.a.e(parcel, i10);
                    break;
                default:
                    u7.a.p(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        ApplicationMetadata applicationMetadata = new ApplicationMetadata();
        applicationMetadata.f10356a = strE;
        applicationMetadata.f10357b = strE2;
        applicationMetadata.f10358c = arrayListF;
        applicationMetadata.f10359d = strE3;
        applicationMetadata.f10360e = uri;
        applicationMetadata.f10361f = strE4;
        applicationMetadata.f10362g = strE5;
        return applicationMetadata;
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new ApplicationMetadata[i10];
    }
}
