package o7;

import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.common.api.Status;

/* JADX INFO: loaded from: classes.dex */
public final class b0 implements i7.a.InterfaceC0246a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Status f29674a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ApplicationMetadata f29675b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f29676c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f29677d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f29678e;

    public b0(Status status, ApplicationMetadata applicationMetadata, String str, String str2, boolean z10) {
        this.f29674a = status;
        this.f29675b = applicationMetadata;
        this.f29676c = str;
        this.f29677d = str2;
        this.f29678e = z10;
    }

    @Override // i7.a.InterfaceC0246a
    public final boolean a() {
        return this.f29678e;
    }

    @Override // i7.a.InterfaceC0246a
    public final String c() {
        return this.f29676c;
    }

    @Override // i7.a.InterfaceC0246a
    public final ApplicationMetadata e() {
        return this.f29675b;
    }

    @Override // i7.a.InterfaceC0246a
    public final String getSessionId() {
        return this.f29677d;
    }

    @Override // r7.h
    public final Status getStatus() {
        return this.f29674a;
    }
}
