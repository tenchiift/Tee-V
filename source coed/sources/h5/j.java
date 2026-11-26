package h5;

import d7.j0;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class j implements i {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f23838d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final UUID f23839a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f23840b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f23841c;

    /* JADX WARN: Code duplicated, block: B:9:0x001e  */
    static {
        boolean z10;
        if ("Amazon".equals(j0.f21515c)) {
            String str = j0.f21516d;
            if ("AFTM".equals(str) || "AFTB".equals(str)) {
                z10 = true;
            } else {
                z10 = false;
            }
        } else {
            z10 = false;
        }
        f23838d = z10;
    }

    public j(UUID uuid, byte[] bArr, boolean z10) {
        this.f23839a = uuid;
        this.f23840b = bArr;
        this.f23841c = z10;
    }
}
