package t7;

import android.accounts.Account;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.common.internal.zat;

/* JADX INFO: loaded from: classes.dex */
public final class u implements Parcelable.Creator {
    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        int iM = 0;
        Account account = null;
        GoogleSignInAccount googleSignInAccount = null;
        int iM2 = 0;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            char c10 = (char) i10;
            if (c10 == 1) {
                iM = u7.a.m(parcel, i10);
            } else if (c10 == 2) {
                account = (Account) u7.a.d(parcel, i10, Account.CREATOR);
            } else if (c10 == 3) {
                iM2 = u7.a.m(parcel, i10);
            } else if (c10 != 4) {
                u7.a.p(parcel, i10);
            } else {
                googleSignInAccount = (GoogleSignInAccount) u7.a.d(parcel, i10, GoogleSignInAccount.CREATOR);
            }
        }
        u7.a.i(parcel, iQ);
        return new zat(iM, account, iM2, googleSignInAccount);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new zat[i10];
    }
}
