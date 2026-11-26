package c7;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class j extends IOException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f5408a;

    public j(int i10) {
        this.f5408a = i10;
    }

    public j(Exception exc, int i10) {
        super(exc);
        this.f5408a = i10;
    }

    public j(String str, int i10) {
        super(str);
        this.f5408a = i10;
    }

    public j(String str, Exception exc, int i10) {
        super(str, exc);
        this.f5408a = i10;
    }
}
