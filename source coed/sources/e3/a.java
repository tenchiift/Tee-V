package e3;

import h3.l;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class a implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f22028a;

    public a(boolean z10) {
        this.f22028a = z10;
    }

    @Override // e3.b
    public final String a(Object obj, l lVar) {
        File file = (File) obj;
        if (!this.f22028a) {
            return file.getPath();
        }
        return file.getPath() + ':' + file.lastModified();
    }
}
