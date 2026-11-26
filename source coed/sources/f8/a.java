package f8;

import android.os.IBinder;
import android.os.IInterface;

/* JADX INFO: loaded from: classes.dex */
public class a implements IInterface {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final IBinder f22776a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f22777b;

    public a(IBinder iBinder, String str) {
        this.f22776a = iBinder;
        this.f22777b = str;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f22776a;
    }
}
