package a7;

import d7.j0;
import d7.x;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class a extends r6.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f411b;

    public a() {
        super("Mp4WebvttDecoder");
        this.f411b = new x();
    }

    @Override // r6.b
    public final r6.d b(int i10, boolean z10, byte[] bArr) throws r6.f {
        r6.a aVarA;
        x xVar = this.f411b;
        xVar.y(i10, bArr);
        ArrayList arrayList = new ArrayList();
        while (xVar.a() > 0) {
            if (xVar.a() < 8) {
                throw new r6.f("Incomplete Mp4Webvtt Top Level box header found.");
            }
            int iD = xVar.d();
            if (xVar.d() == 1987343459) {
                int i11 = iD - 8;
                CharSequence charSequenceF = null;
                r6.a.C0327a c0327aA = null;
                while (i11 > 0) {
                    if (i11 < 8) {
                        throw new r6.f("Incomplete vtt cue box header found.");
                    }
                    int iD2 = xVar.d();
                    int iD3 = xVar.d();
                    int i12 = iD2 - 8;
                    byte[] bArr2 = xVar.f21581a;
                    int i13 = xVar.f21582b;
                    int i14 = j0.f21513a;
                    String str = new String(bArr2, i13, i12, p9.c.f30913c);
                    xVar.B(i12);
                    i11 = (i11 - 8) - i12;
                    if (iD3 == 1937011815) {
                        g.d dVar = new g.d();
                        g.e(str, dVar);
                        c0327aA = dVar.a();
                    } else if (iD3 == 1885436268) {
                        charSequenceF = g.f(null, str.trim(), Collections.EMPTY_LIST);
                    }
                }
                if (charSequenceF == null) {
                    charSequenceF = "";
                }
                if (c0327aA != null) {
                    c0327aA.f32063a = charSequenceF;
                    aVarA = c0327aA.a();
                } else {
                    Pattern pattern = g.f436a;
                    g.d dVar2 = new g.d();
                    dVar2.f451c = charSequenceF;
                    aVarA = dVar2.a().a();
                }
                arrayList.add(aVarA);
            } else {
                xVar.B(iD - 8);
            }
        }
        b bVar = new b();
        bVar.f412a = DesugarCollections.unmodifiableList(arrayList);
        return bVar;
    }
}
