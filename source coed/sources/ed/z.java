package ed;

import android.os.Bundle;
import android.os.Parcel;
import com.google.android.gms.common.internal.TelemetryData;
import com.google.android.gms.internal.cast.q4;
import com.google.android.gms.tasks.OnSuccessListener;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes3.dex */
public final class z implements OnSuccessListener, com.google.android.gms.common.api.internal.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22579a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f22580b;

    public /* synthetic */ z(Object obj, int i10) {
        this.f22579a = i10;
        this.f22580b = obj;
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) {
        TelemetryData telemetryData = (TelemetryData) this.f22580b;
        TaskCompletionSource taskCompletionSource = (TaskCompletionSource) obj2;
        r7.a<t7.i> aVar = v7.c.j;
        v7.a aVar2 = (v7.a) ((v7.d) obj).v();
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeInterfaceToken(aVar2.f22777b);
        int i10 = f8.c.f22778a;
        if (telemetryData == null) {
            parcelObtain.writeInt(0);
        } else {
            parcelObtain.writeInt(1);
            telemetryData.writeToParcel(parcelObtain, 0);
        }
        try {
            aVar2.f22776a.transact(1, parcelObtain, null, 1);
            parcelObtain.recycle();
            taskCompletionSource.setResult(null);
        } catch (Throwable th2) {
            parcelObtain.recycle();
            throw th2;
        }
    }

    @Override // com.google.android.gms.tasks.OnSuccessListener
    public void onSuccess(Object obj) {
        ((j7.b) this.f22580b).getClass();
        q4.a((Bundle) obj, "com.google.android.gms.cast.MAP_CAST_STATUS_CODES_TO_CAST_REASON_CODES");
    }

    public String toString() {
        switch (this.f22579a) {
            case 0:
                return androidx.appcompat.widget.x.e(new StringBuilder("<"), (String) this.f22580b, '>');
            default:
                return super.toString();
        }
    }
}
