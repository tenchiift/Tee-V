package r7;

import com.google.android.gms.common.api.Status;

/* JADX INFO: loaded from: classes.dex */
public class b extends Exception {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @Deprecated
    public final Status f32102a;

    public b(Status status) {
        int i10 = status.f10663b;
        String str = status.f10664c;
        str = str == null ? "" : str;
        StringBuilder sb2 = new StringBuilder(String.valueOf(str).length() + 13);
        sb2.append(i10);
        sb2.append(": ");
        sb2.append(str);
        super(sb2.toString());
        this.f32102a = status;
    }
}
