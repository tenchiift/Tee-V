package androidx.mediarouter.media;

import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class r implements com.google.android.gms.common.api.internal.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3506a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f3507b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f3508c;

    public /* synthetic */ r(i7.c0 c0Var, boolean z10) {
        this.f3508c = c0Var;
        this.f3507b = z10;
    }

    public r(List list, boolean z10) {
        this.f3508c = list == null ? Collections.EMPTY_LIST : list;
        this.f3507b = z10;
    }

    public static r a(Bundle bundle) {
        ArrayList arrayList = null;
        if (bundle == null) {
            return null;
        }
        ArrayList parcelableArrayList = bundle.getParcelableArrayList("routes");
        if (parcelableArrayList != null && !parcelableArrayList.isEmpty()) {
            int size = parcelableArrayList.size();
            ArrayList arrayList2 = new ArrayList(size);
            for (int i10 = 0; i10 < size; i10++) {
                Bundle bundle2 = (Bundle) parcelableArrayList.get(i10);
                arrayList2.add(bundle2 != null ? new n(bundle2) : null);
            }
            arrayList = arrayList2;
        }
        return new r(arrayList, bundle.getBoolean("supportsDynamicGroupRoute", false));
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) throws RemoteException {
        i7.c0 c0Var = (i7.c0) this.f3508c;
        c0Var.getClass();
        o7.e eVar = (o7.e) ((o7.h0) obj).v();
        double d10 = c0Var.u;
        boolean z10 = c0Var.f24439v;
        Parcel parcelU0 = eVar.U0();
        int i10 = com.google.android.gms.internal.cast.c0.f10932a;
        parcelU0.writeInt(this.f3507b ? 1 : 0);
        parcelU0.writeDouble(d10);
        parcelU0.writeInt(z10 ? 1 : 0);
        eVar.u1(parcelU0, 8);
        ((TaskCompletionSource) obj2).setResult(null);
    }

    public String toString() {
        switch (this.f3506a) {
            case 0:
                StringBuilder sb2 = new StringBuilder("MediaRouteProviderDescriptor{ routes=");
                List list = (List) this.f3508c;
                sb2.append(Arrays.toString(list.toArray()));
                sb2.append(", isValid=");
                int size = list.size();
                boolean z10 = false;
                int i10 = 0;
                while (true) {
                    if (i10 >= size) {
                        z10 = true;
                        break;
                    }
                    n nVar = (n) list.get(i10);
                    if (nVar == null || !nVar.i()) {
                        break;
                    }
                    i10++;
                }
                sb2.append(z10);
                sb2.append(" }");
                return sb2.toString();
            default:
                return super.toString();
        }
    }
}
