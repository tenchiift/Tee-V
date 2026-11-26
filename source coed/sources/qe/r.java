package qe;

import com.ctc.wstx.cfg.InputConfigFlags;
import org.videolan.libvlc.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public final class r implements Cloneable {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int[] f31716h = {InputConfigFlags.CFG_LAZY_PARSING, 1048576, InputConfigFlags.CFG_XMLID_TYPING, InputConfigFlags.CFG_XMLID_UNIQ_CHECKS, InputConfigFlags.CFG_XMLID_UNIQ_CHECKS, InputConfigFlags.CFG_TREAT_CHAR_REFS_AS_ENTS, InputConfigFlags.CFG_TREAT_CHAR_REFS_AS_ENTS, 16777216, 33554432, 67108864};

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int[] f31717i = {4, 8, 24, 48};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f31718a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f31719b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f31720c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f31721d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f31722e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f31723f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f31724g;

    public r() {
        this(false);
        try {
            a(6);
        } catch (y unused) {
            throw new RuntimeException();
        }
    }

    public r(int i10) throws y {
        this(false);
        a(i10);
    }

    public r(boolean z10) {
    }

    public final void a(int i10) throws y {
        int i11;
        if (i10 < 0 || i10 > 9) {
            throw new y(androidx.appcompat.view.menu.r.f(i10, "Unsupported preset: "));
        }
        this.f31719b = 3;
        this.f31720c = 2;
        this.f31718a = f31716h[i10];
        if (i10 <= 3) {
            this.f31721d = 1;
            this.f31723f = 4;
            this.f31722e = i10 <= 1 ? 128 : MediaPlayer.Event.LengthChanged;
            this.f31724g = f31717i[i10];
            return;
        }
        this.f31721d = 2;
        this.f31723f = 20;
        if (i10 == 4) {
            i11 = 16;
        } else {
            i11 = i10 == 5 ? 32 : 64;
        }
        this.f31722e = i11;
        this.f31724g = 0;
    }

    public final Object clone() {
        try {
            return super.clone();
        } catch (CloneNotSupportedException unused) {
            throw new RuntimeException();
        }
    }
}
