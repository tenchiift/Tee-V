package t7;

import android.content.Intent;

/* JADX INFO: loaded from: classes.dex */
public final class n extends o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Intent f34357a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ com.google.android.gms.common.api.internal.g f34358b;

    public n(Intent intent, com.google.android.gms.common.api.internal.g gVar) {
        this.f34357a = intent;
        this.f34358b = gVar;
    }

    @Override // t7.o
    public final void a() {
        Intent intent = this.f34357a;
        if (intent != null) {
            this.f34358b.startActivityForResult(intent, 2);
        }
    }
}
