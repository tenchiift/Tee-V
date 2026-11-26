package h;

import android.content.Intent;
import androidx.activity.result.ActivityResult;

/* JADX INFO: loaded from: classes.dex */
public final class c extends a {
    @Override // h.a
    public final Intent a(Object obj) {
        return (Intent) obj;
    }

    @Override // h.a
    public final Object c(int i10, Intent intent) {
        return new ActivityResult(i10, intent);
    }
}
