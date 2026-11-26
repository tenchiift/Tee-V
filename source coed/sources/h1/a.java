package h1;

import a0.g;
import android.media.MediaDataSource;
import android.media.MediaMetadataRetriever;
import android.os.Build;
import android.util.Log;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import com.ctc.wstx.cfg.XmlConsts;
import com.ctc.wstx.io.CharsetNames;
import com.ctc.wstx.shaded.msv_core.grammar.util.PossibleNamesCollector;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.an;
import j$.util.DesugarTimeZone;
import j$.util.Objects;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.DataInput;
import java.io.DataInputStream;
import java.io.EOFException;
import java.io.FileDescriptor;
import java.io.IOException;
import java.io.InputStream;
import java.io.Serializable;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;
import java.util.zip.CRC32;
import org.iq80.snappy.SnappyFramed;
import org.videolan.libvlc.MediaPlayer;
import org.videolan.libvlc.interfaces.IMediaList;
import z2.h;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public static final String[] C;
    public static final int[] D;
    public static final byte[] E;
    public static final d F;
    public static final d[][] G;
    public static final d[] H;
    public static final HashMap<Integer, d>[] I;
    public static final HashMap<String, d>[] J;
    public static final HashSet<String> K;
    public static final HashMap<Integer, Integer> L;
    public static final Charset M;
    public static final byte[] N;
    public static final byte[] O;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final FileDescriptor f23691a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f23692b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap<String, c>[] f23693c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashSet f23694d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ByteOrder f23695e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f23696f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f23697g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23698h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f23699i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final boolean f23676k = Log.isLoggable("ExifInterface", 3);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final List<Integer> f23677l = Arrays.asList(1, 6, 3, 8);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final List<Integer> f23678m = Arrays.asList(2, 7, 4, 5);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int[] f23679n = {8, 8, 8};

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int[] f23680o = {8};

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final byte[] f23681p = {-1, -40, -1};

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final byte[] f23682q = {102, 116, 121, 112};

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final byte[] f23683r = {109, 105, 102, 49};

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final byte[] f23684s = {104, 101, 105, 99};

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final byte[] f23685t = {79, 76, 89, 77, 80, 0};
    public static final byte[] u = {79, 76, 89, 77, 80, 85, 83, 0, 73, 73};

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final byte[] f23686v = {-119, 80, 78, 71, 13, 10, 26, 10};

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final byte[] f23687w = {101, 88, 73, 102};

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final byte[] f23688x = {73, 72, 68, 82};

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final byte[] f23689y = {73, 69, 78, 68};

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final byte[] f23690z = {82, 73, 70, 70};
    public static final byte[] A = {87, 69, 66, 80};
    public static final byte[] B = {69, 88, 73, 70};

    /* JADX INFO: renamed from: h1.a$a, reason: collision with other inner class name */
    public class C0236a extends MediaDataSource {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f23700a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ f f23701b;

        public C0236a(f fVar) {
            this.f23701b = fVar;
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() throws IOException {
        }

        @Override // android.media.MediaDataSource
        public final long getSize() throws IOException {
            return -1L;
        }

        @Override // android.media.MediaDataSource
        public final int readAt(long j, byte[] bArr, int i10, int i11) throws IOException {
            if (i11 == 0) {
                return 0;
            }
            if (j < 0) {
                return -1;
            }
            try {
                long j10 = this.f23700a;
                if (j10 != j) {
                    if (j10 >= 0 && j >= j10 + ((long) this.f23701b.f23702a.available())) {
                        return -1;
                    }
                    this.f23701b.b(j);
                    this.f23700a = j;
                }
                if (i11 > this.f23701b.f23702a.available()) {
                    i11 = this.f23701b.f23702a.available();
                }
                int i12 = this.f23701b.read(bArr, i10, i11);
                if (i12 >= 0) {
                    this.f23700a += (long) i12;
                    return i12;
                }
            } catch (IOException unused) {
            }
            this.f23700a = -1L;
            return -1;
        }
    }

    public static class b extends InputStream implements DataInput {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final DataInputStream f23702a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f23703b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ByteOrder f23704c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public byte[] f23705d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f23706e;

        /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
        public b(InputStream inputStream) throws IOException {
            this(inputStream, 0);
            ByteOrder byteOrder = ByteOrder.BIG_ENDIAN;
        }

        public b(InputStream inputStream, int i10) throws IOException {
            ByteOrder byteOrder = ByteOrder.BIG_ENDIAN;
            DataInputStream dataInputStream = new DataInputStream(inputStream);
            this.f23702a = dataInputStream;
            dataInputStream.mark(0);
            this.f23703b = 0;
            this.f23704c = byteOrder;
            this.f23706e = inputStream instanceof b ? ((b) inputStream).f23706e : -1;
        }

        public b(byte[] bArr) throws IOException {
            ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
            ByteOrder byteOrder = ByteOrder.BIG_ENDIAN;
            this(byteArrayInputStream, 0);
            this.f23706e = bArr.length;
        }

        public final void a(int i10) throws IOException {
            int i11 = 0;
            while (i11 < i10) {
                int i12 = i10 - i11;
                DataInputStream dataInputStream = this.f23702a;
                int iSkip = (int) dataInputStream.skip(i12);
                if (iSkip <= 0) {
                    if (this.f23705d == null) {
                        this.f23705d = new byte[8192];
                    }
                    iSkip = dataInputStream.read(this.f23705d, 0, Math.min(8192, i12));
                    if (iSkip == -1) {
                        throw new EOFException(q.d(i10, "Reached EOF while skipping ", " bytes."));
                    }
                }
                i11 += iSkip;
            }
            this.f23703b += i11;
        }

        @Override // java.io.InputStream
        public final int available() throws IOException {
            return this.f23702a.available();
        }

        @Override // java.io.InputStream
        public final void mark(int i10) {
            throw new UnsupportedOperationException("Mark is currently unsupported");
        }

        @Override // java.io.InputStream
        public final int read() throws IOException {
            this.f23703b++;
            return this.f23702a.read();
        }

        @Override // java.io.InputStream
        public final int read(byte[] bArr, int i10, int i11) throws IOException {
            int i12 = this.f23702a.read(bArr, i10, i11);
            this.f23703b += i12;
            return i12;
        }

        @Override // java.io.DataInput
        public final boolean readBoolean() throws IOException {
            this.f23703b++;
            return this.f23702a.readBoolean();
        }

        @Override // java.io.DataInput
        public final byte readByte() throws IOException {
            this.f23703b++;
            int i10 = this.f23702a.read();
            if (i10 >= 0) {
                return (byte) i10;
            }
            throw new EOFException();
        }

        @Override // java.io.DataInput
        public final char readChar() throws IOException {
            this.f23703b += 2;
            return this.f23702a.readChar();
        }

        @Override // java.io.DataInput
        public final double readDouble() throws IOException {
            return Double.longBitsToDouble(readLong());
        }

        @Override // java.io.DataInput
        public final float readFloat() throws IOException {
            return Float.intBitsToFloat(readInt());
        }

        @Override // java.io.DataInput
        public final void readFully(byte[] bArr) throws IOException {
            this.f23703b += bArr.length;
            this.f23702a.readFully(bArr);
        }

        @Override // java.io.DataInput
        public final void readFully(byte[] bArr, int i10, int i11) throws IOException {
            this.f23703b += i11;
            this.f23702a.readFully(bArr, i10, i11);
        }

        @Override // java.io.DataInput
        public final int readInt() throws IOException {
            this.f23703b += 4;
            DataInputStream dataInputStream = this.f23702a;
            int i10 = dataInputStream.read();
            int i11 = dataInputStream.read();
            int i12 = dataInputStream.read();
            int i13 = dataInputStream.read();
            if ((i10 | i11 | i12 | i13) < 0) {
                throw new EOFException();
            }
            ByteOrder byteOrder = this.f23704c;
            if (byteOrder == ByteOrder.LITTLE_ENDIAN) {
                return (i13 << 24) + (i12 << 16) + (i11 << 8) + i10;
            }
            if (byteOrder == ByteOrder.BIG_ENDIAN) {
                return (i10 << 24) + (i11 << 16) + (i12 << 8) + i13;
            }
            throw new IOException("Invalid byte order: " + this.f23704c);
        }

        @Override // java.io.DataInput
        public final String readLine() throws IOException {
            return null;
        }

        @Override // java.io.DataInput
        public final long readLong() throws IOException {
            long j;
            long j10;
            this.f23703b += 8;
            DataInputStream dataInputStream = this.f23702a;
            int i10 = dataInputStream.read();
            int i11 = dataInputStream.read();
            int i12 = dataInputStream.read();
            int i13 = dataInputStream.read();
            int i14 = dataInputStream.read();
            int i15 = dataInputStream.read();
            int i16 = dataInputStream.read();
            int i17 = dataInputStream.read();
            if ((i10 | i11 | i12 | i13 | i14 | i15 | i16 | i17) < 0) {
                throw new EOFException();
            }
            ByteOrder byteOrder = this.f23704c;
            if (byteOrder == ByteOrder.LITTLE_ENDIAN) {
                j = (((long) i17) << 56) + (((long) i16) << 48) + (((long) i15) << 40) + (((long) i14) << 32) + (((long) i13) << 24) + (((long) i12) << 16) + (((long) i11) << 8);
                j10 = i10;
            } else {
                if (byteOrder != ByteOrder.BIG_ENDIAN) {
                    throw new IOException("Invalid byte order: " + this.f23704c);
                }
                j = (((long) i10) << 56) + (((long) i11) << 48) + (((long) i12) << 40) + (((long) i13) << 32) + (((long) i14) << 24) + (((long) i15) << 16) + (((long) i16) << 8);
                j10 = i17;
            }
            return j + j10;
        }

        @Override // java.io.DataInput
        public final short readShort() throws IOException {
            this.f23703b += 2;
            DataInputStream dataInputStream = this.f23702a;
            int i10 = dataInputStream.read();
            int i11 = dataInputStream.read();
            if ((i10 | i11) < 0) {
                throw new EOFException();
            }
            ByteOrder byteOrder = this.f23704c;
            if (byteOrder == ByteOrder.LITTLE_ENDIAN) {
                return (short) ((i11 << 8) + i10);
            }
            if (byteOrder == ByteOrder.BIG_ENDIAN) {
                return (short) ((i10 << 8) + i11);
            }
            throw new IOException("Invalid byte order: " + this.f23704c);
        }

        @Override // java.io.DataInput
        public final String readUTF() throws IOException {
            this.f23703b += 2;
            return this.f23702a.readUTF();
        }

        @Override // java.io.DataInput
        public final int readUnsignedByte() throws IOException {
            this.f23703b++;
            return this.f23702a.readUnsignedByte();
        }

        @Override // java.io.DataInput
        public final int readUnsignedShort() throws IOException {
            this.f23703b += 2;
            DataInputStream dataInputStream = this.f23702a;
            int i10 = dataInputStream.read();
            int i11 = dataInputStream.read();
            if ((i10 | i11) < 0) {
                throw new EOFException();
            }
            ByteOrder byteOrder = this.f23704c;
            if (byteOrder == ByteOrder.LITTLE_ENDIAN) {
                return (i11 << 8) + i10;
            }
            if (byteOrder == ByteOrder.BIG_ENDIAN) {
                return (i10 << 8) + i11;
            }
            throw new IOException("Invalid byte order: " + this.f23704c);
        }

        @Override // java.io.InputStream
        public final void reset() {
            throw new UnsupportedOperationException("Reset is currently unsupported");
        }

        @Override // java.io.DataInput
        public final int skipBytes(int i10) throws IOException {
            throw new UnsupportedOperationException("skipBytes is currently unsupported");
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f23707a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f23708b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f23709c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final byte[] f23710d;

        public c(int i10, byte[] bArr, int i11) {
            this(-1L, bArr, i10, i11);
        }

        public c(long j, byte[] bArr, int i10, int i11) {
            this.f23707a = i10;
            this.f23708b = i11;
            this.f23709c = j;
            this.f23710d = bArr;
        }

        public static c a(long j, ByteOrder byteOrder) {
            long[] jArr = {j};
            ByteBuffer byteBufferWrap = ByteBuffer.wrap(new byte[a.D[4]]);
            byteBufferWrap.order(byteOrder);
            byteBufferWrap.putInt((int) jArr[0]);
            return new c(4, byteBufferWrap.array(), 1);
        }

        public static c b(e eVar, ByteOrder byteOrder) {
            e[] eVarArr = {eVar};
            ByteBuffer byteBufferWrap = ByteBuffer.wrap(new byte[a.D[5]]);
            byteBufferWrap.order(byteOrder);
            e eVar2 = eVarArr[0];
            byteBufferWrap.putInt((int) eVar2.f23715a);
            byteBufferWrap.putInt((int) eVar2.f23716b);
            return new c(5, byteBufferWrap.array(), 1);
        }

        public static c c(int i10, ByteOrder byteOrder) {
            ByteBuffer byteBufferWrap = ByteBuffer.wrap(new byte[a.D[3]]);
            byteBufferWrap.order(byteOrder);
            byteBufferWrap.putShort((short) new int[]{i10}[0]);
            return new c(3, byteBufferWrap.array(), 1);
        }

        public final double d(ByteOrder byteOrder) throws Throwable {
            Object objG = g(byteOrder);
            if (objG == null) {
                throw new NumberFormatException("NULL can't be converted to a double value");
            }
            if (objG instanceof String) {
                return Double.parseDouble((String) objG);
            }
            if (objG instanceof long[]) {
                long[] jArr = (long[]) objG;
                if (jArr.length == 1) {
                    return jArr[0];
                }
                throw new NumberFormatException("There are more than one component");
            }
            if (objG instanceof int[]) {
                int[] iArr = (int[]) objG;
                if (iArr.length == 1) {
                    return iArr[0];
                }
                throw new NumberFormatException("There are more than one component");
            }
            if (objG instanceof double[]) {
                double[] dArr = (double[]) objG;
                if (dArr.length == 1) {
                    return dArr[0];
                }
                throw new NumberFormatException("There are more than one component");
            }
            if (!(objG instanceof e[])) {
                throw new NumberFormatException("Couldn't find a double value");
            }
            e[] eVarArr = (e[]) objG;
            if (eVarArr.length != 1) {
                throw new NumberFormatException("There are more than one component");
            }
            e eVar = eVarArr[0];
            return eVar.f23715a / eVar.f23716b;
        }

        public final int e(ByteOrder byteOrder) {
            Object objG = g(byteOrder);
            if (objG == null) {
                throw new NumberFormatException("NULL can't be converted to a integer value");
            }
            if (objG instanceof String) {
                return Integer.parseInt((String) objG);
            }
            if (objG instanceof long[]) {
                long[] jArr = (long[]) objG;
                if (jArr.length == 1) {
                    return (int) jArr[0];
                }
                throw new NumberFormatException("There are more than one component");
            }
            if (!(objG instanceof int[])) {
                throw new NumberFormatException("Couldn't find a integer value");
            }
            int[] iArr = (int[]) objG;
            if (iArr.length == 1) {
                return iArr[0];
            }
            throw new NumberFormatException("There are more than one component");
        }

        public final String f(ByteOrder byteOrder) throws Throwable {
            Object objG = g(byteOrder);
            if (objG == null) {
                return null;
            }
            if (objG instanceof String) {
                return (String) objG;
            }
            StringBuilder sb2 = new StringBuilder();
            int i10 = 0;
            if (objG instanceof long[]) {
                long[] jArr = (long[]) objG;
                while (i10 < jArr.length) {
                    sb2.append(jArr[i10]);
                    i10++;
                    if (i10 != jArr.length) {
                        sb2.append(",");
                    }
                }
                return sb2.toString();
            }
            if (objG instanceof int[]) {
                int[] iArr = (int[]) objG;
                while (i10 < iArr.length) {
                    sb2.append(iArr[i10]);
                    i10++;
                    if (i10 != iArr.length) {
                        sb2.append(",");
                    }
                }
                return sb2.toString();
            }
            if (objG instanceof double[]) {
                double[] dArr = (double[]) objG;
                while (i10 < dArr.length) {
                    sb2.append(dArr[i10]);
                    i10++;
                    if (i10 != dArr.length) {
                        sb2.append(",");
                    }
                }
                return sb2.toString();
            }
            if (!(objG instanceof e[])) {
                return null;
            }
            e[] eVarArr = (e[]) objG;
            while (i10 < eVarArr.length) {
                sb2.append(eVarArr[i10].f23715a);
                sb2.append('/');
                sb2.append(eVarArr[i10].f23716b);
                i10++;
                if (i10 != eVarArr.length) {
                    sb2.append(",");
                }
            }
            return sb2.toString();
        }

        /* JADX WARN: Code duplicated, block: B:103:0x012e A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Not initialized variable reg: 4, insn: 0x0032: MOVE (r3 I:??[OBJECT, ARRAY]) = (r4 I:??[OBJECT, ARRAY]), block:B:17:0x0032 */
        /* JADX WARN: Type inference failed for: r14v11, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r14v19, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r14v23, types: [int[]] */
        /* JADX WARN: Type inference failed for: r14v24, types: [long[]] */
        /* JADX WARN: Type inference failed for: r14v25, types: [h1.a$e[]] */
        /* JADX WARN: Type inference failed for: r14v26, types: [int[]] */
        /* JADX WARN: Type inference failed for: r14v27, types: [int[]] */
        /* JADX WARN: Type inference failed for: r14v28, types: [h1.a$e[]] */
        /* JADX WARN: Type inference failed for: r14v29, types: [double[]] */
        /* JADX WARN: Type inference failed for: r14v30, types: [java.io.Serializable] */
        /* JADX WARN: Type inference failed for: r14v31, types: [double[]] */
        public final Serializable g(ByteOrder byteOrder) throws Throwable {
            b bVar;
            InputStream inputStream;
            ?? str;
            byte b10;
            byte[] bArr = this.f23710d;
            InputStream inputStream2 = null;
            try {
                try {
                    bVar = new b(bArr);
                    try {
                        bVar.f23704c = byteOrder;
                        int i10 = this.f23707a;
                        int length = 0;
                        int i11 = this.f23708b;
                        switch (i10) {
                            case 1:
                            case 6:
                                if (bArr.length == 1 && (b10 = bArr[0]) >= 0 && b10 <= 1) {
                                    String str2 = new String(new char[]{(char) (b10 + 48)});
                                    try {
                                        bVar.close();
                                        return str2;
                                    } catch (IOException e10) {
                                        Log.e("ExifInterface", "IOException occurred while closing InputStream", e10);
                                        return str2;
                                    }
                                }
                                str = new String(bArr, a.M);
                                break;
                                break;
                            case 2:
                            case 7:
                                if (i11 >= a.E.length) {
                                    int i12 = 0;
                                    while (true) {
                                        byte[] bArr2 = a.E;
                                        if (i12 >= bArr2.length) {
                                            length = bArr2.length;
                                            break;
                                        }
                                        if (bArr[i12] != bArr2[i12]) {
                                            break;
                                        }
                                        i12++;
                                    }
                                }
                                StringBuilder sb2 = new StringBuilder();
                                while (length < i11) {
                                    byte b11 = bArr[length];
                                    if (b11 == 0) {
                                        break;
                                    }
                                    if (b11 >= 32) {
                                        sb2.append((char) b11);
                                    } else {
                                        sb2.append('?');
                                    }
                                    length++;
                                }
                                str = sb2.toString();
                                break;
                            case 3:
                                str = new int[i11];
                                while (length < i11) {
                                    str[length] = bVar.readUnsignedShort();
                                    length++;
                                }
                                break;
                            case 4:
                                str = new long[i11];
                                while (length < i11) {
                                    str[length] = ((long) bVar.readInt()) & 4294967295L;
                                    length++;
                                }
                                break;
                            case 5:
                                str = new e[i11];
                                while (length < i11) {
                                    str[length] = new e(((long) bVar.readInt()) & 4294967295L, ((long) bVar.readInt()) & 4294967295L);
                                    length++;
                                }
                                break;
                            case 8:
                                str = new int[i11];
                                while (length < i11) {
                                    str[length] = bVar.readShort();
                                    length++;
                                }
                                break;
                            case 9:
                                str = new int[i11];
                                while (length < i11) {
                                    str[length] = bVar.readInt();
                                    length++;
                                }
                                break;
                            case 10:
                                str = new e[i11];
                                while (length < i11) {
                                    str[length] = new e(bVar.readInt(), bVar.readInt());
                                    length++;
                                }
                                break;
                            case 11:
                                str = new double[i11];
                                while (length < i11) {
                                    str[length] = bVar.readFloat();
                                    length++;
                                }
                                break;
                            case 12:
                                str = new double[i11];
                                while (length < i11) {
                                    str[length] = bVar.readDouble();
                                    length++;
                                }
                                break;
                            default:
                                try {
                                    bVar.close();
                                    return null;
                                } catch (IOException e11) {
                                    Log.e("ExifInterface", "IOException occurred while closing InputStream", e11);
                                    return null;
                                }
                        }
                        try {
                            bVar.close();
                            return str;
                        } catch (IOException e12) {
                            Log.e("ExifInterface", "IOException occurred while closing InputStream", e12);
                            return str;
                        }
                    } catch (IOException e13) {
                        e = e13;
                        Log.w("ExifInterface", "IOException occurred during reading a value", e);
                        if (bVar != null) {
                            try {
                                bVar.close();
                            } catch (IOException e14) {
                                Log.e("ExifInterface", "IOException occurred while closing InputStream", e14);
                            }
                        }
                        return null;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    inputStream2 = inputStream;
                    if (inputStream2 != null) {
                        try {
                            inputStream2.close();
                        } catch (IOException e15) {
                            Log.e("ExifInterface", "IOException occurred while closing InputStream", e15);
                        }
                    }
                    throw th;
                }
            } catch (IOException e16) {
                e = e16;
                bVar = null;
            } catch (Throwable th3) {
                th = th3;
                if (inputStream2 != null) {
                    inputStream2.close();
                }
                throw th;
            }
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("(");
            sb2.append(a.C[this.f23707a]);
            sb2.append(", data length:");
            return g.c(sb2, this.f23710d.length, ")");
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f23711a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f23712b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f23713c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f23714d;

        public d(int i10, String str, int i11, int i12) {
            this.f23712b = str;
            this.f23711a = i10;
            this.f23713c = i11;
            this.f23714d = i12;
        }

        public d(String str, int i10, int i11) {
            this.f23712b = str;
            this.f23711a = i10;
            this.f23713c = i11;
            this.f23714d = -1;
        }
    }

    public static class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f23715a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f23716b;

        public e(long j, long j10) {
            if (j10 == 0) {
                this.f23715a = 0L;
                this.f23716b = 1L;
            } else {
                this.f23715a = j;
                this.f23716b = j10;
            }
        }

        public final String toString() {
            return this.f23715a + "/" + this.f23716b;
        }
    }

    public static class f extends b {
        public f(InputStream inputStream) throws IOException {
            super(inputStream);
            if (!inputStream.markSupported()) {
                throw new IllegalArgumentException("Cannot create SeekableByteOrderedDataInputStream with stream that does not support mark/reset");
            }
            this.f23702a.mark(NetworkUtil.UNAVAILABLE);
        }

        public f(byte[] bArr) throws IOException {
            super(bArr);
            this.f23702a.mark(NetworkUtil.UNAVAILABLE);
        }

        public final void b(long j) throws IOException {
            int i10 = this.f23703b;
            if (i10 > j) {
                this.f23703b = 0;
                this.f23702a.reset();
            } else {
                j -= (long) i10;
            }
            a((int) j);
        }
    }

    static {
        "VP8X".getBytes(Charset.defaultCharset());
        "VP8L".getBytes(Charset.defaultCharset());
        "VP8 ".getBytes(Charset.defaultCharset());
        "ANIM".getBytes(Charset.defaultCharset());
        "ANMF".getBytes(Charset.defaultCharset());
        C = new String[]{"", "BYTE", "STRING", "USHORT", "ULONG", "URATIONAL", "SBYTE", "UNDEFINED", "SSHORT", "SLONG", "SRATIONAL", "SINGLE", "DOUBLE", "IFD"};
        D = new int[]{0, 1, 1, 2, 4, 8, 1, 1, 2, 4, 8, 4, 8, 1};
        E = new byte[]{65, 83, 67, 73, 73, 0, 0, 0};
        d[] dVarArr = {new d("NewSubfileType", 254, 4), new d("SubfileType", SnappyFramed.STREAM_IDENTIFIER_FLAG, 4), new d(256, "ImageWidth", 3, 4), new d(257, "ImageLength", 3, 4), new d("BitsPerSample", MediaPlayer.Event.Opening, 3), new d("Compression", MediaPlayer.Event.Buffering, 3), new d("PhotometricInterpretation", MediaPlayer.Event.Stopped, 3), new d("ImageDescription", 270, 2), new d("Make", 271, 2), new d("Model", XmlConsts.XML_V_11, 2), new d(MediaPlayer.Event.LengthChanged, "StripOffsets", 3, 4), new d("Orientation", MediaPlayer.Event.Vout, 3), new d("SamplesPerPixel", MediaPlayer.Event.ESDeleted, 3), new d(MediaPlayer.Event.ESSelected, "RowsPerStrip", 3, 4), new d(279, "StripByteCounts", 3, 4), new d("XResolution", 282, 5), new d("YResolution", 283, 5), new d("PlanarConfiguration", 284, 3), new d("ResolutionUnit", 296, 3), new d("TransferFunction", an.f14149o, 3), new d("Software", 305, 2), new d("DateTime", 306, 2), new d("Artist", 315, 2), new d("WhitePoint", 318, 5), new d("PrimaryChromaticities", 319, 5), new d("SubIFDPointer", 330, 4), new d("JPEGInterchangeFormat", 513, 4), new d("JPEGInterchangeFormatLength", IMediaList.Event.ItemDeleted, 4), new d("YCbCrCoefficients", 529, 5), new d("YCbCrSubSampling", 530, 3), new d("YCbCrPositioning", 531, 3), new d("ReferenceBlackWhite", 532, 5), new d("Copyright", 33432, 2), new d("ExifIFDPointer", 34665, 4), new d("GPSInfoIFDPointer", 34853, 4), new d("SensorTopBorder", 4, 4), new d("SensorLeftBorder", 5, 4), new d("SensorBottomBorder", 6, 4), new d("SensorRightBorder", 7, 4), new d("ISO", 23, 3), new d("JpgFromRaw", 46, 7), new d("Xmp", 700, 1)};
        d[] dVarArr2 = {new d("ExposureTime", 33434, 5), new d("FNumber", 33437, 5), new d("ExposureProgram", 34850, 3), new d("SpectralSensitivity", 34852, 2), new d("PhotographicSensitivity", 34855, 3), new d("OECF", 34856, 7), new d("SensitivityType", 34864, 3), new d("StandardOutputSensitivity", 34865, 4), new d("RecommendedExposureIndex", 34866, 4), new d("ISOSpeed", 34867, 4), new d("ISOSpeedLatitudeyyy", 34868, 4), new d("ISOSpeedLatitudezzz", 34869, 4), new d("ExifVersion", 36864, 2), new d("DateTimeOriginal", 36867, 2), new d("DateTimeDigitized", 36868, 2), new d("OffsetTime", 36880, 2), new d("OffsetTimeOriginal", 36881, 2), new d("OffsetTimeDigitized", 36882, 2), new d("ComponentsConfiguration", 37121, 7), new d("CompressedBitsPerPixel", 37122, 5), new d("ShutterSpeedValue", 37377, 10), new d("ApertureValue", 37378, 5), new d("BrightnessValue", 37379, 10), new d("ExposureBiasValue", 37380, 10), new d("MaxApertureValue", 37381, 5), new d("SubjectDistance", 37382, 5), new d("MeteringMode", 37383, 3), new d("LightSource", 37384, 3), new d("Flash", 37385, 3), new d("FocalLength", 37386, 5), new d("SubjectArea", 37396, 3), new d("MakerNote", 37500, 7), new d("UserComment", 37510, 7), new d("SubSecTime", 37520, 2), new d("SubSecTimeOriginal", 37521, 2), new d("SubSecTimeDigitized", 37522, 2), new d("FlashpixVersion", 40960, 7), new d("ColorSpace", 40961, 3), new d(40962, "PixelXDimension", 3, 4), new d(40963, "PixelYDimension", 3, 4), new d("RelatedSoundFile", 40964, 2), new d("InteroperabilityIFDPointer", 40965, 4), new d("FlashEnergy", 41483, 5), new d("SpatialFrequencyResponse", 41484, 7), new d("FocalPlaneXResolution", 41486, 5), new d("FocalPlaneYResolution", 41487, 5), new d("FocalPlaneResolutionUnit", 41488, 3), new d("SubjectLocation", 41492, 3), new d("ExposureIndex", 41493, 5), new d("SensingMethod", 41495, 3), new d("FileSource", 41728, 7), new d("SceneType", 41729, 7), new d("CFAPattern", 41730, 7), new d("CustomRendered", 41985, 3), new d("ExposureMode", 41986, 3), new d("WhiteBalance", 41987, 3), new d("DigitalZoomRatio", 41988, 5), new d("FocalLengthIn35mmFilm", 41989, 3), new d("SceneCaptureType", 41990, 3), new d("GainControl", 41991, 3), new d("Contrast", 41992, 3), new d("Saturation", 41993, 3), new d("Sharpness", 41994, 3), new d("DeviceSettingDescription", 41995, 7), new d("SubjectDistanceRange", 41996, 3), new d("ImageUniqueID", 42016, 2), new d("CameraOwnerName", 42032, 2), new d("BodySerialNumber", 42033, 2), new d("LensSpecification", 42034, 5), new d("LensMake", 42035, 2), new d("LensModel", 42036, 2), new d("Gamma", 42240, 5), new d("DNGVersion", 50706, 1), new d(50720, "DefaultCropSize", 3, 4)};
        d[] dVarArr3 = {new d("GPSVersionID", 0, 1), new d("GPSLatitudeRef", 1, 2), new d(2, "GPSLatitude", 5, 10), new d("GPSLongitudeRef", 3, 2), new d(4, "GPSLongitude", 5, 10), new d("GPSAltitudeRef", 5, 1), new d("GPSAltitude", 6, 5), new d("GPSTimeStamp", 7, 5), new d("GPSSatellites", 8, 2), new d("GPSStatus", 9, 2), new d("GPSMeasureMode", 10, 2), new d("GPSDOP", 11, 5), new d("GPSSpeedRef", 12, 2), new d("GPSSpeed", 13, 5), new d("GPSTrackRef", 14, 2), new d("GPSTrack", 15, 5), new d("GPSImgDirectionRef", 16, 2), new d("GPSImgDirection", 17, 5), new d("GPSMapDatum", 18, 2), new d("GPSDestLatitudeRef", 19, 2), new d("GPSDestLatitude", 20, 5), new d("GPSDestLongitudeRef", 21, 2), new d("GPSDestLongitude", 22, 5), new d("GPSDestBearingRef", 23, 2), new d("GPSDestBearing", 24, 5), new d("GPSDestDistanceRef", 25, 2), new d("GPSDestDistance", 26, 5), new d("GPSProcessingMethod", 27, 7), new d("GPSAreaInformation", 28, 7), new d("GPSDateStamp", 29, 2), new d("GPSDifferential", 30, 3), new d("GPSHPositioningError", 31, 5)};
        d[] dVarArr4 = {new d("InteroperabilityIndex", 1, 2)};
        d[] dVarArr5 = {new d("NewSubfileType", 254, 4), new d("SubfileType", SnappyFramed.STREAM_IDENTIFIER_FLAG, 4), new d(256, "ThumbnailImageWidth", 3, 4), new d(257, "ThumbnailImageLength", 3, 4), new d("BitsPerSample", MediaPlayer.Event.Opening, 3), new d("Compression", MediaPlayer.Event.Buffering, 3), new d("PhotometricInterpretation", MediaPlayer.Event.Stopped, 3), new d("ImageDescription", 270, 2), new d("Make", 271, 2), new d("Model", XmlConsts.XML_V_11, 2), new d(MediaPlayer.Event.LengthChanged, "StripOffsets", 3, 4), new d("ThumbnailOrientation", MediaPlayer.Event.Vout, 3), new d("SamplesPerPixel", MediaPlayer.Event.ESDeleted, 3), new d(MediaPlayer.Event.ESSelected, "RowsPerStrip", 3, 4), new d(279, "StripByteCounts", 3, 4), new d("XResolution", 282, 5), new d("YResolution", 283, 5), new d("PlanarConfiguration", 284, 3), new d("ResolutionUnit", 296, 3), new d("TransferFunction", an.f14149o, 3), new d("Software", 305, 2), new d("DateTime", 306, 2), new d("Artist", 315, 2), new d("WhitePoint", 318, 5), new d("PrimaryChromaticities", 319, 5), new d("SubIFDPointer", 330, 4), new d("JPEGInterchangeFormat", 513, 4), new d("JPEGInterchangeFormatLength", IMediaList.Event.ItemDeleted, 4), new d("YCbCrCoefficients", 529, 5), new d("YCbCrSubSampling", 530, 3), new d("YCbCrPositioning", 531, 3), new d("ReferenceBlackWhite", 532, 5), new d("Copyright", 33432, 2), new d("ExifIFDPointer", 34665, 4), new d("GPSInfoIFDPointer", 34853, 4), new d("DNGVersion", 50706, 1), new d(50720, "DefaultCropSize", 3, 4)};
        F = new d("StripOffsets", MediaPlayer.Event.LengthChanged, 3);
        G = new d[][]{dVarArr, dVarArr2, dVarArr3, dVarArr4, dVarArr5, dVarArr, new d[]{new d("ThumbnailImage", 256, 7), new d("CameraSettingsIFDPointer", 8224, 4), new d("ImageProcessingIFDPointer", 8256, 4)}, new d[]{new d("PreviewImageStart", 257, 4), new d("PreviewImageLength", MediaPlayer.Event.Opening, 4)}, new d[]{new d("AspectFrame", 4371, 3)}, new d[]{new d("ColorSpace", 55, 3)}};
        H = new d[]{new d("SubIFDPointer", 330, 4), new d("ExifIFDPointer", 34665, 4), new d("GPSInfoIFDPointer", 34853, 4), new d("InteroperabilityIFDPointer", 40965, 4), new d("CameraSettingsIFDPointer", 8224, 1), new d("ImageProcessingIFDPointer", 8256, 1)};
        I = new HashMap[10];
        J = new HashMap[10];
        K = new HashSet<>(Arrays.asList("FNumber", "DigitalZoomRatio", "ExposureTime", "SubjectDistance", "GPSTimeStamp"));
        L = new HashMap<>();
        Charset charsetForName = Charset.forName(CharsetNames.CS_US_ASCII);
        M = charsetForName;
        N = "Exif\u0000\u0000".getBytes(charsetForName);
        O = "http://ns.adobe.com/xap/1.0/\u0000".getBytes(charsetForName);
        Locale locale = Locale.US;
        new SimpleDateFormat("yyyy:MM:dd HH:mm:ss", locale).setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
        new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", locale).setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
        int i10 = 0;
        while (true) {
            d[][] dVarArr6 = G;
            if (i10 >= dVarArr6.length) {
                HashMap<Integer, Integer> map = L;
                d[] dVarArr7 = H;
                map.put(Integer.valueOf(dVarArr7[0].f23711a), 5);
                map.put(Integer.valueOf(dVarArr7[1].f23711a), 1);
                map.put(Integer.valueOf(dVarArr7[2].f23711a), 2);
                map.put(Integer.valueOf(dVarArr7[3].f23711a), 3);
                map.put(Integer.valueOf(dVarArr7[4].f23711a), 7);
                map.put(Integer.valueOf(dVarArr7[5].f23711a), 8);
                Pattern.compile(".*[1-9].*");
                Pattern.compile("^(\\d{2}):(\\d{2}):(\\d{2})$");
                Pattern.compile("^(\\d{4}):(\\d{2}):(\\d{2})\\s(\\d{2}):(\\d{2}):(\\d{2})$");
                Pattern.compile("^(\\d{4})-(\\d{2})-(\\d{2})\\s(\\d{2}):(\\d{2}):(\\d{2})$");
                return;
            }
            I[i10] = new HashMap<>();
            J[i10] = new HashMap<>();
            for (d dVar : dVarArr6[i10]) {
                I[i10].put(Integer.valueOf(dVar.f23711a), dVar);
                J[i10].put(dVar.f23712b, dVar);
            }
            i10++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:42:0x00a8 A[Catch: all -> 0x002e, TRY_ENTER, TRY_LEAVE, TryCatch #2 {all -> 0x002e, blocks: (B:3:0x001f, B:5:0x0022, B:12:0x0037, B:18:0x0054, B:20:0x005f, B:28:0x0075, B:23:0x0066, B:26:0x006e, B:27:0x0072, B:29:0x007f, B:31:0x0088, B:33:0x008e, B:35:0x0094, B:37:0x009a, B:42:0x00a8), top: B:52:0x001f }] */
    /* JADX WARN: Code duplicated, block: B:55:? A[RETURN, SYNTHETIC] */
    public a(h hVar) throws Throwable {
        d[][] dVarArr = G;
        this.f23693c = new HashMap[dVarArr.length];
        this.f23694d = new HashSet(dVarArr.length);
        this.f23695e = ByteOrder.BIG_ENDIAN;
        this.f23691a = null;
        boolean z10 = f23676k;
        for (int i10 = 0; i10 < dVarArr.length; i10++) {
            try {
                try {
                    this.f23693c[i10] = new HashMap<>();
                } catch (Throwable th2) {
                    a();
                    if (z10) {
                        p();
                    }
                    throw th2;
                }
            } catch (IOException e10) {
                e = e10;
                if (z10) {
                    Log.w("ExifInterface", "Invalid image: ExifInterface got an unsupported image format file(ExifInterface supports JPEG and some RAW image formats only) or a corrupted JPEG file to ExifInterface.", e);
                }
                a();
                if (!z10) {
                    return;
                }
            } catch (UnsupportedOperationException e11) {
                e = e11;
                if (z10) {
                    Log.w("ExifInterface", "Invalid image: ExifInterface got an unsupported image format file(ExifInterface supports JPEG and some RAW image formats only) or a corrupted JPEG file to ExifInterface.", e);
                }
                a();
                if (!z10) {
                    return;
                }
            }
        }
        BufferedInputStream bufferedInputStream = new BufferedInputStream(hVar, 5000);
        int iF = f(bufferedInputStream);
        this.f23692b = iF;
        if (iF == 4 || iF == 9 || iF == 13 || iF == 14) {
            b bVar = new b(bufferedInputStream);
            int i11 = this.f23692b;
            if (i11 == 4) {
                e(bVar, 0, 0);
            } else if (i11 == 13) {
                h(bVar);
            } else if (i11 == 9) {
                i(bVar);
            } else if (i11 == 14) {
                l(bVar);
            }
        } else {
            f fVar = new f(bufferedInputStream);
            int i12 = this.f23692b;
            if (i12 == 12) {
                d(fVar);
            } else if (i12 == 7) {
                g(fVar);
            } else if (i12 == 10) {
                k(fVar);
            } else {
                j(fVar);
            }
            fVar.b(this.f23697g);
            u(fVar);
        }
        a();
        if (!z10) {
            return;
        }
        p();
    }

    public static ByteOrder q(b bVar) throws IOException {
        short s10 = bVar.readShort();
        if (s10 == 18761) {
            return ByteOrder.LITTLE_ENDIAN;
        }
        if (s10 == 19789) {
            return ByteOrder.BIG_ENDIAN;
        }
        throw new IOException("Invalid byte order: " + Integer.toHexString(s10));
    }

    public final void a() {
        String strB = b("DateTimeOriginal");
        HashMap<String, c>[] mapArr = this.f23693c;
        if (strB != null && b("DateTime") == null) {
            HashMap<String, c> map = mapArr[0];
            byte[] bytes = strB.concat(PossibleNamesCollector.MAGIC).getBytes(M);
            map.put("DateTime", new c(2, bytes, bytes.length));
        }
        if (b("ImageWidth") == null) {
            mapArr[0].put("ImageWidth", c.a(0L, this.f23695e));
        }
        if (b("ImageLength") == null) {
            mapArr[0].put("ImageLength", c.a(0L, this.f23695e));
        }
        if (b("Orientation") == null) {
            mapArr[0].put("Orientation", c.a(0L, this.f23695e));
        }
        if (b("LightSource") == null) {
            mapArr[1].put("LightSource", c.a(0L, this.f23695e));
        }
    }

    public final String b(String str) {
        c cVarC = c(str);
        if (cVarC != null) {
            int i10 = cVarC.f23707a;
            if (!K.contains(str)) {
                return cVarC.f(this.f23695e);
            }
            if (str.equals("GPSTimeStamp")) {
                if (i10 != 5 && i10 != 10) {
                    Log.w("ExifInterface", "GPS Timestamp format is not rational. format=" + i10);
                    return null;
                }
                e[] eVarArr = (e[]) cVarC.g(this.f23695e);
                if (eVarArr == null || eVarArr.length != 3) {
                    Log.w("ExifInterface", "Invalid GPS Timestamp array. array=" + Arrays.toString(eVarArr));
                    return null;
                }
                e eVar = eVarArr[0];
                Integer numValueOf = Integer.valueOf((int) (eVar.f23715a / eVar.f23716b));
                e eVar2 = eVarArr[1];
                Integer numValueOf2 = Integer.valueOf((int) (eVar2.f23715a / eVar2.f23716b));
                e eVar3 = eVarArr[2];
                return String.format("%02d:%02d:%02d", numValueOf, numValueOf2, Integer.valueOf((int) (eVar3.f23715a / eVar3.f23716b)));
            }
            try {
                return Double.toString(cVarC.d(this.f23695e));
            } catch (NumberFormatException unused) {
            }
        }
        return null;
    }

    public final c c(String str) {
        if ("ISOSpeedRatings".equals(str)) {
            str = "PhotographicSensitivity";
        }
        for (int i10 = 0; i10 < G.length; i10++) {
            c cVar = this.f23693c[i10].get(str);
            if (cVar != null) {
                return cVar;
            }
        }
        return null;
    }

    public final void d(f fVar) throws IOException {
        String strExtractMetadata;
        String strExtractMetadata2;
        String strExtractMetadata3;
        int i10;
        if (Build.VERSION.SDK_INT < 28) {
            throw new UnsupportedOperationException("Reading EXIF from HEIF files is supported from SDK 28 and above");
        }
        MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
        try {
            try {
                h1.b.C0237b.a(mediaMetadataRetriever, new C0236a(fVar));
                String strExtractMetadata4 = mediaMetadataRetriever.extractMetadata(33);
                String strExtractMetadata5 = mediaMetadataRetriever.extractMetadata(34);
                String strExtractMetadata6 = mediaMetadataRetriever.extractMetadata(26);
                String strExtractMetadata7 = mediaMetadataRetriever.extractMetadata(17);
                if (XmlConsts.XML_SA_YES.equals(strExtractMetadata6)) {
                    strExtractMetadata = mediaMetadataRetriever.extractMetadata(29);
                    strExtractMetadata2 = mediaMetadataRetriever.extractMetadata(30);
                    strExtractMetadata3 = mediaMetadataRetriever.extractMetadata(31);
                } else if (XmlConsts.XML_SA_YES.equals(strExtractMetadata7)) {
                    strExtractMetadata = mediaMetadataRetriever.extractMetadata(18);
                    strExtractMetadata2 = mediaMetadataRetriever.extractMetadata(19);
                    strExtractMetadata3 = mediaMetadataRetriever.extractMetadata(24);
                } else {
                    strExtractMetadata = null;
                    strExtractMetadata2 = null;
                    strExtractMetadata3 = null;
                }
                HashMap<String, c>[] mapArr = this.f23693c;
                if (strExtractMetadata != null) {
                    mapArr[0].put("ImageWidth", c.c(Integer.parseInt(strExtractMetadata), this.f23695e));
                }
                if (strExtractMetadata2 != null) {
                    mapArr[0].put("ImageLength", c.c(Integer.parseInt(strExtractMetadata2), this.f23695e));
                }
                if (strExtractMetadata3 != null) {
                    int i11 = Integer.parseInt(strExtractMetadata3);
                    if (i11 == 90) {
                        i10 = 6;
                    } else if (i11 != 180) {
                        i10 = i11 != 270 ? 1 : 8;
                    } else {
                        i10 = 3;
                    }
                    mapArr[0].put("Orientation", c.c(i10, this.f23695e));
                }
                if (strExtractMetadata4 != null && strExtractMetadata5 != null) {
                    int i12 = Integer.parseInt(strExtractMetadata4);
                    int i13 = Integer.parseInt(strExtractMetadata5);
                    if (i13 <= 6) {
                        throw new IOException("Invalid exif length");
                    }
                    fVar.b(i12);
                    byte[] bArr = new byte[6];
                    fVar.readFully(bArr);
                    int i14 = i12 + 6;
                    int i15 = i13 - 6;
                    if (!Arrays.equals(bArr, N)) {
                        throw new IOException("Invalid identifier");
                    }
                    byte[] bArr2 = new byte[i15];
                    fVar.readFully(bArr2);
                    this.f23697g = i14;
                    r(0, bArr2);
                }
                mediaMetadataRetriever.release();
            } catch (RuntimeException unused) {
                throw new UnsupportedOperationException("Failed to read EXIF from HEIF file. Given stream is either malformed or unsupported.");
            }
        } catch (Throwable th2) {
            mediaMetadataRetriever.release();
            throw th2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:34:0x006b A[FALL_THROUGH] */
    /* JADX WARN: Code duplicated, block: B:36:0x0072  */
    /* JADX WARN: Code duplicated, block: B:37:0x0075  */
    /* JADX WARN: Code duplicated, block: B:40:0x0089  */
    /* JADX WARN: Code duplicated, block: B:41:0x008c  */
    /* JADX WARN: Code duplicated, block: B:67:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:70:0x00fa A[LOOP:2: B:65:0x00f0->B:70:0x00fa, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:73:0x010c A[EDGE_INSN: B:73:0x010c->B:76:0x013d BREAK  A[LOOP:2: B:65:0x00f0->B:70:0x00fa]] */
    /* JADX WARN: Code duplicated, block: B:78:0x0141 A[LOOP:0: B:10:0x0024->B:78:0x0141, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:95:0x0148 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:0x00fd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:0x013d A[EDGE_INSN: B:99:0x013d->B:76:0x013d BREAK  A[LOOP:2: B:65:0x00f0->B:70:0x00fa], SYNTHETIC] */
    /* JADX WARN: Failed to find 'out' block for switch in B:29:0x005d. Please report as an issue. */
    /* JADX WARN: Failed to find 'out' block for switch in B:30:0x0060. Please report as an issue. */
    /* JADX WARN: Failed to find 'out' block for switch in B:31:0x0063. Please report as an issue. */
    /*  JADX ERROR: UnsupportedOperationException in pass: RegionMakerVisitor
        java.lang.UnsupportedOperationException
        	at java.base/java.util.Collections$UnmodifiableCollection.add(Collections.java:1091)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker$1.leaveRegion(SwitchRegionMaker.java:419)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:31)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaksForCase(SwitchRegionMaker.java:399)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaks(SwitchRegionMaker.java:89)
        	at jadx.core.dex.visitors.regions.PostProcessRegions.leaveRegion(PostProcessRegions.java:31)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:27)
        	at jadx.core.dex.visitors.regions.PostProcessRegions.process(PostProcessRegions.java:21)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:31)
        */
    public final void e(h1.a.b r23, int r24, int r25) throws java.io.IOException {
        /*
            Method dump skipped, instruction units count: 462
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: h1.a.e(h1.a$b, int, int):void");
    }

    /* JADX WARN: Code duplicated, block: B:103:0x012a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:105:0x012d  */
    /* JADX WARN: Code duplicated, block: B:108:0x0133  */
    /* JADX WARN: Code duplicated, block: B:111:0x013b A[LOOP:2: B:106:0x012e->B:111:0x013b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:114:0x0141 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:116:0x0144  */
    /* JADX WARN: Code duplicated, block: B:119:0x014a  */
    /* JADX WARN: Code duplicated, block: B:122:0x0152 A[LOOP:3: B:117:0x0145->B:122:0x0152, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:126:0x015b  */
    /* JADX WARN: Code duplicated, block: B:129:0x0165 A[LOOP:4: B:124:0x0156->B:129:0x0165, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:132:0x016b A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:150:0x00f4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:157:0x013e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:158:0x0139 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:159:0x0155 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:160:0x0150 A[EDGE_INSN: B:160:0x0150->B:121:0x0150 BREAK  A[LOOP:3: B:117:0x0145->B:122:0x0152], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:161:0x0168 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:162:0x0150 A[EDGE_INSN: B:162:0x0150->B:121:0x0150 BREAK  A[LOOP:3: B:117:0x0145->B:122:0x0152], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:168:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:81:0x00f2 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:87:0x0109  */
    /* JADX WARN: Code duplicated, block: B:88:0x010b  */
    public final int f(BufferedInputStream bufferedInputStream) throws Throwable {
        b bVar;
        b bVar2;
        b bVar3;
        b bVar4;
        boolean z10;
        b bVar5;
        b bVar6;
        boolean z11;
        int i10;
        byte[] bArr;
        boolean z12;
        int i11;
        byte[] bArr2;
        int i12;
        byte[] bArr3;
        boolean z13;
        b bVar7;
        short s10;
        long j;
        bufferedInputStream.mark(5000);
        byte[] bArr4 = new byte[5000];
        bufferedInputStream.read(bArr4);
        bufferedInputStream.reset();
        int i13 = 0;
        while (true) {
            byte[] bArr5 = f23681p;
            if (i13 >= bArr5.length) {
                return 4;
            }
            if (bArr4[i13] != bArr5[i13]) {
                byte[] bytes = "FUJIFILMCCD-RAW".getBytes(Charset.defaultCharset());
                int i14 = 0;
                while (true) {
                    if (i14 >= bytes.length) {
                        return 9;
                    }
                    if (bArr4[i14] != bytes[i14]) {
                        try {
                            bVar2 = new b(bArr4);
                            try {
                                long j10 = bVar2.readInt();
                                byte[] bArr6 = new byte[4];
                                bVar2.readFully(bArr6);
                                if (Arrays.equals(bArr6, f23682q)) {
                                    if (j10 == 1) {
                                        j10 = bVar2.readLong();
                                        j = 16;
                                        if (j10 < 16) {
                                        }
                                    } else {
                                        j = 8;
                                    }
                                    long j11 = 5000;
                                    if (j10 > j11) {
                                        j10 = j11;
                                    }
                                    long j12 = j10 - j;
                                    if (j12 >= 8) {
                                        byte[] bArr7 = new byte[4];
                                        long j13 = 0;
                                        boolean z14 = false;
                                        boolean z15 = false;
                                        while (true) {
                                            if (j13 >= j12 / 4) {
                                                break;
                                            }
                                            try {
                                                bVar2.readFully(bArr7);
                                                if (j13 != 1) {
                                                    if (Arrays.equals(bArr7, f23683r)) {
                                                        z14 = true;
                                                    } else if (Arrays.equals(bArr7, f23684s)) {
                                                        z15 = true;
                                                    }
                                                    if (z14 && z15) {
                                                        bVar2.close();
                                                        return 12;
                                                    }
                                                }
                                                j13++;
                                            } catch (EOFException unused) {
                                            }
                                        }
                                    }
                                }
                            } catch (Exception unused2) {
                                if (bVar2 != null) {
                                    break;
                                }
                                bVar4 = new b(bArr4);
                                try {
                                    ByteOrder byteOrderQ = q(bVar4);
                                    this.f23695e = byteOrderQ;
                                    bVar4.f23704c = byteOrderQ;
                                    s10 = bVar4.readShort();
                                    if (s10 != 20306) {
                                        z10 = true;
                                    } else {
                                        z10 = true;
                                    }
                                    bVar4.close();
                                } catch (Exception unused3) {
                                    if (bVar4 != null) {
                                        bVar4.close();
                                    }
                                    z10 = false;
                                } catch (Throwable th2) {
                                    th = th2;
                                    bVar3 = bVar4;
                                    if (bVar3 != null) {
                                        bVar3.close();
                                    }
                                    throw th;
                                }
                                if (z10) {
                                    return 7;
                                }
                                try {
                                    bVar7 = new b(bArr4);
                                    try {
                                        ByteOrder byteOrderQ2 = q(bVar7);
                                        this.f23695e = byteOrderQ2;
                                        bVar7.f23704c = byteOrderQ2;
                                        if (bVar7.readShort() == 85) {
                                            z11 = true;
                                        } else {
                                            z11 = false;
                                        }
                                        bVar7.close();
                                    } catch (Exception unused4) {
                                        bVar6 = bVar7;
                                        if (bVar6 != null) {
                                            bVar6.close();
                                        }
                                        z11 = false;
                                    } catch (Throwable th3) {
                                        th = th3;
                                        bVar5 = bVar7;
                                        if (bVar5 != null) {
                                            bVar5.close();
                                        }
                                        throw th;
                                    }
                                } catch (Exception unused5) {
                                    bVar6 = null;
                                } catch (Throwable th4) {
                                    th = th4;
                                    bVar5 = null;
                                }
                                if (z11) {
                                    return 10;
                                }
                                i10 = 0;
                                while (true) {
                                    bArr = f23686v;
                                    if (i10 < bArr.length) {
                                        z12 = true;
                                        break;
                                    }
                                    if (bArr4[i10] != bArr[i10]) {
                                        z12 = false;
                                        break;
                                    }
                                    i10++;
                                }
                                if (z12) {
                                    return 13;
                                }
                                i11 = 0;
                                while (true) {
                                    bArr2 = f23690z;
                                    if (i11 < bArr2.length) {
                                        i12 = 0;
                                        while (true) {
                                            bArr3 = A;
                                            if (i12 < bArr3.length) {
                                                z13 = true;
                                                break;
                                            }
                                            if (bArr4[bArr2.length + i12 + 4] != bArr3[i12]) {
                                                break;
                                            }
                                            i12++;
                                        }
                                        if (z13) {
                                            return 14;
                                        }
                                        return 0;
                                    }
                                    if (bArr4[i11] != bArr2[i11]) {
                                        break;
                                    }
                                    i11++;
                                }
                                z13 = false;
                                if (z13) {
                                    return 14;
                                }
                                return 0;
                            } catch (Throwable th5) {
                                th = th5;
                                bVar = bVar2;
                                if (bVar != null) {
                                    bVar.close();
                                }
                                throw th;
                            }
                        } catch (Exception unused6) {
                            bVar2 = null;
                        } catch (Throwable th6) {
                            th = th6;
                            bVar = null;
                        }
                        bVar2.close();
                        try {
                            bVar4 = new b(bArr4);
                            ByteOrder byteOrderQ3 = q(bVar4);
                            this.f23695e = byteOrderQ3;
                            bVar4.f23704c = byteOrderQ3;
                            s10 = bVar4.readShort();
                            if (s10 != 20306 || s10 == 21330) {
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            bVar4.close();
                        } catch (Exception unused7) {
                            bVar4 = null;
                        } catch (Throwable th7) {
                            th = th7;
                            bVar3 = null;
                        }
                        if (z10) {
                            return 7;
                        }
                        bVar7 = new b(bArr4);
                        ByteOrder byteOrderQ4 = q(bVar7);
                        this.f23695e = byteOrderQ4;
                        bVar7.f23704c = byteOrderQ4;
                        if (bVar7.readShort() == 85) {
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                        bVar7.close();
                        if (z11) {
                            return 10;
                        }
                        i10 = 0;
                        while (true) {
                            bArr = f23686v;
                            if (i10 < bArr.length) {
                                z12 = true;
                                break;
                            }
                            if (bArr4[i10] != bArr[i10]) {
                                z12 = false;
                                break;
                            }
                            i10++;
                        }
                        if (z12) {
                            return 13;
                        }
                        i11 = 0;
                        while (true) {
                            bArr2 = f23690z;
                            if (i11 < bArr2.length) {
                                i12 = 0;
                                while (true) {
                                    bArr3 = A;
                                    if (i12 < bArr3.length) {
                                        z13 = true;
                                        break;
                                    }
                                    if (bArr4[bArr2.length + i12 + 4] != bArr3[i12]) {
                                        break;
                                        break;
                                    }
                                    i12++;
                                }
                                if (z13) {
                                    return 14;
                                }
                                return 0;
                            }
                            if (bArr4[i11] != bArr2[i11]) {
                                break;
                                break;
                            }
                            i11++;
                        }
                        z13 = false;
                        if (z13) {
                            return 14;
                        }
                        return 0;
                    }
                    i14++;
                }
            } else {
                i13++;
            }
        }
    }

    public final void g(f fVar) throws IOException {
        int i10;
        int i11;
        j(fVar);
        HashMap<String, c>[] mapArr = this.f23693c;
        c cVar = mapArr[1].get("MakerNote");
        if (cVar != null) {
            f fVar2 = new f(cVar.f23710d);
            fVar2.f23704c = this.f23695e;
            byte[] bArr = f23685t;
            byte[] bArr2 = new byte[bArr.length];
            fVar2.readFully(bArr2);
            fVar2.b(0L);
            byte[] bArr3 = u;
            byte[] bArr4 = new byte[bArr3.length];
            fVar2.readFully(bArr4);
            if (Arrays.equals(bArr2, bArr)) {
                fVar2.b(8L);
            } else if (Arrays.equals(bArr4, bArr3)) {
                fVar2.b(12L);
            }
            s(fVar2, 6);
            c cVar2 = mapArr[7].get("PreviewImageStart");
            c cVar3 = mapArr[7].get("PreviewImageLength");
            if (cVar2 != null && cVar3 != null) {
                mapArr[5].put("JPEGInterchangeFormat", cVar2);
                mapArr[5].put("JPEGInterchangeFormatLength", cVar3);
            }
            c cVar4 = mapArr[8].get("AspectFrame");
            if (cVar4 != null) {
                int[] iArr = (int[]) cVar4.g(this.f23695e);
                if (iArr == null || iArr.length != 4) {
                    Log.w("ExifInterface", "Invalid aspect frame values. frame=" + Arrays.toString(iArr));
                    return;
                }
                int i12 = iArr[2];
                int i13 = iArr[0];
                if (i12 <= i13 || (i10 = iArr[3]) <= (i11 = iArr[1])) {
                    return;
                }
                int i14 = (i12 - i13) + 1;
                int i15 = (i10 - i11) + 1;
                if (i14 < i15) {
                    int i16 = i14 + i15;
                    i15 = i16 - i15;
                    i14 = i16 - i15;
                }
                c cVarC = c.c(i14, this.f23695e);
                c cVarC2 = c.c(i15, this.f23695e);
                mapArr[0].put("ImageWidth", cVarC);
                mapArr[0].put("ImageLength", cVarC2);
            }
        }
    }

    public final void h(b bVar) throws IOException {
        if (f23676k) {
            Objects.toString(bVar);
        }
        bVar.f23704c = ByteOrder.BIG_ENDIAN;
        byte[] bArr = f23686v;
        bVar.a(bArr.length);
        int length = bArr.length;
        while (true) {
            try {
                int i10 = bVar.readInt();
                byte[] bArr2 = new byte[4];
                bVar.readFully(bArr2);
                int i11 = length + 8;
                if (i11 == 16 && !Arrays.equals(bArr2, f23688x)) {
                    throw new IOException("Encountered invalid PNG file--IHDR chunk should appearas the first chunk");
                }
                if (Arrays.equals(bArr2, f23689y)) {
                    return;
                }
                if (Arrays.equals(bArr2, f23687w)) {
                    byte[] bArr3 = new byte[i10];
                    bVar.readFully(bArr3);
                    int i12 = bVar.readInt();
                    CRC32 crc32 = new CRC32();
                    crc32.update(bArr2);
                    crc32.update(bArr3);
                    if (((int) crc32.getValue()) == i12) {
                        this.f23697g = i11;
                        r(0, bArr3);
                        x();
                        u(new b(bArr3));
                        return;
                    }
                    throw new IOException("Encountered invalid CRC value for PNG-EXIF chunk.\n recorded CRC value: " + i12 + ", calculated CRC value: " + crc32.getValue());
                }
                int i13 = i10 + 4;
                bVar.a(i13);
                length = i11 + i13;
            } catch (EOFException unused) {
                throw new IOException("Encountered corrupt PNG file.");
            }
        }
    }

    public final void i(b bVar) throws IOException {
        if (f23676k) {
            Objects.toString(bVar);
        }
        bVar.a(84);
        byte[] bArr = new byte[4];
        byte[] bArr2 = new byte[4];
        byte[] bArr3 = new byte[4];
        bVar.readFully(bArr);
        bVar.readFully(bArr2);
        bVar.readFully(bArr3);
        int i10 = ByteBuffer.wrap(bArr).getInt();
        int i11 = ByteBuffer.wrap(bArr2).getInt();
        int i12 = ByteBuffer.wrap(bArr3).getInt();
        byte[] bArr4 = new byte[i11];
        bVar.a(i10 - bVar.f23703b);
        bVar.readFully(bArr4);
        e(new b(bArr4), i10, 5);
        bVar.a(i12 - bVar.f23703b);
        bVar.f23704c = ByteOrder.BIG_ENDIAN;
        int i13 = bVar.readInt();
        for (int i14 = 0; i14 < i13; i14++) {
            int unsignedShort = bVar.readUnsignedShort();
            int unsignedShort2 = bVar.readUnsignedShort();
            if (unsignedShort == F.f23711a) {
                short s10 = bVar.readShort();
                short s11 = bVar.readShort();
                c cVarC = c.c(s10, this.f23695e);
                c cVarC2 = c.c(s11, this.f23695e);
                HashMap<String, c>[] mapArr = this.f23693c;
                mapArr[0].put("ImageLength", cVarC);
                mapArr[0].put("ImageWidth", cVarC2);
                return;
            }
            bVar.a(unsignedShort2);
        }
    }

    public final void j(f fVar) throws IOException {
        o(fVar);
        s(fVar, 0);
        w(fVar, 0);
        w(fVar, 5);
        w(fVar, 4);
        x();
        if (this.f23692b == 8) {
            HashMap<String, c>[] mapArr = this.f23693c;
            c cVar = mapArr[1].get("MakerNote");
            if (cVar != null) {
                f fVar2 = new f(cVar.f23710d);
                fVar2.f23704c = this.f23695e;
                fVar2.a(6);
                s(fVar2, 9);
                c cVar2 = mapArr[9].get("ColorSpace");
                if (cVar2 != null) {
                    mapArr[1].put("ColorSpace", cVar2);
                }
            }
        }
    }

    public final void k(f fVar) throws IOException {
        if (f23676k) {
            Objects.toString(fVar);
        }
        j(fVar);
        HashMap<String, c>[] mapArr = this.f23693c;
        c cVar = mapArr[0].get("JpgFromRaw");
        if (cVar != null) {
            e(new b(cVar.f23710d), (int) cVar.f23709c, 5);
        }
        c cVar2 = mapArr[0].get("ISO");
        c cVar3 = mapArr[1].get("PhotographicSensitivity");
        if (cVar2 == null || cVar3 != null) {
            return;
        }
        mapArr[1].put("PhotographicSensitivity", cVar2);
    }

    public final void l(b bVar) throws IOException {
        if (f23676k) {
            Objects.toString(bVar);
        }
        bVar.f23704c = ByteOrder.LITTLE_ENDIAN;
        bVar.a(f23690z.length);
        int i10 = bVar.readInt() + 8;
        byte[] bArr = A;
        bVar.a(bArr.length);
        int length = bArr.length + 8;
        while (true) {
            try {
                byte[] bArr2 = new byte[4];
                bVar.readFully(bArr2);
                int i11 = bVar.readInt();
                int i12 = length + 8;
                if (Arrays.equals(B, bArr2)) {
                    byte[] bArr3 = new byte[i11];
                    bVar.readFully(bArr3);
                    this.f23697g = i12;
                    r(0, bArr3);
                    u(new b(bArr3));
                    return;
                }
                if (i11 % 2 == 1) {
                    i11++;
                }
                length = i12 + i11;
                if (length == i10) {
                    return;
                }
                if (length > i10) {
                    throw new IOException("Encountered WebP file with invalid chunk size");
                }
                bVar.a(i11);
            } catch (EOFException unused) {
                throw new IOException("Encountered corrupt WebP file.");
            }
        }
    }

    public final void m(b bVar, HashMap map) throws IOException {
        c cVar = (c) map.get("JPEGInterchangeFormat");
        c cVar2 = (c) map.get("JPEGInterchangeFormatLength");
        if (cVar == null || cVar2 == null) {
            return;
        }
        int iE = cVar.e(this.f23695e);
        int iE2 = cVar2.e(this.f23695e);
        if (this.f23692b == 7) {
            iE += this.f23698h;
        }
        if (iE <= 0 || iE2 <= 0 || this.f23691a != null) {
            return;
        }
        bVar.a(iE);
        bVar.readFully(new byte[iE2]);
    }

    public final boolean n(HashMap map) throws IOException {
        c cVar = (c) map.get("ImageLength");
        c cVar2 = (c) map.get("ImageWidth");
        if (cVar == null || cVar2 == null) {
            return false;
        }
        return cVar.e(this.f23695e) <= 512 && cVar2.e(this.f23695e) <= 512;
    }

    public final void o(f fVar) throws IOException {
        ByteOrder byteOrderQ = q(fVar);
        this.f23695e = byteOrderQ;
        fVar.f23704c = byteOrderQ;
        int unsignedShort = fVar.readUnsignedShort();
        int i10 = this.f23692b;
        if (i10 != 7 && i10 != 10 && unsignedShort != 42) {
            throw new IOException("Invalid start code: " + Integer.toHexString(unsignedShort));
        }
        int i11 = fVar.readInt();
        if (i11 < 8) {
            throw new IOException(r.f(i11, "Invalid first Ifd offset: "));
        }
        int i12 = i11 - 8;
        if (i12 > 0) {
            fVar.a(i12);
        }
    }

    public final void p() throws Throwable {
        int i10 = 0;
        while (true) {
            HashMap<String, c>[] mapArr = this.f23693c;
            if (i10 >= mapArr.length) {
                return;
            }
            mapArr[i10].size();
            for (Map.Entry<String, c> entry : mapArr[i10].entrySet()) {
                c value = entry.getValue();
                entry.getKey();
                value.toString();
                value.f(this.f23695e);
            }
            i10++;
        }
    }

    public final void r(int i10, byte[] bArr) throws IOException {
        f fVar = new f(bArr);
        o(fVar);
        s(fVar, i10);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x007c  */
    /* JADX WARN: Code duplicated, block: B:96:0x01a3  */
    public final void s(f fVar, int i10) throws IOException {
        boolean z10;
        HashMap<String, c>[] mapArr;
        short s10;
        short s11;
        long j;
        int i11;
        boolean z11;
        HashMap<String, c>[] mapArr2;
        int unsignedShort;
        long j10;
        int i12;
        Integer numValueOf = Integer.valueOf(fVar.f23703b);
        HashSet hashSet = this.f23694d;
        hashSet.add(numValueOf);
        short s12 = fVar.readShort();
        if (s12 <= 0) {
            return;
        }
        short s13 = 0;
        while (true) {
            z10 = f23676k;
            mapArr = this.f23693c;
            if (s13 >= s12) {
                break;
            }
            int unsignedShort2 = fVar.readUnsignedShort();
            int unsignedShort3 = fVar.readUnsignedShort();
            int i13 = fVar.readInt();
            long j11 = ((long) fVar.f23703b) + 4;
            d dVar = I[i10].get(Integer.valueOf(unsignedShort2));
            if (z10) {
                String.format("ifdType: %d, tagNumber: %d, tagName: %s, dataFormat: %d, numberOfComponents: %d", Integer.valueOf(i10), Integer.valueOf(unsignedShort2), dVar != null ? dVar.f23712b : null, Integer.valueOf(unsignedShort3), Integer.valueOf(i13));
            }
            if (dVar != null && unsignedShort3 > 0) {
                int[] iArr = D;
                if (unsignedShort3 >= iArr.length) {
                    s10 = s12;
                    s11 = s13;
                } else {
                    int i14 = dVar.f23713c;
                    s10 = s12;
                    if (i14 == 7 || unsignedShort3 == 7 || i14 == unsignedShort3 || (i11 = dVar.f23714d) == unsignedShort3) {
                        s11 = s13;
                    } else {
                        s11 = s13;
                        if (((i14 != 4 && i11 != 4) || unsignedShort3 != 3) && (((i14 != 9 && i11 != 9) || unsignedShort3 != 8) && ((i14 != 12 && i11 != 12) || unsignedShort3 != 11))) {
                            if (z10) {
                                String str = C[unsignedShort3];
                            }
                        }
                    }
                    if (unsignedShort3 == 7) {
                        unsignedShort3 = i14;
                    }
                    j = ((long) iArr[unsignedShort3]) * ((long) i13);
                    z11 = j >= 0 && j <= 2147483647L;
                }
                j = 0;
            } else {
                s10 = s12;
                s11 = s13;
                j = 0;
            }
            if (z11) {
                if (j > 4) {
                    int i15 = fVar.readInt();
                    mapArr2 = mapArr;
                    if (this.f23692b == 7) {
                        if ("MakerNote".equals(dVar.f23712b)) {
                            this.f23698h = i15;
                        } else if (i10 == 6 && "ThumbnailImage".equals(dVar.f23712b)) {
                            this.f23699i = i15;
                            this.j = i13;
                            c cVarC = c.c(6, this.f23695e);
                            c cVarA = c.a(this.f23699i, this.f23695e);
                            c cVarA2 = c.a(this.j, this.f23695e);
                            mapArr2[4].put("Compression", cVarC);
                            mapArr2[4].put("JPEGInterchangeFormat", cVarA);
                            mapArr2[4].put("JPEGInterchangeFormatLength", cVarA2);
                        }
                    }
                    fVar.b(i15);
                } else {
                    i13 = i13;
                    j = j;
                    mapArr2 = mapArr;
                }
                Integer num = L.get(Integer.valueOf(unsignedShort2));
                if (num != null) {
                    if (unsignedShort3 != 3) {
                        if (unsignedShort3 == 4) {
                            j10 = ((long) fVar.readInt()) & 4294967295L;
                        } else if (unsignedShort3 == 8) {
                            unsignedShort = fVar.readShort();
                        } else if (unsignedShort3 == 9 || unsignedShort3 == 13) {
                            unsignedShort = fVar.readInt();
                        } else {
                            j10 = -1;
                        }
                        if (z10) {
                            String.format("Offset: %d, tagName: %s", Long.valueOf(j10), dVar.f23712b);
                        }
                        if (j10 > 0 && (((i12 = fVar.f23706e) == -1 || j10 < i12) && !hashSet.contains(Integer.valueOf((int) j10)))) {
                            fVar.b(j10);
                            s(fVar, num.intValue());
                        }
                        fVar.b(j11);
                    } else {
                        unsignedShort = fVar.readUnsignedShort();
                    }
                    j10 = unsignedShort;
                    if (z10) {
                        String.format("Offset: %d, tagName: %s", Long.valueOf(j10), dVar.f23712b);
                    }
                    if (j10 > 0) {
                        fVar.b(j10);
                        s(fVar, num.intValue());
                    }
                    fVar.b(j11);
                } else {
                    int i16 = fVar.f23703b + this.f23697g;
                    byte[] bArr = new byte[(int) j];
                    fVar.readFully(bArr);
                    c cVar = new c(i16, bArr, unsignedShort3, i13);
                    HashMap<String, c> map = mapArr2[i10];
                    String str2 = dVar.f23712b;
                    map.put(str2, cVar);
                    if ("DNGVersion".equals(str2)) {
                        this.f23692b = 3;
                    }
                    if ((("Make".equals(str2) || "Model".equals(str2)) && cVar.f(this.f23695e).contains("PENTAX")) || ("Compression".equals(str2) && cVar.e(this.f23695e) == 65535)) {
                        this.f23692b = 8;
                    }
                    if (fVar.f23703b != j11) {
                        fVar.b(j11);
                    }
                }
            } else {
                fVar.b(j11);
            }
            s13 = (short) (s11 + 1);
            s12 = s10;
        }
        int i17 = fVar.readInt();
        if (z10) {
            String.format("nextIfdOffset: %d", Integer.valueOf(i17));
        }
        long j12 = i17;
        if (j12 <= 0 || hashSet.contains(Integer.valueOf(i17))) {
            return;
        }
        fVar.b(j12);
        if (mapArr[4].isEmpty()) {
            s(fVar, 4);
        } else if (mapArr[5].isEmpty()) {
            s(fVar, 5);
        }
    }

    public final void t(int i10, String str, String str2) {
        HashMap<String, c>[] mapArr = this.f23693c;
        if (mapArr[i10].isEmpty() || mapArr[i10].get(str) == null) {
            return;
        }
        HashMap<String, c> map = mapArr[i10];
        map.put(str2, map.get(str));
        mapArr[i10].remove(str);
    }

    public final void u(b bVar) throws IOException {
        c cVar;
        HashMap<String, c> map = this.f23693c[4];
        c cVar2 = map.get("Compression");
        if (cVar2 == null) {
            m(bVar, map);
            return;
        }
        int iE = cVar2.e(this.f23695e);
        if (iE != 1) {
            if (iE == 6) {
                m(bVar, map);
                return;
            } else if (iE != 7) {
                return;
            }
        }
        c cVar3 = map.get("BitsPerSample");
        if (cVar3 != null) {
            int[] iArr = (int[]) cVar3.g(this.f23695e);
            int[] iArr2 = f23679n;
            if (!Arrays.equals(iArr2, iArr)) {
                if (this.f23692b != 3 || (cVar = map.get("PhotometricInterpretation")) == null) {
                    return;
                }
                int iE2 = cVar.e(this.f23695e);
                if ((iE2 != 1 || !Arrays.equals(iArr, f23680o)) && (iE2 != 6 || !Arrays.equals(iArr, iArr2))) {
                    return;
                }
            }
            c cVar4 = map.get("StripOffsets");
            c cVar5 = map.get("StripByteCounts");
            if (cVar4 == null || cVar5 == null) {
                return;
            }
            long[] jArrA = h1.b.a(cVar4.g(this.f23695e));
            long[] jArrA2 = h1.b.a(cVar5.g(this.f23695e));
            if (jArrA == null || jArrA.length == 0) {
                Log.w("ExifInterface", "stripOffsets should not be null or have zero length.");
                return;
            }
            if (jArrA2 == null || jArrA2.length == 0) {
                Log.w("ExifInterface", "stripByteCounts should not be null or have zero length.");
                return;
            }
            if (jArrA.length != jArrA2.length) {
                Log.w("ExifInterface", "stripOffsets and stripByteCounts should have same length.");
                return;
            }
            long j = 0;
            for (long j10 : jArrA2) {
                j += j10;
            }
            byte[] bArr = new byte[(int) j];
            this.f23696f = true;
            int i10 = 0;
            int i11 = 0;
            for (int i12 = 0; i12 < jArrA.length; i12++) {
                int i13 = (int) jArrA[i12];
                int i14 = (int) jArrA2[i12];
                if (i12 < jArrA.length - 1 && i13 + i14 != jArrA[i12 + 1]) {
                    this.f23696f = false;
                }
                int i15 = i13 - i10;
                if (i15 < 0) {
                    return;
                }
                try {
                    bVar.a(i15);
                    int i16 = i10 + i15;
                    byte[] bArr2 = new byte[i14];
                    bVar.readFully(bArr2);
                    i10 = i16 + i14;
                    System.arraycopy(bArr2, 0, bArr, i11, i14);
                    i11 += i14;
                } catch (EOFException unused) {
                    return;
                }
            }
            if (this.f23696f) {
                long j11 = jArrA[0];
            }
        }
    }

    public final void v(int i10, int i11) throws IOException {
        HashMap<String, c>[] mapArr = this.f23693c;
        if (mapArr[i10].isEmpty() || mapArr[i11].isEmpty()) {
            return;
        }
        c cVar = mapArr[i10].get("ImageLength");
        c cVar2 = mapArr[i10].get("ImageWidth");
        c cVar3 = mapArr[i11].get("ImageLength");
        c cVar4 = mapArr[i11].get("ImageWidth");
        if (cVar == null || cVar2 == null || cVar3 == null || cVar4 == null) {
            return;
        }
        int iE = cVar.e(this.f23695e);
        int iE2 = cVar2.e(this.f23695e);
        int iE3 = cVar3.e(this.f23695e);
        int iE4 = cVar4.e(this.f23695e);
        if (iE >= iE3 || iE2 >= iE4) {
            return;
        }
        HashMap<String, c> map = mapArr[i10];
        mapArr[i10] = mapArr[i11];
        mapArr[i11] = map;
    }

    public final void w(f fVar, int i10) throws IOException {
        c cVarC;
        c cVarC2;
        HashMap<String, c>[] mapArr = this.f23693c;
        c cVar = mapArr[i10].get("DefaultCropSize");
        c cVar2 = mapArr[i10].get("SensorTopBorder");
        c cVar3 = mapArr[i10].get("SensorLeftBorder");
        c cVar4 = mapArr[i10].get("SensorBottomBorder");
        c cVar5 = mapArr[i10].get("SensorRightBorder");
        if (cVar != null) {
            if (cVar.f23707a == 5) {
                e[] eVarArr = (e[]) cVar.g(this.f23695e);
                if (eVarArr == null || eVarArr.length != 2) {
                    Log.w("ExifInterface", "Invalid crop size values. cropSize=" + Arrays.toString(eVarArr));
                    return;
                }
                cVarC = c.b(eVarArr[0], this.f23695e);
                cVarC2 = c.b(eVarArr[1], this.f23695e);
            } else {
                int[] iArr = (int[]) cVar.g(this.f23695e);
                if (iArr == null || iArr.length != 2) {
                    Log.w("ExifInterface", "Invalid crop size values. cropSize=" + Arrays.toString(iArr));
                    return;
                }
                cVarC = c.c(iArr[0], this.f23695e);
                cVarC2 = c.c(iArr[1], this.f23695e);
            }
            mapArr[i10].put("ImageWidth", cVarC);
            mapArr[i10].put("ImageLength", cVarC2);
            return;
        }
        if (cVar2 != null && cVar3 != null && cVar4 != null && cVar5 != null) {
            int iE = cVar2.e(this.f23695e);
            int iE2 = cVar4.e(this.f23695e);
            int iE3 = cVar5.e(this.f23695e);
            int iE4 = cVar3.e(this.f23695e);
            if (iE2 <= iE || iE3 <= iE4) {
                return;
            }
            c cVarC3 = c.c(iE2 - iE, this.f23695e);
            c cVarC4 = c.c(iE3 - iE4, this.f23695e);
            mapArr[i10].put("ImageLength", cVarC3);
            mapArr[i10].put("ImageWidth", cVarC4);
            return;
        }
        c cVar6 = mapArr[i10].get("ImageLength");
        c cVar7 = mapArr[i10].get("ImageWidth");
        if (cVar6 == null || cVar7 == null) {
            c cVar8 = mapArr[i10].get("JPEGInterchangeFormat");
            c cVar9 = mapArr[i10].get("JPEGInterchangeFormatLength");
            if (cVar8 == null || cVar9 == null) {
                return;
            }
            int iE5 = cVar8.e(this.f23695e);
            int iE6 = cVar8.e(this.f23695e);
            fVar.b(iE5);
            byte[] bArr = new byte[iE6];
            fVar.readFully(bArr);
            e(new b(bArr), iE5, i10);
        }
    }

    public final void x() throws IOException {
        v(0, 5);
        v(0, 4);
        v(5, 4);
        HashMap<String, c>[] mapArr = this.f23693c;
        c cVar = mapArr[1].get("PixelXDimension");
        c cVar2 = mapArr[1].get("PixelYDimension");
        if (cVar != null && cVar2 != null) {
            mapArr[0].put("ImageWidth", cVar);
            mapArr[0].put("ImageLength", cVar2);
        }
        if (mapArr[4].isEmpty() && n(mapArr[5])) {
            mapArr[4] = mapArr[5];
            mapArr[5] = new HashMap<>();
        }
        n(mapArr[4]);
        t(0, "ThumbnailOrientation", "Orientation");
        t(0, "ThumbnailImageLength", "ImageLength");
        t(0, "ThumbnailImageWidth", "ImageWidth");
        t(5, "ThumbnailOrientation", "Orientation");
        t(5, "ThumbnailImageLength", "ImageLength");
        t(5, "ThumbnailImageWidth", "ImageWidth");
        t(4, "Orientation", "ThumbnailOrientation");
        t(4, "ImageLength", "ThumbnailImageLength");
        t(4, "ImageWidth", "ThumbnailImageWidth");
    }
}
