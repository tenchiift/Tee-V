package t7;

import android.content.Intent;
import com.google.android.gms.common.api.GoogleApiActivity;

/* JADX INFO: loaded from: classes.dex */
public final class m extends o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Intent f34355a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ GoogleApiActivity f34356b;

    public m(Intent intent, GoogleApiActivity googleApiActivity) {
        this.f34355a = intent;
        this.f34356b = googleApiActivity;
    }

    @Override // t7.o
    public final void a() {
        Intent intent = this.f34355a;
        if (intent != null) {
            this.f34356b.startActivityForResult(intent, 2);
        }
    }
}
