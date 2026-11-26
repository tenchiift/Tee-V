package k6;

import com.google.android.exoplayer2.metadata.emsg.EventMessage;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final EventMessage[] f26271a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f26272b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f26273c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f26274d;

    public f(String str, String str2, long[] jArr, EventMessage[] eventMessageArr) {
        this.f26273c = str;
        this.f26274d = str2;
        this.f26272b = jArr;
        this.f26271a = eventMessageArr;
    }

    public final String a() {
        return this.f26273c + "/" + this.f26274d;
    }
}
