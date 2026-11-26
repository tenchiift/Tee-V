package d6;

import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.scte35.PrivateCommand;
import com.google.android.exoplayer2.metadata.scte35.SpliceInsertCommand;
import com.google.android.exoplayer2.metadata.scte35.SpliceNullCommand;
import com.google.android.exoplayer2.metadata.scte35.SpliceScheduleCommand;
import com.google.android.exoplayer2.metadata.scte35.TimeSignalCommand;
import d7.g0;
import d7.w;
import d7.x;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import k7.c;
import y5.b;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f21450a = new x();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w f21451b = new w();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public g0 f21452c;

    @Override // k7.c
    public final Metadata i(b bVar, ByteBuffer byteBuffer) {
        int i10;
        Metadata.Entry spliceNullCommand;
        long j;
        int i11;
        long j10;
        long j11;
        boolean z10;
        boolean z11;
        boolean z12;
        int iV;
        int iQ;
        int iQ2;
        long jR;
        boolean z13;
        long j12;
        long j13;
        boolean z14;
        boolean z15;
        boolean z16;
        boolean z17;
        int i12;
        int i13;
        int iQ3;
        char c10;
        long j14;
        boolean z18;
        g0 g0Var = this.f21452c;
        if (g0Var == null || bVar.f37080i != g0Var.d()) {
            g0 g0Var2 = new g0(bVar.f22715e);
            this.f21452c = g0Var2;
            g0Var2.a(bVar.f22715e - bVar.f37080i);
        }
        byte[] bArrArray = byteBuffer.array();
        int iLimit = byteBuffer.limit();
        x xVar = this.f21450a;
        xVar.y(iLimit, bArrArray);
        w wVar = this.f21451b;
        wVar.i(iLimit, bArrArray);
        wVar.l(39);
        long jF = (((long) wVar.f(1)) << 32) | ((long) wVar.f(32));
        wVar.l(20);
        int iF = wVar.f(12);
        int iF2 = wVar.f(8);
        xVar.B(14);
        if (iF2 == 0) {
            i10 = 0;
            spliceNullCommand = new SpliceNullCommand();
        } else if (iF2 != 255) {
            long j15 = 1;
            long jR2 = -9223372036854775807L;
            if (iF2 == 4) {
                int iQ4 = xVar.q();
                ArrayList arrayList = new ArrayList(iQ4);
                int i14 = 0;
                while (i14 < iQ4) {
                    long jR3 = xVar.r();
                    boolean z19 = (xVar.q() & 128) != 0;
                    ArrayList arrayList2 = new ArrayList();
                    if (z19) {
                        j = j15;
                        i11 = iQ4;
                        j10 = -9223372036854775807L;
                        j11 = -9223372036854775807L;
                        z10 = false;
                        z11 = false;
                        z12 = false;
                        iV = 0;
                        iQ = 0;
                        iQ2 = 0;
                    } else {
                        int iQ5 = xVar.q();
                        boolean z20 = (iQ5 & 128) != 0;
                        boolean z21 = (iQ5 & 64) != 0;
                        boolean z22 = (iQ5 & 32) != 0;
                        long jR4 = z21 ? xVar.r() : -9223372036854775807L;
                        if (!z21) {
                            int iQ6 = xVar.q();
                            ArrayList arrayList3 = new ArrayList(iQ6);
                            int i15 = 0;
                            while (i15 < iQ6) {
                                arrayList3.add(new SpliceScheduleCommand.b(xVar.q(), xVar.r()));
                                i15++;
                                iQ4 = iQ4;
                                j15 = j15;
                            }
                            arrayList2 = arrayList3;
                        }
                        j = j15;
                        i11 = iQ4;
                        if (z22) {
                            long jQ = xVar.q();
                            z13 = (jQ & 128) != 0;
                            jR = ((((jQ & j) << 32) | xVar.r()) * 1000) / 90;
                        } else {
                            jR = -9223372036854775807L;
                            z13 = false;
                        }
                        j11 = jR;
                        z12 = z13;
                        iV = xVar.v();
                        z10 = z20;
                        z11 = z21;
                        j10 = jR4;
                        iQ = xVar.q();
                        iQ2 = xVar.q();
                    }
                    arrayList.add(new SpliceScheduleCommand.c(jR3, z19, z10, z11, arrayList2, j10, z12, j11, iV, iQ, iQ2));
                    i14++;
                    iQ4 = i11;
                    j15 = j;
                }
                spliceNullCommand = new SpliceScheduleCommand(arrayList);
            } else if (iF2 == 5) {
                g0 g0Var3 = this.f21452c;
                long jR5 = xVar.r();
                boolean z23 = (xVar.q() & 128) != 0;
                List list = Collections.EMPTY_LIST;
                if (z23) {
                    j12 = -9223372036854775807L;
                    j13 = -9223372036854775807L;
                    z14 = false;
                    z15 = false;
                    z16 = false;
                    z17 = false;
                    i12 = 0;
                    i13 = 0;
                    iQ3 = 0;
                } else {
                    int iQ7 = xVar.q();
                    boolean z24 = (iQ7 & 128) != 0;
                    boolean z25 = (iQ7 & 64) != 0;
                    boolean z26 = (iQ7 & 32) != 0;
                    boolean z27 = (iQ7 & 16) != 0;
                    long jA = (!z25 || z27) ? -9223372036854775807L : TimeSignalCommand.a(jF, xVar);
                    if (z25) {
                        c10 = ' ';
                        j14 = 90;
                    } else {
                        int iQ8 = xVar.q();
                        c10 = ' ';
                        ArrayList arrayList4 = new ArrayList(iQ8);
                        j14 = 90;
                        for (int i16 = 0; i16 < iQ8; i16++) {
                            int iQ9 = xVar.q();
                            long jA2 = !z27 ? TimeSignalCommand.a(jF, xVar) : -9223372036854775807L;
                            arrayList4.add(new SpliceInsertCommand.b(iQ9, jA2, g0Var3.b(jA2)));
                        }
                        list = arrayList4;
                    }
                    if (z26) {
                        long jQ2 = xVar.q();
                        z18 = (jQ2 & 128) != 0;
                        jR2 = ((((jQ2 & 1) << c10) | xVar.r()) * 1000) / j14;
                    } else {
                        z18 = false;
                    }
                    int iV2 = xVar.v();
                    int iQ10 = xVar.q();
                    z17 = z18;
                    iQ3 = xVar.q();
                    z14 = z24;
                    i12 = iV2;
                    i13 = iQ10;
                    j13 = jR2;
                    j12 = jA;
                    z16 = z27;
                    z15 = z25;
                }
                spliceNullCommand = new SpliceInsertCommand(jR5, z23, z14, z15, z16, j12, g0Var3.b(j12), list, z17, j13, i12, i13, iQ3);
            } else if (iF2 != 6) {
                spliceNullCommand = null;
            } else {
                g0 g0Var4 = this.f21452c;
                long jA3 = TimeSignalCommand.a(jF, xVar);
                spliceNullCommand = new TimeSignalCommand(jA3, g0Var4.b(jA3));
            }
            i10 = 0;
        } else {
            long jR6 = xVar.r();
            int i17 = iF - 4;
            byte[] bArr = new byte[i17];
            i10 = 0;
            xVar.c(0, bArr, i17);
            spliceNullCommand = new PrivateCommand(jR6, bArr, jF);
        }
        if (spliceNullCommand == null) {
            return new Metadata(new Metadata.Entry[i10]);
        }
        Metadata.Entry[] entryArr = new Metadata.Entry[1];
        entryArr[i10] = spliceNullCommand;
        return new Metadata(entryArr);
    }
}
