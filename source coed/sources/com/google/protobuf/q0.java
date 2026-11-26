package com.google.protobuf;

import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.constant.ag;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends ByteString {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int[] f12542f = {1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, ag.H, 987, 1597, 2584, 4181, 6765, 10946, 17711, 28657, 46368, 75025, 121393, 196418, 317811, 514229, 832040, 1346269, 2178309, 3524578, 5702887, 9227465, 14930352, 24157817, 39088169, 63245986, 102334155, 165580141, 267914296, 433494437, 701408733, 1134903170, 1836311903, NetworkUtil.UNAVAILABLE};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12543a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ByteString f12544b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ByteString f12545c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f12546d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f12547e;

    public class a extends ByteString.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c f12548a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ByteString.ByteIterator f12549b = a();

        public a(q0 q0Var) {
            this.f12548a = new c(q0Var);
        }

        /* JADX WARN: Type inference failed for: r0v3, types: [com.google.protobuf.ByteString$ByteIterator] */
        public final ByteString.ByteIterator a() {
            c cVar = this.f12548a;
            if (cVar.hasNext()) {
                return cVar.next().iterator2();
            }
            return null;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f12549b != null;
        }

        @Override // com.google.protobuf.ByteString.ByteIterator
        public final byte nextByte() {
            ByteString.ByteIterator byteIterator = this.f12549b;
            if (byteIterator == null) {
                throw new NoSuchElementException();
            }
            byte bNextByte = byteIterator.nextByte();
            if (!this.f12549b.hasNext()) {
                this.f12549b = a();
            }
            return bNextByte;
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayDeque<ByteString> f12550a = new ArrayDeque<>();

        public final void a(ByteString byteString) {
            if (!byteString.isBalanced()) {
                if (!(byteString instanceof q0)) {
                    throw new IllegalArgumentException("Has a new type of ByteString been created? Found " + byteString.getClass());
                }
                q0 q0Var = (q0) byteString;
                a(q0Var.f12544b);
                a(q0Var.f12545c);
                return;
            }
            int iBinarySearch = Arrays.binarySearch(q0.f12542f, byteString.size());
            if (iBinarySearch < 0) {
                iBinarySearch = (-(iBinarySearch + 1)) - 1;
            }
            int iA = q0.a(iBinarySearch + 1);
            ArrayDeque<ByteString> arrayDeque = this.f12550a;
            if (arrayDeque.isEmpty() || arrayDeque.peek().size() >= iA) {
                arrayDeque.push(byteString);
                return;
            }
            int iA2 = q0.a(iBinarySearch);
            ByteString byteStringPop = arrayDeque.pop();
            while (!arrayDeque.isEmpty() && arrayDeque.peek().size() < iA2) {
                byteStringPop = new q0(arrayDeque.pop(), byteStringPop);
            }
            q0 q0Var2 = new q0(byteStringPop, byteString);
            while (!arrayDeque.isEmpty()) {
                int iBinarySearch2 = Arrays.binarySearch(q0.f12542f, q0Var2.f12543a);
                if (iBinarySearch2 < 0) {
                    iBinarySearch2 = (-(iBinarySearch2 + 1)) - 1;
                }
                if (arrayDeque.peek().size() >= q0.a(iBinarySearch2 + 1)) {
                    break;
                } else {
                    q0Var2 = new q0(arrayDeque.pop(), q0Var2);
                }
            }
            arrayDeque.push(q0Var2);
        }
    }

    public static final class c implements Iterator<ByteString.h> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayDeque<q0> f12551a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ByteString.h f12552b;

        public c(ByteString byteString) {
            if (!(byteString instanceof q0)) {
                this.f12551a = null;
                this.f12552b = (ByteString.h) byteString;
                return;
            }
            q0 q0Var = (q0) byteString;
            ArrayDeque<q0> arrayDeque = new ArrayDeque<>(q0Var.f12547e);
            this.f12551a = arrayDeque;
            arrayDeque.push(q0Var);
            ByteString byteString2 = q0Var.f12544b;
            while (byteString2 instanceof q0) {
                q0 q0Var2 = (q0) byteString2;
                this.f12551a.push(q0Var2);
                byteString2 = q0Var2.f12544b;
            }
            this.f12552b = (ByteString.h) byteString2;
        }

        @Override // java.util.Iterator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public final ByteString.h next() {
            ByteString.h hVar;
            ByteString.h hVar2 = this.f12552b;
            if (hVar2 == null) {
                throw new NoSuchElementException();
            }
            do {
                ArrayDeque<q0> arrayDeque = this.f12551a;
                if (arrayDeque == null || arrayDeque.isEmpty()) {
                    hVar = null;
                    break;
                }
                ByteString byteString = arrayDeque.pop().f12545c;
                while (byteString instanceof q0) {
                    q0 q0Var = (q0) byteString;
                    arrayDeque.push(q0Var);
                    byteString = q0Var.f12544b;
                }
                hVar = (ByteString.h) byteString;
            } while (hVar.isEmpty());
            this.f12552b = hVar;
            return hVar2;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.f12552b != null;
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException();
        }
    }

    public class d extends InputStream {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public c f12553a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ByteString.h f12554b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f12555c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f12556d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f12557e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f12558f;

        public d() {
            c cVar = new c(q0.this);
            this.f12553a = cVar;
            ByteString.h next = cVar.next();
            this.f12554b = next;
            this.f12555c = next.size();
            this.f12556d = 0;
            this.f12557e = 0;
        }

        public final void a() {
            if (this.f12554b != null) {
                int i10 = this.f12556d;
                int i11 = this.f12555c;
                if (i10 == i11) {
                    this.f12557e += i11;
                    this.f12556d = 0;
                    if (!this.f12553a.hasNext()) {
                        this.f12554b = null;
                        this.f12555c = 0;
                    } else {
                        ByteString.h next = this.f12553a.next();
                        this.f12554b = next;
                        this.f12555c = next.size();
                    }
                }
            }
        }

        @Override // java.io.InputStream
        public final int available() throws IOException {
            return q0.this.f12543a - (this.f12557e + this.f12556d);
        }

        public final int b(int i10, byte[] bArr, int i11) {
            int i12 = i11;
            while (i12 > 0) {
                a();
                if (this.f12554b == null) {
                    break;
                }
                int iMin = Math.min(this.f12555c - this.f12556d, i12);
                if (bArr != null) {
                    this.f12554b.copyTo(bArr, this.f12556d, i10, iMin);
                    i10 += iMin;
                }
                this.f12556d += iMin;
                i12 -= iMin;
            }
            return i11 - i12;
        }

        @Override // java.io.InputStream
        public final void mark(int i10) {
            this.f12558f = this.f12557e + this.f12556d;
        }

        @Override // java.io.InputStream
        public final boolean markSupported() {
            return true;
        }

        @Override // java.io.InputStream
        public final int read() throws IOException {
            a();
            ByteString.h hVar = this.f12554b;
            if (hVar == null) {
                return -1;
            }
            int i10 = this.f12556d;
            this.f12556d = i10 + 1;
            return hVar.byteAt(i10) & 255;
        }

        @Override // java.io.InputStream
        public final int read(byte[] bArr, int i10, int i11) {
            bArr.getClass();
            if (i10 < 0 || i11 < 0 || i11 > bArr.length - i10) {
                throw new IndexOutOfBoundsException();
            }
            int iB = b(i10, bArr, i11);
            if (iB != 0) {
                return iB;
            }
            if (i11 <= 0) {
                if (q0.this.f12543a - (this.f12557e + this.f12556d) != 0) {
                    return iB;
                }
            }
            return -1;
        }

        @Override // java.io.InputStream
        public final synchronized void reset() {
            c cVar = new c(q0.this);
            this.f12553a = cVar;
            ByteString.h next = cVar.next();
            this.f12554b = next;
            this.f12555c = next.size();
            this.f12556d = 0;
            this.f12557e = 0;
            b(0, null, this.f12558f);
        }

        @Override // java.io.InputStream
        public final long skip(long j) {
            if (j < 0) {
                throw new IndexOutOfBoundsException();
            }
            if (j > 2147483647L) {
                j = 2147483647L;
            }
            return b(0, null, (int) j);
        }
    }

    public q0(ByteString byteString, ByteString byteString2) {
        this.f12544b = byteString;
        this.f12545c = byteString2;
        int size = byteString.size();
        this.f12546d = size;
        this.f12543a = byteString2.size() + size;
        this.f12547e = Math.max(byteString.getTreeDepth(), byteString2.getTreeDepth()) + 1;
    }

    public static int a(int i10) {
        return i10 >= 47 ? NetworkUtil.UNAVAILABLE : f12542f[i10];
    }

    @Override // com.google.protobuf.ByteString
    public final ByteBuffer asReadOnlyByteBuffer() {
        return ByteBuffer.wrap(toByteArray()).asReadOnlyBuffer();
    }

    @Override // com.google.protobuf.ByteString
    public final List<ByteBuffer> asReadOnlyByteBufferList() {
        ByteString.h hVar;
        ArrayList arrayList = new ArrayList();
        ArrayDeque arrayDeque = new ArrayDeque(this.f12547e);
        arrayDeque.push(this);
        ByteString byteString = this.f12544b;
        while (byteString instanceof q0) {
            q0 q0Var = (q0) byteString;
            arrayDeque.push(q0Var);
            byteString = q0Var.f12544b;
        }
        ByteString.h hVar2 = (ByteString.h) byteString;
        while (true) {
            if (!(hVar2 != null)) {
                return arrayList;
            }
            if (hVar2 == null) {
                throw new NoSuchElementException();
            }
            do {
                if (arrayDeque.isEmpty()) {
                    hVar = null;
                    break;
                }
                ByteString byteString2 = ((q0) arrayDeque.pop()).f12545c;
                while (byteString2 instanceof q0) {
                    q0 q0Var2 = (q0) byteString2;
                    arrayDeque.push(q0Var2);
                    byteString2 = q0Var2.f12544b;
                }
                hVar = (ByteString.h) byteString2;
            } while (hVar.isEmpty());
            arrayList.add(hVar2.asReadOnlyByteBuffer());
            hVar2 = hVar;
        }
    }

    @Override // com.google.protobuf.ByteString
    public final byte byteAt(int i10) {
        ByteString.checkIndex(i10, this.f12543a);
        return internalByteAt(i10);
    }

    @Override // com.google.protobuf.ByteString
    public final void copyTo(ByteBuffer byteBuffer) {
        this.f12544b.copyTo(byteBuffer);
        this.f12545c.copyTo(byteBuffer);
    }

    @Override // com.google.protobuf.ByteString
    public final void copyToInternal(byte[] bArr, int i10, int i11, int i12) {
        int i13 = i10 + i12;
        ByteString byteString = this.f12544b;
        int i14 = this.f12546d;
        if (i13 <= i14) {
            byteString.copyToInternal(bArr, i10, i11, i12);
            return;
        }
        ByteString byteString2 = this.f12545c;
        if (i10 >= i14) {
            byteString2.copyToInternal(bArr, i10 - i14, i11, i12);
            return;
        }
        int i15 = i14 - i10;
        byteString.copyToInternal(bArr, i10, i11, i15);
        byteString2.copyToInternal(bArr, 0, i11 + i15, i12 - i15);
    }

    @Override // com.google.protobuf.ByteString
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof ByteString) {
            ByteString byteString = (ByteString) obj;
            int size = byteString.size();
            int i10 = this.f12543a;
            if (i10 == size) {
                if (i10 == 0) {
                    return true;
                }
                int iPeekCachedHashCode = peekCachedHashCode();
                int iPeekCachedHashCode2 = byteString.peekCachedHashCode();
                if (iPeekCachedHashCode == 0 || iPeekCachedHashCode2 == 0 || iPeekCachedHashCode == iPeekCachedHashCode2) {
                    c cVar = new c(this);
                    ByteString.h next = cVar.next();
                    c cVar2 = new c(byteString);
                    ByteString.h next2 = cVar2.next();
                    int i11 = 0;
                    int i12 = 0;
                    int i13 = 0;
                    while (true) {
                        int size2 = next.size() - i11;
                        int size3 = next2.size() - i12;
                        int iMin = Math.min(size2, size3);
                        if (!(i11 == 0 ? next.a(next2, i12, iMin) : next2.a(next, i11, iMin))) {
                            break;
                        }
                        i13 += iMin;
                        if (i13 >= i10) {
                            if (i13 == i10) {
                                return true;
                            }
                            throw new IllegalStateException();
                        }
                        if (iMin == size2) {
                            next = cVar.next();
                            i11 = 0;
                        } else {
                            i11 += iMin;
                        }
                        if (iMin == size3) {
                            next2 = cVar2.next();
                            i12 = 0;
                        } else {
                            i12 += iMin;
                        }
                    }
                }
            }
        }
        return false;
    }

    @Override // com.google.protobuf.ByteString
    public final int getTreeDepth() {
        return this.f12547e;
    }

    @Override // com.google.protobuf.ByteString
    public final byte internalByteAt(int i10) {
        int i11 = this.f12546d;
        return i10 < i11 ? this.f12544b.internalByteAt(i10) : this.f12545c.internalByteAt(i10 - i11);
    }

    @Override // com.google.protobuf.ByteString
    public final boolean isBalanced() {
        return this.f12543a >= a(this.f12547e);
    }

    @Override // com.google.protobuf.ByteString
    public final boolean isValidUtf8() {
        int iPartialIsValidUtf8 = this.f12544b.partialIsValidUtf8(0, 0, this.f12546d);
        ByteString byteString = this.f12545c;
        return byteString.partialIsValidUtf8(iPartialIsValidUtf8, 0, byteString.size()) == 0;
    }

    @Override // com.google.protobuf.ByteString, java.lang.Iterable
    /* JADX INFO: renamed from: iterator */
    public final Iterator<Byte> iterator2() {
        return new a(this);
    }

    @Override // com.google.protobuf.ByteString, java.lang.Iterable
    /* JADX INFO: renamed from: iterator, reason: avoid collision after fix types in other method */
    public final Iterator<Byte> iterator2() {
        return new a(this);
    }

    @Override // com.google.protobuf.ByteString
    public final CodedInputStream newCodedInput() {
        return CodedInputStream.newInstance((Iterable<ByteBuffer>) asReadOnlyByteBufferList(), true);
    }

    @Override // com.google.protobuf.ByteString
    public final InputStream newInput() {
        return new d();
    }

    @Override // com.google.protobuf.ByteString
    public final int partialHash(int i10, int i11, int i12) {
        int i13 = i11 + i12;
        ByteString byteString = this.f12544b;
        int i14 = this.f12546d;
        if (i13 <= i14) {
            return byteString.partialHash(i10, i11, i12);
        }
        ByteString byteString2 = this.f12545c;
        if (i11 >= i14) {
            return byteString2.partialHash(i10, i11 - i14, i12);
        }
        int i15 = i14 - i11;
        return byteString2.partialHash(byteString.partialHash(i10, i11, i15), 0, i12 - i15);
    }

    @Override // com.google.protobuf.ByteString
    public final int partialIsValidUtf8(int i10, int i11, int i12) {
        int i13 = i11 + i12;
        ByteString byteString = this.f12544b;
        int i14 = this.f12546d;
        if (i13 <= i14) {
            return byteString.partialIsValidUtf8(i10, i11, i12);
        }
        ByteString byteString2 = this.f12545c;
        if (i11 >= i14) {
            return byteString2.partialIsValidUtf8(i10, i11 - i14, i12);
        }
        int i15 = i14 - i11;
        return byteString2.partialIsValidUtf8(byteString.partialIsValidUtf8(i10, i11, i15), 0, i12 - i15);
    }

    @Override // com.google.protobuf.ByteString
    public final int size() {
        return this.f12543a;
    }

    @Override // com.google.protobuf.ByteString
    public final ByteString substring(int i10, int i11) {
        int i12 = this.f12543a;
        int iCheckRange = ByteString.checkRange(i10, i11, i12);
        if (iCheckRange == 0) {
            return ByteString.EMPTY;
        }
        if (iCheckRange == i12) {
            return this;
        }
        ByteString byteString = this.f12544b;
        int i13 = this.f12546d;
        if (i11 <= i13) {
            return byteString.substring(i10, i11);
        }
        ByteString byteString2 = this.f12545c;
        return i10 >= i13 ? byteString2.substring(i10 - i13, i11 - i13) : new q0(byteString.substring(i10), byteString2.substring(0, i11 - i13));
    }

    @Override // com.google.protobuf.ByteString
    public final String toStringInternal(Charset charset) {
        return new String(toByteArray(), charset);
    }

    @Override // com.google.protobuf.ByteString
    public final void writeTo(ByteOutput byteOutput) throws IOException {
        this.f12544b.writeTo(byteOutput);
        this.f12545c.writeTo(byteOutput);
    }

    @Override // com.google.protobuf.ByteString
    public final void writeTo(OutputStream outputStream) throws IOException {
        this.f12544b.writeTo(outputStream);
        this.f12545c.writeTo(outputStream);
    }

    @Override // com.google.protobuf.ByteString
    public final void writeToInternal(OutputStream outputStream, int i10, int i11) throws IOException {
        int i12 = i10 + i11;
        ByteString byteString = this.f12544b;
        int i13 = this.f12546d;
        if (i12 <= i13) {
            byteString.writeToInternal(outputStream, i10, i11);
            return;
        }
        ByteString byteString2 = this.f12545c;
        if (i10 >= i13) {
            byteString2.writeToInternal(outputStream, i10 - i13, i11);
            return;
        }
        int i14 = i13 - i10;
        byteString.writeToInternal(outputStream, i10, i14);
        byteString2.writeToInternal(outputStream, 0, i11 - i14);
    }

    @Override // com.google.protobuf.ByteString
    public final void writeToReverse(ByteOutput byteOutput) throws IOException {
        this.f12545c.writeToReverse(byteOutput);
        this.f12544b.writeToReverse(byteOutput);
    }
}
