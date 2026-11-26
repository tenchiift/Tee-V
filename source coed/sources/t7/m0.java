package t7;

import android.accounts.Account;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.GetServiceRequest;

/* JADX INFO: loaded from: classes.dex */
public final class m0 implements Parcelable.Creator {
    public static void a(GetServiceRequest getServiceRequest, Parcel parcel, int i10) {
        int iA = a1.h.A(parcel, 20293);
        int i11 = getServiceRequest.f10815a;
        a1.h.C(parcel, 1, 4);
        parcel.writeInt(i11);
        int i12 = getServiceRequest.f10816b;
        a1.h.C(parcel, 2, 4);
        parcel.writeInt(i12);
        int i13 = getServiceRequest.f10817c;
        a1.h.C(parcel, 3, 4);
        parcel.writeInt(i13);
        a1.h.w(parcel, 4, getServiceRequest.f10818d);
        a1.h.s(parcel, 5, getServiceRequest.f10819e);
        a1.h.y(parcel, 6, getServiceRequest.f10820f, i10);
        a1.h.r(parcel, 7, getServiceRequest.f10821g);
        a1.h.v(parcel, 8, getServiceRequest.f10822h, i10);
        a1.h.y(parcel, 10, getServiceRequest.f10823i, i10);
        a1.h.y(parcel, 11, getServiceRequest.j, i10);
        boolean z10 = getServiceRequest.f10824k;
        a1.h.C(parcel, 12, 4);
        parcel.writeInt(z10 ? 1 : 0);
        int i14 = getServiceRequest.f10825l;
        a1.h.C(parcel, 13, 4);
        parcel.writeInt(i14);
        boolean z11 = getServiceRequest.f10826m;
        a1.h.C(parcel, 14, 4);
        parcel.writeInt(z11 ? 1 : 0);
        a1.h.w(parcel, 15, getServiceRequest.f10827n);
        a1.h.B(parcel, iA);
    }

    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        int iQ = u7.a.q(parcel);
        String strE = null;
        IBinder iBinderL = null;
        Scope[] scopeArr = null;
        Bundle bundleA = null;
        Account account = null;
        Feature[] featureArr = null;
        Feature[] featureArr2 = null;
        String strE2 = null;
        int iM = 0;
        int iM2 = 0;
        int iM3 = 0;
        boolean zJ = false;
        int iM4 = 0;
        boolean zJ2 = false;
        while (parcel.dataPosition() < iQ) {
            int i10 = parcel.readInt();
            switch ((char) i10) {
                case 1:
                    iM = u7.a.m(parcel, i10);
                    break;
                case 2:
                    iM2 = u7.a.m(parcel, i10);
                    break;
                case 3:
                    iM3 = u7.a.m(parcel, i10);
                    break;
                case 4:
                    strE = u7.a.e(parcel, i10);
                    break;
                case 5:
                    iBinderL = u7.a.l(parcel, i10);
                    break;
                case 6:
                    scopeArr = (Scope[]) u7.a.g(parcel, i10, Scope.CREATOR);
                    break;
                case 7:
                    bundleA = u7.a.a(parcel, i10);
                    break;
                case '\b':
                    account = (Account) u7.a.d(parcel, i10, Account.CREATOR);
                    break;
                case '\t':
                default:
                    u7.a.p(parcel, i10);
                    break;
                case '\n':
                    featureArr = (Feature[]) u7.a.g(parcel, i10, Feature.CREATOR);
                    break;
                case 11:
                    featureArr2 = (Feature[]) u7.a.g(parcel, i10, Feature.CREATOR);
                    break;
                case '\f':
                    zJ = u7.a.j(parcel, i10);
                    break;
                case '\r':
                    iM4 = u7.a.m(parcel, i10);
                    break;
                case 14:
                    zJ2 = u7.a.j(parcel, i10);
                    break;
                case 15:
                    strE2 = u7.a.e(parcel, i10);
                    break;
            }
        }
        u7.a.i(parcel, iQ);
        return new GetServiceRequest(iM, iM2, iM3, strE, iBinderL, scopeArr, bundleA, account, featureArr, featureArr2, zJ, iM4, zJ2, strE2);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Object[] newArray(int i10) {
        return new GetServiceRequest[i10];
    }
}
