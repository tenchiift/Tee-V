package com.google.protobuf;

import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class CodedInputStream {
    private static final int DEFAULT_BUFFER_SIZE = 4096;
    private static final int DEFAULT_SIZE_LIMIT = Integer.MAX_VALUE;
    private static volatile int defaultRecursionLimit = 100;
    int recursionDepth;
    int recursionLimit;
    private boolean shouldDiscardUnknownFields;
    int sizeLimit;
    f wrapper;

    public static final class b extends CodedInputStream {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final byte[] f12317a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f12318b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f12319c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f12320d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f12321e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f12322f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f12323g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f12324h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f12325i;

        public b(byte[] bArr, int i10, int i11, boolean z10) {
            super();
            this.f12325i = Integer.MAX_VALUE;
            this.f12317a = bArr;
            this.f12319c = i11 + i10;
            this.f12321e = i10;
            this.f12322f = i10;
            this.f12318b = z10;
        }

        public final void a() {
            int i10 = this.f12319c + this.f12320d;
            this.f12319c = i10;
            int i11 = i10 - this.f12322f;
            int i12 = this.f12325i;
            if (i11 <= i12) {
                this.f12320d = 0;
                return;
            }
            int i13 = i11 - i12;
            this.f12320d = i13;
            this.f12319c = i10 - i13;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void checkLastTagWas(int i10) throws InvalidProtocolBufferException {
            if (this.f12323g != i10) {
                throw InvalidProtocolBufferException.invalidEndTag();
            }
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void enableAliasing(boolean z10) {
            this.f12324h = z10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getBytesUntilLimit() {
            int i10 = this.f12325i;
            if (i10 == Integer.MAX_VALUE) {
                return -1;
            }
            return i10 - getTotalBytesRead();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getLastTag() {
            return this.f12323g;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getTotalBytesRead() {
            return this.f12321e - this.f12322f;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean isAtEnd() throws IOException {
            return this.f12321e == this.f12319c;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void popLimit(int i10) {
            this.f12325i = i10;
            a();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int pushLimit(int i10) throws InvalidProtocolBufferException {
            if (i10 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            int totalBytesRead = getTotalBytesRead() + i10;
            if (totalBytesRead < 0) {
                throw InvalidProtocolBufferException.parseFailure();
            }
            int i11 = this.f12325i;
            if (totalBytesRead > i11) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12325i = totalBytesRead;
            a();
            return i11;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean readBool() throws IOException {
            return readRawVarint64() != 0;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte[] readByteArray() throws IOException {
            return readRawBytes(readRawVarint32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final ByteBuffer readByteBuffer() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 > 0) {
                int i10 = this.f12319c;
                int i11 = this.f12321e;
                if (rawVarint32 <= i10 - i11) {
                    boolean z10 = this.f12318b;
                    byte[] bArr = this.f12317a;
                    ByteBuffer byteBufferWrap = (z10 || !this.f12324h) ? ByteBuffer.wrap(Arrays.copyOfRange(bArr, i11, i11 + rawVarint32)) : ByteBuffer.wrap(bArr, i11, rawVarint32).slice();
                    this.f12321e += rawVarint32;
                    return byteBufferWrap;
                }
            }
            if (rawVarint32 == 0) {
                return Internal.EMPTY_BYTE_BUFFER;
            }
            if (rawVarint32 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            throw InvalidProtocolBufferException.truncatedMessage();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final ByteString readBytes() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 > 0) {
                int i10 = this.f12319c;
                int i11 = this.f12321e;
                if (rawVarint32 <= i10 - i11) {
                    boolean z10 = this.f12318b;
                    byte[] bArr = this.f12317a;
                    ByteString byteStringWrap = (z10 && this.f12324h) ? ByteString.wrap(bArr, i11, rawVarint32) : ByteString.copyFrom(bArr, i11, rawVarint32);
                    this.f12321e += rawVarint32;
                    return byteStringWrap;
                }
            }
            return rawVarint32 == 0 ? ByteString.EMPTY : ByteString.wrap(readRawBytes(rawVarint32));
        }

        @Override // com.google.protobuf.CodedInputStream
        public final double readDouble() throws IOException {
            return Double.longBitsToDouble(readRawLittleEndian64());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readEnum() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readFixed32() throws IOException {
            return readRawLittleEndian32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readFixed64() throws IOException {
            return readRawLittleEndian64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final float readFloat() throws IOException {
            return Float.intBitsToFloat(readRawLittleEndian32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final <T extends MessageLite> T readGroup(int i10, Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            checkRecursionLimit();
            this.recursionDepth++;
            T t10 = (T) parser.parsePartialFrom(this, extensionRegistryLite);
            checkLastTagWas(WireFormat.makeTag(i10, 4));
            this.recursionDepth--;
            return t10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void readGroup(int i10, MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            checkRecursionLimit();
            this.recursionDepth++;
            builder.mergeFrom(this, extensionRegistryLite);
            checkLastTagWas(WireFormat.makeTag(i10, 4));
            this.recursionDepth--;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readInt32() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readInt64() throws IOException {
            return readRawVarint64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final <T extends MessageLite> T readMessage(Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            int rawVarint32 = readRawVarint32();
            checkRecursionLimit();
            int iPushLimit = pushLimit(rawVarint32);
            this.recursionDepth++;
            T t10 = (T) parser.parsePartialFrom(this, extensionRegistryLite);
            checkLastTagWas(0);
            this.recursionDepth--;
            if (getBytesUntilLimit() != 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            popLimit(iPushLimit);
            return t10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void readMessage(MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            int rawVarint32 = readRawVarint32();
            checkRecursionLimit();
            int iPushLimit = pushLimit(rawVarint32);
            this.recursionDepth++;
            builder.mergeFrom(this, extensionRegistryLite);
            checkLastTagWas(0);
            this.recursionDepth--;
            if (getBytesUntilLimit() != 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            popLimit(iPushLimit);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte readRawByte() throws IOException {
            int i10 = this.f12321e;
            if (i10 == this.f12319c) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12321e = i10 + 1;
            return this.f12317a[i10];
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte[] readRawBytes(int i10) throws IOException {
            if (i10 > 0) {
                int i11 = this.f12319c;
                int i12 = this.f12321e;
                if (i10 <= i11 - i12) {
                    int i13 = i10 + i12;
                    this.f12321e = i13;
                    return Arrays.copyOfRange(this.f12317a, i12, i13);
                }
            }
            if (i10 > 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            if (i10 == 0) {
                return Internal.EMPTY_BYTE_ARRAY;
            }
            throw InvalidProtocolBufferException.negativeSize();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readRawLittleEndian32() throws IOException {
            int i10 = this.f12321e;
            if (this.f12319c - i10 < 4) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12321e = i10 + 4;
            byte[] bArr = this.f12317a;
            return ((bArr[i10 + 3] & 255) << 24) | (bArr[i10] & 255) | ((bArr[i10 + 1] & 255) << 8) | ((bArr[i10 + 2] & 255) << 16);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawLittleEndian64() throws IOException {
            int i10 = this.f12321e;
            if (this.f12319c - i10 < 8) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12321e = i10 + 8;
            byte[] bArr = this.f12317a;
            return ((((long) bArr[i10 + 7]) & 255) << 56) | (((long) bArr[i10]) & 255) | ((((long) bArr[i10 + 1]) & 255) << 8) | ((((long) bArr[i10 + 2]) & 255) << 16) | ((((long) bArr[i10 + 3]) & 255) << 24) | ((((long) bArr[i10 + 4]) & 255) << 32) | ((((long) bArr[i10 + 5]) & 255) << 40) | ((((long) bArr[i10 + 6]) & 255) << 48);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readRawVarint32() throws IOException {
            int i10;
            int i11 = this.f12321e;
            int i12 = this.f12319c;
            if (i12 != i11) {
                int i13 = i11 + 1;
                byte[] bArr = this.f12317a;
                byte b10 = bArr[i11];
                if (b10 >= 0) {
                    this.f12321e = i13;
                    return b10;
                }
                if (i12 - i13 >= 9) {
                    int i14 = i11 + 2;
                    int i15 = (bArr[i13] << 7) ^ b10;
                    if (i15 < 0) {
                        i10 = i15 ^ (-128);
                    } else {
                        int i16 = i11 + 3;
                        int i17 = (bArr[i14] << 14) ^ i15;
                        if (i17 >= 0) {
                            i10 = i17 ^ 16256;
                        } else {
                            int i18 = i11 + 4;
                            int i19 = i17 ^ (bArr[i16] << 21);
                            if (i19 < 0) {
                                i10 = (-2080896) ^ i19;
                            } else {
                                i16 = i11 + 5;
                                byte b11 = bArr[i18];
                                int i20 = (i19 ^ (b11 << 28)) ^ 266354560;
                                if (b11 < 0) {
                                    i18 = i11 + 6;
                                    if (bArr[i16] < 0) {
                                        i16 = i11 + 7;
                                        if (bArr[i18] < 0) {
                                            i18 = i11 + 8;
                                            if (bArr[i16] < 0) {
                                                i16 = i11 + 9;
                                                if (bArr[i18] < 0) {
                                                    int i21 = i11 + 10;
                                                    if (bArr[i16] >= 0) {
                                                        i14 = i21;
                                                        i10 = i20;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    i10 = i20;
                                }
                                i10 = i20;
                            }
                            i14 = i18;
                        }
                        i14 = i16;
                    }
                    this.f12321e = i14;
                    return i10;
                }
            }
            return (int) readRawVarint64SlowPath();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawVarint64() throws IOException {
            long j;
            long j10;
            long j11;
            long j12;
            int i10 = this.f12321e;
            int i11 = this.f12319c;
            if (i11 != i10) {
                int i12 = i10 + 1;
                byte[] bArr = this.f12317a;
                byte b10 = bArr[i10];
                if (b10 >= 0) {
                    this.f12321e = i12;
                    return b10;
                }
                if (i11 - i12 >= 9) {
                    int i13 = i10 + 2;
                    int i14 = (bArr[i12] << 7) ^ b10;
                    if (i14 < 0) {
                        j = i14 ^ (-128);
                    } else {
                        int i15 = i10 + 3;
                        int i16 = (bArr[i13] << 14) ^ i14;
                        if (i16 >= 0) {
                            j = i16 ^ 16256;
                            i13 = i15;
                        } else {
                            int i17 = i10 + 4;
                            int i18 = i16 ^ (bArr[i15] << 21);
                            if (i18 < 0) {
                                j12 = (-2080896) ^ i18;
                            } else {
                                long j13 = i18;
                                i13 = i10 + 5;
                                long j14 = j13 ^ (((long) bArr[i17]) << 28);
                                if (j14 >= 0) {
                                    j11 = 266354560;
                                } else {
                                    i17 = i10 + 6;
                                    long j15 = j14 ^ (((long) bArr[i13]) << 35);
                                    if (j15 < 0) {
                                        j10 = -34093383808L;
                                    } else {
                                        i13 = i10 + 7;
                                        j14 = j15 ^ (((long) bArr[i17]) << 42);
                                        if (j14 >= 0) {
                                            j11 = 4363953127296L;
                                        } else {
                                            i17 = i10 + 8;
                                            j15 = j14 ^ (((long) bArr[i13]) << 49);
                                            if (j15 < 0) {
                                                j10 = -558586000294016L;
                                            } else {
                                                i13 = i10 + 9;
                                                long j16 = (j15 ^ (((long) bArr[i17]) << 56)) ^ 71499008037633920L;
                                                if (j16 < 0) {
                                                    int i19 = i10 + 10;
                                                    if (bArr[i13] >= 0) {
                                                        i13 = i19;
                                                    }
                                                }
                                                j = j16;
                                            }
                                        }
                                    }
                                    j12 = j10 ^ j15;
                                }
                                j = j11 ^ j14;
                            }
                            i13 = i17;
                            j = j12;
                        }
                    }
                    this.f12321e = i13;
                    return j;
                }
            }
            return readRawVarint64SlowPath();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawVarint64SlowPath() throws IOException {
            long j = 0;
            for (int i10 = 0; i10 < 64; i10 += 7) {
                byte rawByte = readRawByte();
                j |= ((long) (rawByte & 127)) << i10;
                if ((rawByte & 128) == 0) {
                    return j;
                }
            }
            throw InvalidProtocolBufferException.malformedVarint();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readSFixed32() throws IOException {
            return readRawLittleEndian32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readSFixed64() throws IOException {
            return readRawLittleEndian64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readSInt32() throws IOException {
            return CodedInputStream.decodeZigZag32(readRawVarint32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readSInt64() throws IOException {
            return CodedInputStream.decodeZigZag64(readRawVarint64());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final String readString() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 > 0) {
                int i10 = this.f12319c;
                int i11 = this.f12321e;
                if (rawVarint32 <= i10 - i11) {
                    String str = new String(this.f12317a, i11, rawVarint32, Internal.UTF_8);
                    this.f12321e += rawVarint32;
                    return str;
                }
            }
            if (rawVarint32 == 0) {
                return "";
            }
            if (rawVarint32 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            throw InvalidProtocolBufferException.truncatedMessage();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final String readStringRequireUtf8() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 > 0) {
                int i10 = this.f12319c;
                int i11 = this.f12321e;
                if (rawVarint32 <= i10 - i11) {
                    String strA = y0.f12613a.a(i11, this.f12317a, rawVarint32);
                    this.f12321e += rawVarint32;
                    return strA;
                }
            }
            if (rawVarint32 == 0) {
                return "";
            }
            if (rawVarint32 <= 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            throw InvalidProtocolBufferException.truncatedMessage();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readTag() throws IOException {
            if (isAtEnd()) {
                this.f12323g = 0;
                return 0;
            }
            int rawVarint32 = readRawVarint32();
            this.f12323g = rawVarint32;
            if (WireFormat.getTagFieldNumber(rawVarint32) != 0) {
                return this.f12323g;
            }
            throw InvalidProtocolBufferException.invalidTag();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readUInt32() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readUInt64() throws IOException {
            return readRawVarint64();
        }

        @Override // com.google.protobuf.CodedInputStream
        @Deprecated
        public final void readUnknownGroup(int i10, MessageLite.Builder builder) throws IOException {
            readGroup(i10, builder, ExtensionRegistryLite.getEmptyRegistry());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void resetSizeCounter() {
            this.f12322f = this.f12321e;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean skipField(int i10) throws IOException {
            int tagWireType = WireFormat.getTagWireType(i10);
            int i11 = 0;
            if (tagWireType == 0) {
                if (this.f12319c - this.f12321e < 10) {
                    while (i11 < 10) {
                        if (readRawByte() < 0) {
                            i11++;
                        }
                    }
                    throw InvalidProtocolBufferException.malformedVarint();
                }
                while (i11 < 10) {
                    int i12 = this.f12321e;
                    this.f12321e = i12 + 1;
                    if (this.f12317a[i12] < 0) {
                        i11++;
                    }
                }
                throw InvalidProtocolBufferException.malformedVarint();
                return true;
            }
            if (tagWireType == 1) {
                skipRawBytes(8);
                return true;
            }
            if (tagWireType == 2) {
                skipRawBytes(readRawVarint32());
                return true;
            }
            if (tagWireType == 3) {
                skipMessage();
                checkLastTagWas(WireFormat.makeTag(WireFormat.getTagFieldNumber(i10), 4));
                return true;
            }
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            skipRawBytes(4);
            return true;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean skipField(int i10, CodedOutputStream codedOutputStream) throws IOException {
            int tagWireType = WireFormat.getTagWireType(i10);
            if (tagWireType == 0) {
                long rawVarint64 = readRawVarint64();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeUInt64NoTag(rawVarint64);
                return true;
            }
            if (tagWireType == 1) {
                long rawLittleEndian64 = readRawLittleEndian64();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeFixed64NoTag(rawLittleEndian64);
                return true;
            }
            if (tagWireType == 2) {
                ByteString bytes = readBytes();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeBytesNoTag(bytes);
                return true;
            }
            if (tagWireType == 3) {
                codedOutputStream.writeUInt32NoTag(i10);
                skipMessage(codedOutputStream);
                int iMakeTag = WireFormat.makeTag(WireFormat.getTagFieldNumber(i10), 4);
                checkLastTagWas(iMakeTag);
                codedOutputStream.writeUInt32NoTag(iMakeTag);
                return true;
            }
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            int rawLittleEndian32 = readRawLittleEndian32();
            codedOutputStream.writeUInt32NoTag(i10);
            codedOutputStream.writeFixed32NoTag(rawLittleEndian32);
            return true;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void skipRawBytes(int i10) throws IOException {
            if (i10 >= 0) {
                int i11 = this.f12319c;
                int i12 = this.f12321e;
                if (i10 <= i11 - i12) {
                    this.f12321e = i12 + i10;
                    return;
                }
            }
            if (i10 >= 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            throw InvalidProtocolBufferException.negativeSize();
        }
    }

    public static final class c extends CodedInputStream {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Iterable<ByteBuffer> f12326a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Iterator<ByteBuffer> f12327b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ByteBuffer f12328c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f12329d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f12330e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f12331f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f12332g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f12333h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f12334i;
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f12335k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f12336l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public long f12337m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public long f12338n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public long f12339o;

        public c(Iterable iterable, int i10, boolean z10) {
            super();
            this.f12333h = Integer.MAX_VALUE;
            this.f12331f = i10;
            this.f12326a = iterable;
            this.f12327b = iterable.iterator();
            this.f12329d = z10;
            this.j = 0;
            this.f12335k = 0;
            if (i10 != 0) {
                g();
                return;
            }
            this.f12328c = Internal.EMPTY_BYTE_BUFFER;
            this.f12336l = 0L;
            this.f12337m = 0L;
            this.f12339o = 0L;
            this.f12338n = 0L;
        }

        public final long a() {
            return this.f12339o - this.f12336l;
        }

        public final void b() throws InvalidProtocolBufferException {
            if (!this.f12327b.hasNext()) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            g();
        }

        public final void c(int i10, byte[] bArr) throws IOException {
            if (i10 < 0 || i10 > e()) {
                if (i10 > 0) {
                    throw InvalidProtocolBufferException.truncatedMessage();
                }
                if (i10 != 0) {
                    throw InvalidProtocolBufferException.negativeSize();
                }
                return;
            }
            int i11 = i10;
            while (i11 > 0) {
                if (a() == 0) {
                    b();
                }
                int iMin = Math.min(i11, (int) a());
                long j = iMin;
                x0.g(this.f12336l, bArr, i10 - i11, j);
                i11 -= iMin;
                this.f12336l += j;
            }
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void checkLastTagWas(int i10) throws InvalidProtocolBufferException {
            if (this.f12334i != i10) {
                throw InvalidProtocolBufferException.invalidEndTag();
            }
        }

        public final void d() {
            int i10 = this.f12331f + this.f12332g;
            this.f12331f = i10;
            int i11 = i10 - this.f12335k;
            int i12 = this.f12333h;
            if (i11 <= i12) {
                this.f12332g = 0;
                return;
            }
            int i13 = i11 - i12;
            this.f12332g = i13;
            this.f12331f = i10 - i13;
        }

        public final int e() {
            return (int) ((((long) (this.f12331f - this.j)) - this.f12336l) + this.f12337m);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void enableAliasing(boolean z10) {
            this.f12330e = z10;
        }

        public final ByteBuffer f(int i10, int i11) throws IOException {
            int iPosition = this.f12328c.position();
            int iLimit = this.f12328c.limit();
            ByteBuffer byteBuffer = this.f12328c;
            try {
                try {
                    byteBuffer.position(i10);
                    byteBuffer.limit(i11);
                    ByteBuffer byteBufferSlice = this.f12328c.slice();
                    byteBuffer.position(iPosition);
                    byteBuffer.limit(iLimit);
                    return byteBufferSlice;
                } catch (IllegalArgumentException unused) {
                    throw InvalidProtocolBufferException.truncatedMessage();
                }
            } catch (Throwable th2) {
                byteBuffer.position(iPosition);
                byteBuffer.limit(iLimit);
                throw th2;
            }
        }

        public final void g() {
            ByteBuffer next = this.f12327b.next();
            this.f12328c = next;
            this.j += (int) (this.f12336l - this.f12337m);
            long jPosition = next.position();
            this.f12336l = jPosition;
            this.f12337m = jPosition;
            this.f12339o = this.f12328c.limit();
            long jB = x0.b(this.f12328c);
            this.f12338n = jB;
            this.f12336l += jB;
            this.f12337m += jB;
            this.f12339o += jB;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getBytesUntilLimit() {
            int i10 = this.f12333h;
            if (i10 == Integer.MAX_VALUE) {
                return -1;
            }
            return i10 - getTotalBytesRead();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getLastTag() {
            return this.f12334i;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getTotalBytesRead() {
            return (int) ((((long) (this.j - this.f12335k)) + this.f12336l) - this.f12337m);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean isAtEnd() throws IOException {
            return (((long) this.j) + this.f12336l) - this.f12337m == ((long) this.f12331f);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void popLimit(int i10) {
            this.f12333h = i10;
            d();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int pushLimit(int i10) throws InvalidProtocolBufferException {
            if (i10 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            int totalBytesRead = getTotalBytesRead() + i10;
            int i11 = this.f12333h;
            if (totalBytesRead > i11) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12333h = totalBytesRead;
            d();
            return i11;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean readBool() throws IOException {
            return readRawVarint64() != 0;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte[] readByteArray() throws IOException {
            return readRawBytes(readRawVarint32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final ByteBuffer readByteBuffer() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 > 0) {
                long j = rawVarint32;
                if (j <= a()) {
                    if (this.f12329d || !this.f12330e) {
                        byte[] bArr = new byte[rawVarint32];
                        x0.g(this.f12336l, bArr, 0L, j);
                        this.f12336l += j;
                        return ByteBuffer.wrap(bArr);
                    }
                    long j10 = this.f12336l + j;
                    this.f12336l = j10;
                    long j11 = j10 - this.f12338n;
                    return f((int) (j11 - j), (int) j11);
                }
            }
            if (rawVarint32 > 0 && rawVarint32 <= e()) {
                byte[] bArr2 = new byte[rawVarint32];
                c(rawVarint32, bArr2);
                return ByteBuffer.wrap(bArr2);
            }
            if (rawVarint32 == 0) {
                return Internal.EMPTY_BYTE_BUFFER;
            }
            if (rawVarint32 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            throw InvalidProtocolBufferException.truncatedMessage();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final ByteString readBytes() throws IOException {
            int rawVarint32 = readRawVarint32();
            boolean z10 = this.f12329d;
            if (rawVarint32 > 0) {
                long j = rawVarint32;
                long j10 = this.f12339o;
                long j11 = this.f12336l;
                if (j <= j10 - j11) {
                    if (z10 && this.f12330e) {
                        int i10 = (int) (j11 - this.f12338n);
                        ByteString byteStringWrap = ByteString.wrap(f(i10, rawVarint32 + i10));
                        this.f12336l += j;
                        return byteStringWrap;
                    }
                    byte[] bArr = new byte[rawVarint32];
                    x0.g(j11, bArr, 0L, j);
                    this.f12336l += j;
                    return ByteString.wrap(bArr);
                }
            }
            if (rawVarint32 <= 0 || rawVarint32 > e()) {
                if (rawVarint32 == 0) {
                    return ByteString.EMPTY;
                }
                if (rawVarint32 < 0) {
                    throw InvalidProtocolBufferException.negativeSize();
                }
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            if (!z10 || !this.f12330e) {
                byte[] bArr2 = new byte[rawVarint32];
                c(rawVarint32, bArr2);
                return ByteString.wrap(bArr2);
            }
            ArrayList arrayList = new ArrayList();
            while (rawVarint32 > 0) {
                if (a() == 0) {
                    b();
                }
                int iMin = Math.min(rawVarint32, (int) a());
                int i11 = (int) (this.f12336l - this.f12338n);
                arrayList.add(ByteString.wrap(f(i11, i11 + iMin)));
                rawVarint32 -= iMin;
                this.f12336l += (long) iMin;
            }
            return ByteString.copyFrom(arrayList);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final double readDouble() throws IOException {
            return Double.longBitsToDouble(readRawLittleEndian64());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readEnum() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readFixed32() throws IOException {
            return readRawLittleEndian32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readFixed64() throws IOException {
            return readRawLittleEndian64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final float readFloat() throws IOException {
            return Float.intBitsToFloat(readRawLittleEndian32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final <T extends MessageLite> T readGroup(int i10, Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            checkRecursionLimit();
            this.recursionDepth++;
            T t10 = (T) parser.parsePartialFrom(this, extensionRegistryLite);
            checkLastTagWas(WireFormat.makeTag(i10, 4));
            this.recursionDepth--;
            return t10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void readGroup(int i10, MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            checkRecursionLimit();
            this.recursionDepth++;
            builder.mergeFrom(this, extensionRegistryLite);
            checkLastTagWas(WireFormat.makeTag(i10, 4));
            this.recursionDepth--;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readInt32() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readInt64() throws IOException {
            return readRawVarint64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final <T extends MessageLite> T readMessage(Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            int rawVarint32 = readRawVarint32();
            checkRecursionLimit();
            int iPushLimit = pushLimit(rawVarint32);
            this.recursionDepth++;
            T t10 = (T) parser.parsePartialFrom(this, extensionRegistryLite);
            checkLastTagWas(0);
            this.recursionDepth--;
            if (getBytesUntilLimit() != 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            popLimit(iPushLimit);
            return t10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void readMessage(MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            int rawVarint32 = readRawVarint32();
            checkRecursionLimit();
            int iPushLimit = pushLimit(rawVarint32);
            this.recursionDepth++;
            builder.mergeFrom(this, extensionRegistryLite);
            checkLastTagWas(0);
            this.recursionDepth--;
            if (getBytesUntilLimit() != 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            popLimit(iPushLimit);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte readRawByte() throws IOException {
            if (a() == 0) {
                b();
            }
            long j = this.f12336l;
            this.f12336l = 1 + j;
            return x0.f12606c.f(j);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte[] readRawBytes(int i10) throws IOException {
            if (i10 >= 0) {
                long j = i10;
                if (j <= a()) {
                    byte[] bArr = new byte[i10];
                    x0.g(this.f12336l, bArr, 0L, j);
                    this.f12336l += j;
                    return bArr;
                }
            }
            if (i10 >= 0 && i10 <= e()) {
                byte[] bArr2 = new byte[i10];
                c(i10, bArr2);
                return bArr2;
            }
            if (i10 > 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            if (i10 == 0) {
                return Internal.EMPTY_BYTE_ARRAY;
            }
            throw InvalidProtocolBufferException.negativeSize();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readRawLittleEndian32() throws IOException {
            if (a() < 4) {
                return (readRawByte() & 255) | ((readRawByte() & 255) << 8) | ((readRawByte() & 255) << 16) | ((readRawByte() & 255) << 24);
            }
            long j = this.f12336l;
            this.f12336l = 4 + j;
            x0.e eVar = x0.f12606c;
            return ((eVar.f(j + 3) & 255) << 24) | (eVar.f(j) & 255) | ((eVar.f(1 + j) & 255) << 8) | ((eVar.f(2 + j) & 255) << 16);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawLittleEndian64() throws IOException {
            if (a() < 8) {
                return (((long) readRawByte()) & 255) | ((((long) readRawByte()) & 255) << 8) | ((((long) readRawByte()) & 255) << 16) | ((((long) readRawByte()) & 255) << 24) | ((((long) readRawByte()) & 255) << 32) | ((((long) readRawByte()) & 255) << 40) | ((((long) readRawByte()) & 255) << 48) | ((((long) readRawByte()) & 255) << 56);
            }
            long j = this.f12336l;
            this.f12336l = 8 + j;
            x0.e eVar = x0.f12606c;
            return ((((long) eVar.f(j + 7)) & 255) << 56) | ((((long) eVar.f(j + 1)) & 255) << 8) | (((long) eVar.f(j)) & 255) | ((((long) eVar.f(2 + j)) & 255) << 16) | ((((long) eVar.f(3 + j)) & 255) << 24) | ((((long) eVar.f(4 + j)) & 255) << 32) | ((((long) eVar.f(5 + j)) & 255) << 40) | ((((long) eVar.f(6 + j)) & 255) << 48);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readRawVarint32() throws IOException {
            int i10;
            long j = this.f12336l;
            if (this.f12339o != j) {
                long j10 = j + 1;
                x0.e eVar = x0.f12606c;
                byte bF = eVar.f(j);
                if (bF >= 0) {
                    this.f12336l++;
                    return bF;
                }
                if (this.f12339o - this.f12336l >= 10) {
                    long j11 = 2 + j;
                    int iF = (eVar.f(j10) << 7) ^ bF;
                    if (iF < 0) {
                        i10 = iF ^ (-128);
                    } else {
                        long j12 = 3 + j;
                        int iF2 = (eVar.f(j11) << 14) ^ iF;
                        if (iF2 >= 0) {
                            i10 = iF2 ^ 16256;
                        } else {
                            long j13 = 4 + j;
                            int iF3 = iF2 ^ (eVar.f(j12) << 21);
                            if (iF3 < 0) {
                                i10 = (-2080896) ^ iF3;
                            } else {
                                j12 = 5 + j;
                                byte bF2 = eVar.f(j13);
                                int i11 = (iF3 ^ (bF2 << 28)) ^ 266354560;
                                if (bF2 < 0) {
                                    j13 = 6 + j;
                                    if (eVar.f(j12) < 0) {
                                        j12 = 7 + j;
                                        if (eVar.f(j13) < 0) {
                                            j13 = 8 + j;
                                            if (eVar.f(j12) < 0) {
                                                j12 = 9 + j;
                                                if (eVar.f(j13) < 0) {
                                                    long j14 = j + 10;
                                                    if (eVar.f(j12) >= 0) {
                                                        i10 = i11;
                                                        j11 = j14;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    i10 = i11;
                                }
                                i10 = i11;
                            }
                            j11 = j13;
                        }
                        j11 = j12;
                    }
                    this.f12336l = j11;
                    return i10;
                }
            }
            return (int) readRawVarint64SlowPath();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawVarint64() throws IOException {
            long j;
            long j10;
            long j11;
            long j12 = this.f12336l;
            if (this.f12339o != j12) {
                long j13 = j12 + 1;
                x0.e eVar = x0.f12606c;
                byte bF = eVar.f(j12);
                if (bF >= 0) {
                    this.f12336l++;
                    return bF;
                }
                if (this.f12339o - this.f12336l >= 10) {
                    long j14 = 2 + j12;
                    int iF = (eVar.f(j13) << 7) ^ bF;
                    if (iF < 0) {
                        j = iF ^ (-128);
                    } else {
                        long j15 = 3 + j12;
                        int iF2 = (eVar.f(j14) << 14) ^ iF;
                        if (iF2 >= 0) {
                            j = iF2 ^ 16256;
                        } else {
                            long j16 = 4 + j12;
                            int iF3 = iF2 ^ (eVar.f(j15) << 21);
                            if (iF3 < 0) {
                                j = (-2080896) ^ iF3;
                                j14 = j16;
                            } else {
                                long j17 = 5 + j12;
                                long jF = (((long) eVar.f(j16)) << 28) ^ ((long) iF3);
                                if (jF >= 0) {
                                    j11 = 266354560;
                                } else {
                                    j15 = 6 + j12;
                                    long jF2 = jF ^ (((long) eVar.f(j17)) << 35);
                                    if (jF2 < 0) {
                                        j10 = -34093383808L;
                                    } else {
                                        j17 = 7 + j12;
                                        jF = jF2 ^ (((long) eVar.f(j15)) << 42);
                                        if (jF >= 0) {
                                            j11 = 4363953127296L;
                                        } else {
                                            j15 = 8 + j12;
                                            jF2 = jF ^ (((long) eVar.f(j17)) << 49);
                                            if (jF2 < 0) {
                                                j10 = -558586000294016L;
                                            } else {
                                                j17 = 9 + j12;
                                                long jF3 = (jF2 ^ (((long) eVar.f(j15)) << 56)) ^ 71499008037633920L;
                                                if (jF3 < 0) {
                                                    long j18 = j12 + 10;
                                                    if (eVar.f(j17) >= 0) {
                                                        j14 = j18;
                                                        j = jF3;
                                                    }
                                                } else {
                                                    j = jF3;
                                                    j14 = j17;
                                                }
                                            }
                                        }
                                    }
                                    j = j10 ^ jF2;
                                }
                                j = j11 ^ jF;
                                j14 = j17;
                            }
                        }
                        j14 = j15;
                    }
                    this.f12336l = j14;
                    return j;
                }
            }
            return readRawVarint64SlowPath();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawVarint64SlowPath() throws IOException {
            long j = 0;
            for (int i10 = 0; i10 < 64; i10 += 7) {
                byte rawByte = readRawByte();
                j |= ((long) (rawByte & 127)) << i10;
                if ((rawByte & 128) == 0) {
                    return j;
                }
            }
            throw InvalidProtocolBufferException.malformedVarint();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readSFixed32() throws IOException {
            return readRawLittleEndian32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readSFixed64() throws IOException {
            return readRawLittleEndian64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readSInt32() throws IOException {
            return CodedInputStream.decodeZigZag32(readRawVarint32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readSInt64() throws IOException {
            return CodedInputStream.decodeZigZag64(readRawVarint64());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final String readString() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 > 0) {
                long j = rawVarint32;
                long j10 = this.f12339o;
                long j11 = this.f12336l;
                if (j <= j10 - j11) {
                    byte[] bArr = new byte[rawVarint32];
                    x0.g(j11, bArr, 0L, j);
                    String str = new String(bArr, Internal.UTF_8);
                    this.f12336l += j;
                    return str;
                }
            }
            if (rawVarint32 > 0 && rawVarint32 <= e()) {
                byte[] bArr2 = new byte[rawVarint32];
                c(rawVarint32, bArr2);
                return new String(bArr2, Internal.UTF_8);
            }
            if (rawVarint32 == 0) {
                return "";
            }
            if (rawVarint32 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            throw InvalidProtocolBufferException.truncatedMessage();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final String readStringRequireUtf8() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 > 0) {
                long j = rawVarint32;
                long j10 = this.f12339o;
                long j11 = this.f12336l;
                if (j <= j10 - j11) {
                    String strC = y0.c(this.f12328c, (int) (j11 - this.f12337m), rawVarint32);
                    this.f12336l += j;
                    return strC;
                }
            }
            if (rawVarint32 >= 0 && rawVarint32 <= e()) {
                byte[] bArr = new byte[rawVarint32];
                c(rawVarint32, bArr);
                return y0.f12613a.a(0, bArr, rawVarint32);
            }
            if (rawVarint32 == 0) {
                return "";
            }
            if (rawVarint32 <= 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            throw InvalidProtocolBufferException.truncatedMessage();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readTag() throws IOException {
            if (isAtEnd()) {
                this.f12334i = 0;
                return 0;
            }
            int rawVarint32 = readRawVarint32();
            this.f12334i = rawVarint32;
            if (WireFormat.getTagFieldNumber(rawVarint32) != 0) {
                return this.f12334i;
            }
            throw InvalidProtocolBufferException.invalidTag();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readUInt32() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readUInt64() throws IOException {
            return readRawVarint64();
        }

        @Override // com.google.protobuf.CodedInputStream
        @Deprecated
        public final void readUnknownGroup(int i10, MessageLite.Builder builder) throws IOException {
            readGroup(i10, builder, ExtensionRegistryLite.getEmptyRegistry());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void resetSizeCounter() {
            this.f12335k = (int) ((((long) this.j) + this.f12336l) - this.f12337m);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean skipField(int i10) throws IOException {
            int tagWireType = WireFormat.getTagWireType(i10);
            if (tagWireType == 0) {
                for (int i11 = 0; i11 < 10; i11++) {
                    if (readRawByte() >= 0) {
                        return true;
                    }
                }
                throw InvalidProtocolBufferException.malformedVarint();
            }
            if (tagWireType == 1) {
                skipRawBytes(8);
                return true;
            }
            if (tagWireType == 2) {
                skipRawBytes(readRawVarint32());
                return true;
            }
            if (tagWireType == 3) {
                skipMessage();
                checkLastTagWas(WireFormat.makeTag(WireFormat.getTagFieldNumber(i10), 4));
                return true;
            }
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            skipRawBytes(4);
            return true;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean skipField(int i10, CodedOutputStream codedOutputStream) throws IOException {
            int tagWireType = WireFormat.getTagWireType(i10);
            if (tagWireType == 0) {
                long rawVarint64 = readRawVarint64();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeUInt64NoTag(rawVarint64);
                return true;
            }
            if (tagWireType == 1) {
                long rawLittleEndian64 = readRawLittleEndian64();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeFixed64NoTag(rawLittleEndian64);
                return true;
            }
            if (tagWireType == 2) {
                ByteString bytes = readBytes();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeBytesNoTag(bytes);
                return true;
            }
            if (tagWireType == 3) {
                codedOutputStream.writeUInt32NoTag(i10);
                skipMessage(codedOutputStream);
                int iMakeTag = WireFormat.makeTag(WireFormat.getTagFieldNumber(i10), 4);
                checkLastTagWas(iMakeTag);
                codedOutputStream.writeUInt32NoTag(iMakeTag);
                return true;
            }
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            int rawLittleEndian32 = readRawLittleEndian32();
            codedOutputStream.writeUInt32NoTag(i10);
            codedOutputStream.writeFixed32NoTag(rawLittleEndian32);
            return true;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void skipRawBytes(int i10) throws IOException {
            if (i10 < 0 || i10 > (((long) (this.f12331f - this.j)) - this.f12336l) + this.f12337m) {
                if (i10 >= 0) {
                    throw InvalidProtocolBufferException.truncatedMessage();
                }
                throw InvalidProtocolBufferException.negativeSize();
            }
            while (i10 > 0) {
                if (a() == 0) {
                    b();
                }
                int iMin = Math.min(i10, (int) a());
                i10 -= iMin;
                this.f12336l += (long) iMin;
            }
        }
    }

    public static final class d extends CodedInputStream {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final InputStream f12340a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f12341b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f12342c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f12343d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f12344e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f12345f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f12346g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f12347h;

        public d(InputStream inputStream, int i10) {
            super();
            this.f12347h = Integer.MAX_VALUE;
            Internal.checkNotNull(inputStream, "input");
            this.f12340a = inputStream;
            this.f12341b = new byte[i10];
            this.f12342c = 0;
            this.f12344e = 0;
            this.f12346g = 0;
        }

        public final byte[] a(int i10, boolean z10) throws IOException {
            byte[] bArrB = b(i10);
            if (bArrB != null) {
                return z10 ? (byte[]) bArrB.clone() : bArrB;
            }
            int i11 = this.f12344e;
            int i12 = this.f12342c;
            int length = i12 - i11;
            this.f12346g += i12;
            this.f12344e = 0;
            this.f12342c = 0;
            ArrayList arrayListC = c(i10 - length);
            byte[] bArr = new byte[i10];
            System.arraycopy(this.f12341b, i11, bArr, 0, length);
            int size = arrayListC.size();
            int i13 = 0;
            while (i13 < size) {
                Object obj = arrayListC.get(i13);
                i13++;
                byte[] bArr2 = (byte[]) obj;
                System.arraycopy(bArr2, 0, bArr, length, bArr2.length);
                length += bArr2.length;
            }
            return bArr;
        }

        public final byte[] b(int i10) throws IOException {
            if (i10 == 0) {
                return Internal.EMPTY_BYTE_ARRAY;
            }
            if (i10 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            int i11 = this.f12346g;
            int i12 = this.f12344e;
            int i13 = i11 + i12 + i10;
            if (i13 - this.sizeLimit > 0) {
                throw InvalidProtocolBufferException.sizeLimitExceeded();
            }
            int i14 = this.f12347h;
            if (i13 > i14) {
                skipRawBytes((i14 - i11) - i12);
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            int i15 = this.f12342c - i12;
            int i16 = i10 - i15;
            InputStream inputStream = this.f12340a;
            if (i16 >= 4096) {
                try {
                    if (i16 > inputStream.available()) {
                        return null;
                    }
                } catch (InvalidProtocolBufferException e10) {
                    e10.setThrownFromInputStream();
                    throw e10;
                }
            }
            byte[] bArr = new byte[i10];
            System.arraycopy(this.f12341b, this.f12344e, bArr, 0, i15);
            this.f12346g += this.f12342c;
            this.f12344e = 0;
            this.f12342c = 0;
            while (i15 < i10) {
                try {
                    int i17 = inputStream.read(bArr, i15, i10 - i15);
                    if (i17 == -1) {
                        throw InvalidProtocolBufferException.truncatedMessage();
                    }
                    this.f12346g += i17;
                    i15 += i17;
                } catch (InvalidProtocolBufferException e11) {
                    e11.setThrownFromInputStream();
                    throw e11;
                }
            }
            return bArr;
        }

        public final ArrayList c(int i10) throws IOException {
            ArrayList arrayList = new ArrayList();
            while (i10 > 0) {
                int iMin = Math.min(i10, 4096);
                byte[] bArr = new byte[iMin];
                int i11 = 0;
                while (i11 < iMin) {
                    int i12 = this.f12340a.read(bArr, i11, iMin - i11);
                    if (i12 == -1) {
                        throw InvalidProtocolBufferException.truncatedMessage();
                    }
                    this.f12346g += i12;
                    i11 += i12;
                }
                i10 -= iMin;
                arrayList.add(bArr);
            }
            return arrayList;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void checkLastTagWas(int i10) throws InvalidProtocolBufferException {
            if (this.f12345f != i10) {
                throw InvalidProtocolBufferException.invalidEndTag();
            }
        }

        public final void d() {
            int i10 = this.f12342c + this.f12343d;
            this.f12342c = i10;
            int i11 = this.f12346g + i10;
            int i12 = this.f12347h;
            if (i11 <= i12) {
                this.f12343d = 0;
                return;
            }
            int i13 = i11 - i12;
            this.f12343d = i13;
            this.f12342c = i10 - i13;
        }

        public final void e(int i10) throws IOException {
            if (f(i10)) {
                return;
            }
            if (i10 <= (this.sizeLimit - this.f12346g) - this.f12344e) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            throw InvalidProtocolBufferException.sizeLimitExceeded();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void enableAliasing(boolean z10) {
        }

        public final boolean f(int i10) throws IOException {
            InputStream inputStream = this.f12340a;
            int i11 = this.f12344e;
            int i12 = i11 + i10;
            int i13 = this.f12342c;
            if (i12 <= i13) {
                throw new IllegalStateException(androidx.appcompat.widget.q.d(i10, "refillBuffer() called when ", " bytes were already available in buffer"));
            }
            int i14 = this.sizeLimit;
            int i15 = this.f12346g;
            if (i10 <= (i14 - i15) - i11 && i15 + i11 + i10 <= this.f12347h) {
                byte[] bArr = this.f12341b;
                if (i11 > 0) {
                    if (i13 > i11) {
                        System.arraycopy(bArr, i11, bArr, 0, i13 - i11);
                    }
                    this.f12346g += i11;
                    this.f12342c -= i11;
                    this.f12344e = 0;
                }
                int i16 = this.f12342c;
                try {
                    int i17 = inputStream.read(bArr, i16, Math.min(bArr.length - i16, (this.sizeLimit - this.f12346g) - i16));
                    if (i17 == 0 || i17 < -1 || i17 > bArr.length) {
                        throw new IllegalStateException(inputStream.getClass() + "#read(byte[]) returned invalid result: " + i17 + "\nThe InputStream implementation is buggy.");
                    }
                    if (i17 > 0) {
                        this.f12342c += i17;
                        d();
                        if (this.f12342c >= i10) {
                            return true;
                        }
                        return f(i10);
                    }
                } catch (InvalidProtocolBufferException e10) {
                    e10.setThrownFromInputStream();
                    throw e10;
                }
            }
            return false;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getBytesUntilLimit() {
            int i10 = this.f12347h;
            if (i10 == Integer.MAX_VALUE) {
                return -1;
            }
            return i10 - (this.f12346g + this.f12344e);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getLastTag() {
            return this.f12345f;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getTotalBytesRead() {
            return this.f12346g + this.f12344e;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean isAtEnd() throws IOException {
            return this.f12344e == this.f12342c && !f(1);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void popLimit(int i10) {
            this.f12347h = i10;
            d();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int pushLimit(int i10) throws InvalidProtocolBufferException {
            if (i10 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            int i11 = this.f12346g + this.f12344e + i10;
            int i12 = this.f12347h;
            if (i11 > i12) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12347h = i11;
            d();
            return i12;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean readBool() throws IOException {
            return readRawVarint64() != 0;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte[] readByteArray() throws IOException {
            int rawVarint32 = readRawVarint32();
            int i10 = this.f12342c;
            int i11 = this.f12344e;
            if (rawVarint32 > i10 - i11 || rawVarint32 <= 0) {
                if (rawVarint32 >= 0) {
                    return a(rawVarint32, false);
                }
                throw InvalidProtocolBufferException.negativeSize();
            }
            byte[] bArrCopyOfRange = Arrays.copyOfRange(this.f12341b, i11, i11 + rawVarint32);
            this.f12344e += rawVarint32;
            return bArrCopyOfRange;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final ByteBuffer readByteBuffer() throws IOException {
            int rawVarint32 = readRawVarint32();
            int i10 = this.f12342c;
            int i11 = this.f12344e;
            if (rawVarint32 <= i10 - i11 && rawVarint32 > 0) {
                ByteBuffer byteBufferWrap = ByteBuffer.wrap(Arrays.copyOfRange(this.f12341b, i11, i11 + rawVarint32));
                this.f12344e += rawVarint32;
                return byteBufferWrap;
            }
            if (rawVarint32 == 0) {
                return Internal.EMPTY_BYTE_BUFFER;
            }
            if (rawVarint32 >= 0) {
                return ByteBuffer.wrap(a(rawVarint32, true));
            }
            throw InvalidProtocolBufferException.negativeSize();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final ByteString readBytes() throws IOException {
            int rawVarint32 = readRawVarint32();
            int i10 = this.f12342c;
            int i11 = this.f12344e;
            int i12 = i10 - i11;
            byte[] bArr = this.f12341b;
            if (rawVarint32 <= i12 && rawVarint32 > 0) {
                ByteString byteStringCopyFrom = ByteString.copyFrom(bArr, i11, rawVarint32);
                this.f12344e += rawVarint32;
                return byteStringCopyFrom;
            }
            if (rawVarint32 == 0) {
                return ByteString.EMPTY;
            }
            if (rawVarint32 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            byte[] bArrB = b(rawVarint32);
            if (bArrB != null) {
                return ByteString.copyFrom(bArrB);
            }
            int i13 = this.f12344e;
            int i14 = this.f12342c;
            int length = i14 - i13;
            this.f12346g += i14;
            this.f12344e = 0;
            this.f12342c = 0;
            ArrayList arrayListC = c(rawVarint32 - length);
            byte[] bArr2 = new byte[rawVarint32];
            System.arraycopy(bArr, i13, bArr2, 0, length);
            int size = arrayListC.size();
            int i15 = 0;
            while (i15 < size) {
                Object obj = arrayListC.get(i15);
                i15++;
                byte[] bArr3 = (byte[]) obj;
                System.arraycopy(bArr3, 0, bArr2, length, bArr3.length);
                length += bArr3.length;
            }
            return ByteString.wrap(bArr2);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final double readDouble() throws IOException {
            return Double.longBitsToDouble(readRawLittleEndian64());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readEnum() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readFixed32() throws IOException {
            return readRawLittleEndian32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readFixed64() throws IOException {
            return readRawLittleEndian64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final float readFloat() throws IOException {
            return Float.intBitsToFloat(readRawLittleEndian32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final <T extends MessageLite> T readGroup(int i10, Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            checkRecursionLimit();
            this.recursionDepth++;
            T t10 = (T) parser.parsePartialFrom(this, extensionRegistryLite);
            checkLastTagWas(WireFormat.makeTag(i10, 4));
            this.recursionDepth--;
            return t10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void readGroup(int i10, MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            checkRecursionLimit();
            this.recursionDepth++;
            builder.mergeFrom(this, extensionRegistryLite);
            checkLastTagWas(WireFormat.makeTag(i10, 4));
            this.recursionDepth--;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readInt32() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readInt64() throws IOException {
            return readRawVarint64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final <T extends MessageLite> T readMessage(Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            int rawVarint32 = readRawVarint32();
            checkRecursionLimit();
            int iPushLimit = pushLimit(rawVarint32);
            this.recursionDepth++;
            T t10 = (T) parser.parsePartialFrom(this, extensionRegistryLite);
            checkLastTagWas(0);
            this.recursionDepth--;
            if (getBytesUntilLimit() != 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            popLimit(iPushLimit);
            return t10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void readMessage(MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            int rawVarint32 = readRawVarint32();
            checkRecursionLimit();
            int iPushLimit = pushLimit(rawVarint32);
            this.recursionDepth++;
            builder.mergeFrom(this, extensionRegistryLite);
            checkLastTagWas(0);
            this.recursionDepth--;
            if (getBytesUntilLimit() != 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            popLimit(iPushLimit);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte readRawByte() throws IOException {
            if (this.f12344e == this.f12342c) {
                e(1);
            }
            int i10 = this.f12344e;
            this.f12344e = i10 + 1;
            return this.f12341b[i10];
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte[] readRawBytes(int i10) throws IOException {
            int i11 = this.f12344e;
            if (i10 > this.f12342c - i11 || i10 <= 0) {
                return a(i10, false);
            }
            int i12 = i10 + i11;
            this.f12344e = i12;
            return Arrays.copyOfRange(this.f12341b, i11, i12);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readRawLittleEndian32() throws IOException {
            int i10 = this.f12344e;
            if (this.f12342c - i10 < 4) {
                e(4);
                i10 = this.f12344e;
            }
            this.f12344e = i10 + 4;
            byte[] bArr = this.f12341b;
            return ((bArr[i10 + 3] & 255) << 24) | (bArr[i10] & 255) | ((bArr[i10 + 1] & 255) << 8) | ((bArr[i10 + 2] & 255) << 16);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawLittleEndian64() throws IOException {
            int i10 = this.f12344e;
            if (this.f12342c - i10 < 8) {
                e(8);
                i10 = this.f12344e;
            }
            this.f12344e = i10 + 8;
            byte[] bArr = this.f12341b;
            return ((((long) bArr[i10 + 7]) & 255) << 56) | (((long) bArr[i10]) & 255) | ((((long) bArr[i10 + 1]) & 255) << 8) | ((((long) bArr[i10 + 2]) & 255) << 16) | ((((long) bArr[i10 + 3]) & 255) << 24) | ((((long) bArr[i10 + 4]) & 255) << 32) | ((((long) bArr[i10 + 5]) & 255) << 40) | ((((long) bArr[i10 + 6]) & 255) << 48);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readRawVarint32() throws IOException {
            int i10;
            int i11 = this.f12344e;
            int i12 = this.f12342c;
            if (i12 != i11) {
                int i13 = i11 + 1;
                byte[] bArr = this.f12341b;
                byte b10 = bArr[i11];
                if (b10 >= 0) {
                    this.f12344e = i13;
                    return b10;
                }
                if (i12 - i13 >= 9) {
                    int i14 = i11 + 2;
                    int i15 = (bArr[i13] << 7) ^ b10;
                    if (i15 < 0) {
                        i10 = i15 ^ (-128);
                    } else {
                        int i16 = i11 + 3;
                        int i17 = (bArr[i14] << 14) ^ i15;
                        if (i17 >= 0) {
                            i10 = i17 ^ 16256;
                        } else {
                            int i18 = i11 + 4;
                            int i19 = i17 ^ (bArr[i16] << 21);
                            if (i19 < 0) {
                                i10 = (-2080896) ^ i19;
                            } else {
                                i16 = i11 + 5;
                                byte b11 = bArr[i18];
                                int i20 = (i19 ^ (b11 << 28)) ^ 266354560;
                                if (b11 < 0) {
                                    i18 = i11 + 6;
                                    if (bArr[i16] < 0) {
                                        i16 = i11 + 7;
                                        if (bArr[i18] < 0) {
                                            i18 = i11 + 8;
                                            if (bArr[i16] < 0) {
                                                i16 = i11 + 9;
                                                if (bArr[i18] < 0) {
                                                    int i21 = i11 + 10;
                                                    if (bArr[i16] >= 0) {
                                                        i14 = i21;
                                                        i10 = i20;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    i10 = i20;
                                }
                                i10 = i20;
                            }
                            i14 = i18;
                        }
                        i14 = i16;
                    }
                    this.f12344e = i14;
                    return i10;
                }
            }
            return (int) readRawVarint64SlowPath();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawVarint64() throws IOException {
            long j;
            long j10;
            long j11;
            long j12;
            int i10 = this.f12344e;
            int i11 = this.f12342c;
            if (i11 != i10) {
                int i12 = i10 + 1;
                byte[] bArr = this.f12341b;
                byte b10 = bArr[i10];
                if (b10 >= 0) {
                    this.f12344e = i12;
                    return b10;
                }
                if (i11 - i12 >= 9) {
                    int i13 = i10 + 2;
                    int i14 = (bArr[i12] << 7) ^ b10;
                    if (i14 < 0) {
                        j = i14 ^ (-128);
                    } else {
                        int i15 = i10 + 3;
                        int i16 = (bArr[i13] << 14) ^ i14;
                        if (i16 >= 0) {
                            j = i16 ^ 16256;
                            i13 = i15;
                        } else {
                            int i17 = i10 + 4;
                            int i18 = i16 ^ (bArr[i15] << 21);
                            if (i18 < 0) {
                                j12 = (-2080896) ^ i18;
                            } else {
                                long j13 = i18;
                                i13 = i10 + 5;
                                long j14 = j13 ^ (((long) bArr[i17]) << 28);
                                if (j14 >= 0) {
                                    j11 = 266354560;
                                } else {
                                    i17 = i10 + 6;
                                    long j15 = j14 ^ (((long) bArr[i13]) << 35);
                                    if (j15 < 0) {
                                        j10 = -34093383808L;
                                    } else {
                                        i13 = i10 + 7;
                                        j14 = j15 ^ (((long) bArr[i17]) << 42);
                                        if (j14 >= 0) {
                                            j11 = 4363953127296L;
                                        } else {
                                            i17 = i10 + 8;
                                            j15 = j14 ^ (((long) bArr[i13]) << 49);
                                            if (j15 < 0) {
                                                j10 = -558586000294016L;
                                            } else {
                                                i13 = i10 + 9;
                                                long j16 = (j15 ^ (((long) bArr[i17]) << 56)) ^ 71499008037633920L;
                                                if (j16 < 0) {
                                                    int i19 = i10 + 10;
                                                    if (bArr[i13] >= 0) {
                                                        i13 = i19;
                                                    }
                                                }
                                                j = j16;
                                            }
                                        }
                                    }
                                    j12 = j10 ^ j15;
                                }
                                j = j11 ^ j14;
                            }
                            i13 = i17;
                            j = j12;
                        }
                    }
                    this.f12344e = i13;
                    return j;
                }
            }
            return readRawVarint64SlowPath();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawVarint64SlowPath() throws IOException {
            long j = 0;
            for (int i10 = 0; i10 < 64; i10 += 7) {
                byte rawByte = readRawByte();
                j |= ((long) (rawByte & 127)) << i10;
                if ((rawByte & 128) == 0) {
                    return j;
                }
            }
            throw InvalidProtocolBufferException.malformedVarint();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readSFixed32() throws IOException {
            return readRawLittleEndian32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readSFixed64() throws IOException {
            return readRawLittleEndian64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readSInt32() throws IOException {
            return CodedInputStream.decodeZigZag32(readRawVarint32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readSInt64() throws IOException {
            return CodedInputStream.decodeZigZag64(readRawVarint64());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final String readString() throws IOException {
            int rawVarint32 = readRawVarint32();
            byte[] bArr = this.f12341b;
            if (rawVarint32 > 0) {
                int i10 = this.f12342c;
                int i11 = this.f12344e;
                if (rawVarint32 <= i10 - i11) {
                    String str = new String(bArr, i11, rawVarint32, Internal.UTF_8);
                    this.f12344e += rawVarint32;
                    return str;
                }
            }
            if (rawVarint32 == 0) {
                return "";
            }
            if (rawVarint32 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            if (rawVarint32 > this.f12342c) {
                return new String(a(rawVarint32, false), Internal.UTF_8);
            }
            e(rawVarint32);
            String str2 = new String(bArr, this.f12344e, rawVarint32, Internal.UTF_8);
            this.f12344e += rawVarint32;
            return str2;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final String readStringRequireUtf8() throws IOException {
            int rawVarint32 = readRawVarint32();
            int i10 = this.f12344e;
            int i11 = this.f12342c;
            int i12 = i11 - i10;
            byte[] bArrA = this.f12341b;
            if (rawVarint32 <= i12 && rawVarint32 > 0) {
                this.f12344e = i10 + rawVarint32;
            } else {
                if (rawVarint32 == 0) {
                    return "";
                }
                if (rawVarint32 < 0) {
                    throw InvalidProtocolBufferException.negativeSize();
                }
                i10 = 0;
                if (rawVarint32 <= i11) {
                    e(rawVarint32);
                    this.f12344e = rawVarint32;
                } else {
                    bArrA = a(rawVarint32, false);
                }
            }
            return y0.f12613a.a(i10, bArrA, rawVarint32);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readTag() throws IOException {
            if (isAtEnd()) {
                this.f12345f = 0;
                return 0;
            }
            int rawVarint32 = readRawVarint32();
            this.f12345f = rawVarint32;
            if (WireFormat.getTagFieldNumber(rawVarint32) != 0) {
                return this.f12345f;
            }
            throw InvalidProtocolBufferException.invalidTag();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readUInt32() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readUInt64() throws IOException {
            return readRawVarint64();
        }

        @Override // com.google.protobuf.CodedInputStream
        @Deprecated
        public final void readUnknownGroup(int i10, MessageLite.Builder builder) throws IOException {
            readGroup(i10, builder, ExtensionRegistryLite.getEmptyRegistry());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void resetSizeCounter() {
            this.f12346g = -this.f12344e;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean skipField(int i10) throws IOException {
            int tagWireType = WireFormat.getTagWireType(i10);
            int i11 = 0;
            if (tagWireType == 0) {
                if (this.f12342c - this.f12344e < 10) {
                    while (i11 < 10) {
                        if (readRawByte() < 0) {
                            i11++;
                        }
                    }
                    throw InvalidProtocolBufferException.malformedVarint();
                }
                while (i11 < 10) {
                    int i12 = this.f12344e;
                    this.f12344e = i12 + 1;
                    if (this.f12341b[i12] < 0) {
                        i11++;
                    }
                }
                throw InvalidProtocolBufferException.malformedVarint();
                return true;
            }
            if (tagWireType == 1) {
                skipRawBytes(8);
                return true;
            }
            if (tagWireType == 2) {
                skipRawBytes(readRawVarint32());
                return true;
            }
            if (tagWireType == 3) {
                skipMessage();
                checkLastTagWas(WireFormat.makeTag(WireFormat.getTagFieldNumber(i10), 4));
                return true;
            }
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            skipRawBytes(4);
            return true;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean skipField(int i10, CodedOutputStream codedOutputStream) throws IOException {
            int tagWireType = WireFormat.getTagWireType(i10);
            if (tagWireType == 0) {
                long rawVarint64 = readRawVarint64();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeUInt64NoTag(rawVarint64);
                return true;
            }
            if (tagWireType == 1) {
                long rawLittleEndian64 = readRawLittleEndian64();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeFixed64NoTag(rawLittleEndian64);
                return true;
            }
            if (tagWireType == 2) {
                ByteString bytes = readBytes();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeBytesNoTag(bytes);
                return true;
            }
            if (tagWireType == 3) {
                codedOutputStream.writeUInt32NoTag(i10);
                skipMessage(codedOutputStream);
                int iMakeTag = WireFormat.makeTag(WireFormat.getTagFieldNumber(i10), 4);
                checkLastTagWas(iMakeTag);
                codedOutputStream.writeUInt32NoTag(iMakeTag);
                return true;
            }
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            int rawLittleEndian32 = readRawLittleEndian32();
            codedOutputStream.writeUInt32NoTag(i10);
            codedOutputStream.writeFixed32NoTag(rawLittleEndian32);
            return true;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void skipRawBytes(int i10) throws IOException {
            int i11 = this.f12342c;
            int i12 = this.f12344e;
            if (i10 <= i11 - i12 && i10 >= 0) {
                this.f12344e = i12 + i10;
                return;
            }
            InputStream inputStream = this.f12340a;
            if (i10 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            int i13 = this.f12346g;
            int i14 = i13 + i12;
            int i15 = i14 + i10;
            int i16 = this.f12347h;
            if (i15 > i16) {
                skipRawBytes((i16 - i13) - i12);
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12346g = i14;
            int i17 = i11 - i12;
            this.f12342c = 0;
            this.f12344e = 0;
            while (i17 < i10) {
                long j = i10 - i17;
                try {
                    try {
                        long jSkip = inputStream.skip(j);
                        if (jSkip < 0 || jSkip > j) {
                            throw new IllegalStateException(inputStream.getClass() + "#skip returned invalid result: " + jSkip + "\nThe InputStream implementation is buggy.");
                        }
                        if (jSkip == 0) {
                            break;
                        } else {
                            i17 += (int) jSkip;
                        }
                    } catch (InvalidProtocolBufferException e10) {
                        e10.setThrownFromInputStream();
                        throw e10;
                    }
                } catch (Throwable th2) {
                    this.f12346g += i17;
                    d();
                    throw th2;
                }
            }
            this.f12346g += i17;
            d();
            if (i17 >= i10) {
                return;
            }
            int i18 = this.f12342c;
            int i19 = i18 - this.f12344e;
            this.f12344e = i18;
            e(1);
            while (true) {
                int i20 = i10 - i19;
                int i21 = this.f12342c;
                if (i20 <= i21) {
                    this.f12344e = i20;
                    return;
                } else {
                    i19 += i21;
                    this.f12344e = i21;
                    e(1);
                }
            }
        }
    }

    public static final class e extends CodedInputStream {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ByteBuffer f12348a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f12349b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f12350c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f12351d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f12352e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f12353f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f12354g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f12355h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f12356i;
        public int j;

        public e(ByteBuffer byteBuffer, boolean z10) {
            super();
            this.j = Integer.MAX_VALUE;
            this.f12348a = byteBuffer;
            long jB = x0.b(byteBuffer);
            this.f12350c = jB;
            this.f12351d = ((long) byteBuffer.limit()) + jB;
            long jPosition = jB + ((long) byteBuffer.position());
            this.f12352e = jPosition;
            this.f12353f = jPosition;
            this.f12349b = z10;
        }

        public final void a() {
            long j = this.f12351d + ((long) this.f12354g);
            this.f12351d = j;
            int i10 = (int) (j - this.f12353f);
            int i11 = this.j;
            if (i10 <= i11) {
                this.f12354g = 0;
                return;
            }
            int i12 = i10 - i11;
            this.f12354g = i12;
            this.f12351d = j - ((long) i12);
        }

        public final int b() {
            return (int) (this.f12351d - this.f12352e);
        }

        public final ByteBuffer c(long j, long j10) throws IOException {
            long j11 = this.f12350c;
            ByteBuffer byteBuffer = this.f12348a;
            int iPosition = byteBuffer.position();
            int iLimit = byteBuffer.limit();
            try {
                try {
                    byteBuffer.position((int) (j - j11));
                    byteBuffer.limit((int) (j10 - j11));
                    ByteBuffer byteBufferSlice = byteBuffer.slice();
                    byteBuffer.position(iPosition);
                    byteBuffer.limit(iLimit);
                    return byteBufferSlice;
                } catch (IllegalArgumentException e10) {
                    InvalidProtocolBufferException invalidProtocolBufferExceptionTruncatedMessage = InvalidProtocolBufferException.truncatedMessage();
                    invalidProtocolBufferExceptionTruncatedMessage.initCause(e10);
                    throw invalidProtocolBufferExceptionTruncatedMessage;
                }
            } catch (Throwable th2) {
                byteBuffer.position(iPosition);
                byteBuffer.limit(iLimit);
                throw th2;
            }
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void checkLastTagWas(int i10) throws InvalidProtocolBufferException {
            if (this.f12355h != i10) {
                throw InvalidProtocolBufferException.invalidEndTag();
            }
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void enableAliasing(boolean z10) {
            this.f12356i = z10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getBytesUntilLimit() {
            int i10 = this.j;
            if (i10 == Integer.MAX_VALUE) {
                return -1;
            }
            return i10 - getTotalBytesRead();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getLastTag() {
            return this.f12355h;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int getTotalBytesRead() {
            return (int) (this.f12352e - this.f12353f);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean isAtEnd() throws IOException {
            return this.f12352e == this.f12351d;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void popLimit(int i10) {
            this.j = i10;
            a();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int pushLimit(int i10) throws InvalidProtocolBufferException {
            if (i10 < 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            int totalBytesRead = getTotalBytesRead() + i10;
            int i11 = this.j;
            if (totalBytesRead > i11) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.j = totalBytesRead;
            a();
            return i11;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean readBool() throws IOException {
            return readRawVarint64() != 0;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte[] readByteArray() throws IOException {
            return readRawBytes(readRawVarint32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final ByteBuffer readByteBuffer() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 <= 0 || rawVarint32 > b()) {
                if (rawVarint32 == 0) {
                    return Internal.EMPTY_BYTE_BUFFER;
                }
                if (rawVarint32 < 0) {
                    throw InvalidProtocolBufferException.negativeSize();
                }
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            if (this.f12349b || !this.f12356i) {
                byte[] bArr = new byte[rawVarint32];
                long j = rawVarint32;
                x0.g(this.f12352e, bArr, 0L, j);
                this.f12352e += j;
                return ByteBuffer.wrap(bArr);
            }
            long j10 = this.f12352e;
            long j11 = rawVarint32;
            ByteBuffer byteBufferC = c(j10, j10 + j11);
            this.f12352e += j11;
            return byteBufferC;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final ByteString readBytes() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 <= 0 || rawVarint32 > b()) {
                if (rawVarint32 == 0) {
                    return ByteString.EMPTY;
                }
                if (rawVarint32 < 0) {
                    throw InvalidProtocolBufferException.negativeSize();
                }
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            if (this.f12349b && this.f12356i) {
                long j = this.f12352e;
                long j10 = rawVarint32;
                ByteBuffer byteBufferC = c(j, j + j10);
                this.f12352e += j10;
                return ByteString.wrap(byteBufferC);
            }
            byte[] bArr = new byte[rawVarint32];
            long j11 = rawVarint32;
            x0.g(this.f12352e, bArr, 0L, j11);
            this.f12352e += j11;
            return ByteString.wrap(bArr);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final double readDouble() throws IOException {
            return Double.longBitsToDouble(readRawLittleEndian64());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readEnum() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readFixed32() throws IOException {
            return readRawLittleEndian32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readFixed64() throws IOException {
            return readRawLittleEndian64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final float readFloat() throws IOException {
            return Float.intBitsToFloat(readRawLittleEndian32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final <T extends MessageLite> T readGroup(int i10, Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            checkRecursionLimit();
            this.recursionDepth++;
            T t10 = (T) parser.parsePartialFrom(this, extensionRegistryLite);
            checkLastTagWas(WireFormat.makeTag(i10, 4));
            this.recursionDepth--;
            return t10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void readGroup(int i10, MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            checkRecursionLimit();
            this.recursionDepth++;
            builder.mergeFrom(this, extensionRegistryLite);
            checkLastTagWas(WireFormat.makeTag(i10, 4));
            this.recursionDepth--;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readInt32() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readInt64() throws IOException {
            return readRawVarint64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final <T extends MessageLite> T readMessage(Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            int rawVarint32 = readRawVarint32();
            checkRecursionLimit();
            int iPushLimit = pushLimit(rawVarint32);
            this.recursionDepth++;
            T t10 = (T) parser.parsePartialFrom(this, extensionRegistryLite);
            checkLastTagWas(0);
            this.recursionDepth--;
            if (getBytesUntilLimit() != 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            popLimit(iPushLimit);
            return t10;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void readMessage(MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            int rawVarint32 = readRawVarint32();
            checkRecursionLimit();
            int iPushLimit = pushLimit(rawVarint32);
            this.recursionDepth++;
            builder.mergeFrom(this, extensionRegistryLite);
            checkLastTagWas(0);
            this.recursionDepth--;
            if (getBytesUntilLimit() != 0) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            popLimit(iPushLimit);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte readRawByte() throws IOException {
            long j = this.f12352e;
            if (j == this.f12351d) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12352e = 1 + j;
            return x0.f12606c.f(j);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final byte[] readRawBytes(int i10) throws IOException {
            if (i10 < 0 || i10 > b()) {
                if (i10 > 0) {
                    throw InvalidProtocolBufferException.truncatedMessage();
                }
                if (i10 == 0) {
                    return Internal.EMPTY_BYTE_ARRAY;
                }
                throw InvalidProtocolBufferException.negativeSize();
            }
            byte[] bArr = new byte[i10];
            long j = this.f12352e;
            long j10 = i10;
            c(j, j + j10).get(bArr);
            this.f12352e += j10;
            return bArr;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readRawLittleEndian32() throws IOException {
            long j = this.f12352e;
            if (this.f12351d - j < 4) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12352e = 4 + j;
            x0.e eVar = x0.f12606c;
            return ((eVar.f(j + 3) & 255) << 24) | (eVar.f(j) & 255) | ((eVar.f(1 + j) & 255) << 8) | ((eVar.f(2 + j) & 255) << 16);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawLittleEndian64() throws IOException {
            long j = this.f12352e;
            if (this.f12351d - j < 8) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            this.f12352e = 8 + j;
            x0.e eVar = x0.f12606c;
            return ((((long) eVar.f(j + 7)) & 255) << 56) | (((long) eVar.f(j)) & 255) | ((((long) eVar.f(1 + j)) & 255) << 8) | ((((long) eVar.f(2 + j)) & 255) << 16) | ((((long) eVar.f(3 + j)) & 255) << 24) | ((((long) eVar.f(4 + j)) & 255) << 32) | ((((long) eVar.f(5 + j)) & 255) << 40) | ((((long) eVar.f(6 + j)) & 255) << 48);
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readRawVarint32() throws IOException {
            int i10;
            long j = this.f12352e;
            if (this.f12351d != j) {
                long j10 = 1 + j;
                x0.e eVar = x0.f12606c;
                byte bF = eVar.f(j);
                if (bF >= 0) {
                    this.f12352e = j10;
                    return bF;
                }
                if (this.f12351d - j10 >= 9) {
                    long j11 = 2 + j;
                    int iF = (eVar.f(j10) << 7) ^ bF;
                    if (iF < 0) {
                        i10 = iF ^ (-128);
                    } else {
                        long j12 = 3 + j;
                        int iF2 = iF ^ (eVar.f(j11) << 14);
                        if (iF2 >= 0) {
                            i10 = iF2 ^ 16256;
                        } else {
                            long j13 = 4 + j;
                            int iF3 = iF2 ^ (eVar.f(j12) << 21);
                            if (iF3 < 0) {
                                i10 = (-2080896) ^ iF3;
                            } else {
                                j12 = 5 + j;
                                byte bF2 = eVar.f(j13);
                                int i11 = (iF3 ^ (bF2 << 28)) ^ 266354560;
                                if (bF2 < 0) {
                                    j13 = 6 + j;
                                    if (eVar.f(j12) < 0) {
                                        j12 = 7 + j;
                                        if (eVar.f(j13) < 0) {
                                            j13 = 8 + j;
                                            if (eVar.f(j12) < 0) {
                                                long j14 = 9 + j;
                                                if (eVar.f(j13) < 0) {
                                                    long j15 = j + 10;
                                                    if (eVar.f(j14) >= 0) {
                                                        j11 = j15;
                                                        i10 = i11;
                                                    }
                                                } else {
                                                    i10 = i11;
                                                    j11 = j14;
                                                }
                                            }
                                        }
                                    }
                                    i10 = i11;
                                }
                                i10 = i11;
                            }
                            j11 = j13;
                        }
                        j11 = j12;
                    }
                    this.f12352e = j11;
                    return i10;
                }
            }
            return (int) readRawVarint64SlowPath();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawVarint64() throws IOException {
            long j;
            long j10;
            long j11;
            long j12 = this.f12352e;
            if (this.f12351d != j12) {
                long j13 = 1 + j12;
                x0.e eVar = x0.f12606c;
                byte bF = eVar.f(j12);
                if (bF >= 0) {
                    this.f12352e = j13;
                    return bF;
                }
                if (this.f12351d - j13 >= 9) {
                    long j14 = 2 + j12;
                    int iF = (eVar.f(j13) << 7) ^ bF;
                    if (iF < 0) {
                        j = iF ^ (-128);
                    } else {
                        long j15 = 3 + j12;
                        int iF2 = iF ^ (eVar.f(j14) << 14);
                        if (iF2 >= 0) {
                            j = iF2 ^ 16256;
                        } else {
                            long j16 = 4 + j12;
                            int iF3 = iF2 ^ (eVar.f(j15) << 21);
                            if (iF3 < 0) {
                                j = (-2080896) ^ iF3;
                                j14 = j16;
                            } else {
                                j15 = 5 + j12;
                                long jF = ((long) iF3) ^ (((long) eVar.f(j16)) << 28);
                                if (jF >= 0) {
                                    j11 = 266354560;
                                } else {
                                    long j17 = 6 + j12;
                                    long jF2 = jF ^ (((long) eVar.f(j15)) << 35);
                                    if (jF2 < 0) {
                                        j10 = -34093383808L;
                                    } else {
                                        j15 = 7 + j12;
                                        jF = jF2 ^ (((long) eVar.f(j17)) << 42);
                                        if (jF >= 0) {
                                            j11 = 4363953127296L;
                                        } else {
                                            j17 = 8 + j12;
                                            jF2 = jF ^ (((long) eVar.f(j15)) << 49);
                                            if (jF2 < 0) {
                                                j10 = -558586000294016L;
                                            } else {
                                                long j18 = 9 + j12;
                                                long jF3 = (jF2 ^ (((long) eVar.f(j17)) << 56)) ^ 71499008037633920L;
                                                if (jF3 < 0) {
                                                    long j19 = j12 + 10;
                                                    if (eVar.f(j18) >= 0) {
                                                        j14 = j19;
                                                        j = jF3;
                                                    }
                                                } else {
                                                    j = jF3;
                                                    j14 = j18;
                                                }
                                            }
                                        }
                                    }
                                    j = j10 ^ jF2;
                                    j14 = j17;
                                }
                                j = j11 ^ jF;
                            }
                        }
                        j14 = j15;
                    }
                    this.f12352e = j14;
                    return j;
                }
            }
            return readRawVarint64SlowPath();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readRawVarint64SlowPath() throws IOException {
            long j = 0;
            for (int i10 = 0; i10 < 64; i10 += 7) {
                byte rawByte = readRawByte();
                j |= ((long) (rawByte & 127)) << i10;
                if ((rawByte & 128) == 0) {
                    return j;
                }
            }
            throw InvalidProtocolBufferException.malformedVarint();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readSFixed32() throws IOException {
            return readRawLittleEndian32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readSFixed64() throws IOException {
            return readRawLittleEndian64();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readSInt32() throws IOException {
            return CodedInputStream.decodeZigZag32(readRawVarint32());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readSInt64() throws IOException {
            return CodedInputStream.decodeZigZag64(readRawVarint64());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final String readString() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 <= 0 || rawVarint32 > b()) {
                if (rawVarint32 == 0) {
                    return "";
                }
                if (rawVarint32 < 0) {
                    throw InvalidProtocolBufferException.negativeSize();
                }
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            byte[] bArr = new byte[rawVarint32];
            long j = rawVarint32;
            x0.g(this.f12352e, bArr, 0L, j);
            String str = new String(bArr, Internal.UTF_8);
            this.f12352e += j;
            return str;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final String readStringRequireUtf8() throws IOException {
            int rawVarint32 = readRawVarint32();
            if (rawVarint32 > 0 && rawVarint32 <= b()) {
                String strC = y0.c(this.f12348a, (int) (this.f12352e - this.f12350c), rawVarint32);
                this.f12352e += (long) rawVarint32;
                return strC;
            }
            if (rawVarint32 == 0) {
                return "";
            }
            if (rawVarint32 <= 0) {
                throw InvalidProtocolBufferException.negativeSize();
            }
            throw InvalidProtocolBufferException.truncatedMessage();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readTag() throws IOException {
            if (isAtEnd()) {
                this.f12355h = 0;
                return 0;
            }
            int rawVarint32 = readRawVarint32();
            this.f12355h = rawVarint32;
            if (WireFormat.getTagFieldNumber(rawVarint32) != 0) {
                return this.f12355h;
            }
            throw InvalidProtocolBufferException.invalidTag();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final int readUInt32() throws IOException {
            return readRawVarint32();
        }

        @Override // com.google.protobuf.CodedInputStream
        public final long readUInt64() throws IOException {
            return readRawVarint64();
        }

        @Override // com.google.protobuf.CodedInputStream
        @Deprecated
        public final void readUnknownGroup(int i10, MessageLite.Builder builder) throws IOException {
            readGroup(i10, builder, ExtensionRegistryLite.getEmptyRegistry());
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void resetSizeCounter() {
            this.f12353f = this.f12352e;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean skipField(int i10) throws IOException {
            int tagWireType = WireFormat.getTagWireType(i10);
            int i11 = 0;
            if (tagWireType == 0) {
                if (b() < 10) {
                    while (i11 < 10) {
                        if (readRawByte() < 0) {
                            i11++;
                        }
                    }
                    throw InvalidProtocolBufferException.malformedVarint();
                }
                while (i11 < 10) {
                    long j = this.f12352e;
                    this.f12352e = 1 + j;
                    if (x0.f12606c.f(j) < 0) {
                        i11++;
                    }
                }
                throw InvalidProtocolBufferException.malformedVarint();
                return true;
            }
            if (tagWireType == 1) {
                skipRawBytes(8);
                return true;
            }
            if (tagWireType == 2) {
                skipRawBytes(readRawVarint32());
                return true;
            }
            if (tagWireType == 3) {
                skipMessage();
                checkLastTagWas(WireFormat.makeTag(WireFormat.getTagFieldNumber(i10), 4));
                return true;
            }
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            skipRawBytes(4);
            return true;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final boolean skipField(int i10, CodedOutputStream codedOutputStream) throws IOException {
            int tagWireType = WireFormat.getTagWireType(i10);
            if (tagWireType == 0) {
                long rawVarint64 = readRawVarint64();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeUInt64NoTag(rawVarint64);
                return true;
            }
            if (tagWireType == 1) {
                long rawLittleEndian64 = readRawLittleEndian64();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeFixed64NoTag(rawLittleEndian64);
                return true;
            }
            if (tagWireType == 2) {
                ByteString bytes = readBytes();
                codedOutputStream.writeUInt32NoTag(i10);
                codedOutputStream.writeBytesNoTag(bytes);
                return true;
            }
            if (tagWireType == 3) {
                codedOutputStream.writeUInt32NoTag(i10);
                skipMessage(codedOutputStream);
                int iMakeTag = WireFormat.makeTag(WireFormat.getTagFieldNumber(i10), 4);
                checkLastTagWas(iMakeTag);
                codedOutputStream.writeUInt32NoTag(iMakeTag);
                return true;
            }
            if (tagWireType == 4) {
                return false;
            }
            if (tagWireType != 5) {
                throw InvalidProtocolBufferException.invalidWireType();
            }
            int rawLittleEndian32 = readRawLittleEndian32();
            codedOutputStream.writeUInt32NoTag(i10);
            codedOutputStream.writeFixed32NoTag(rawLittleEndian32);
            return true;
        }

        @Override // com.google.protobuf.CodedInputStream
        public final void skipRawBytes(int i10) throws IOException {
            if (i10 >= 0 && i10 <= b()) {
                this.f12352e += (long) i10;
            } else {
                if (i10 >= 0) {
                    throw InvalidProtocolBufferException.truncatedMessage();
                }
                throw InvalidProtocolBufferException.negativeSize();
            }
        }
    }

    private CodedInputStream() {
        this.recursionLimit = defaultRecursionLimit;
        this.sizeLimit = Integer.MAX_VALUE;
        this.shouldDiscardUnknownFields = false;
    }

    public static int decodeZigZag32(int i10) {
        return (-(i10 & 1)) ^ (i10 >>> 1);
    }

    public static long decodeZigZag64(long j) {
        return (-(j & 1)) ^ (j >>> 1);
    }

    public static CodedInputStream newInstance(InputStream inputStream) {
        return newInstance(inputStream, 4096);
    }

    public static CodedInputStream newInstance(InputStream inputStream, int i10) {
        if (i10 > 0) {
            return inputStream == null ? newInstance(Internal.EMPTY_BYTE_ARRAY) : new d(inputStream, i10);
        }
        throw new IllegalArgumentException("bufferSize must be > 0");
    }

    public static CodedInputStream newInstance(Iterable<ByteBuffer> iterable) {
        return !x0.f12607d ? newInstance(new u(iterable)) : newInstance(iterable, false);
    }

    public static CodedInputStream newInstance(Iterable<ByteBuffer> iterable, boolean z10) {
        int i10 = 0;
        int iRemaining = 0;
        for (ByteBuffer byteBuffer : iterable) {
            iRemaining += byteBuffer.remaining();
            i10 = byteBuffer.hasArray() ? i10 | 1 : byteBuffer.isDirect() ? i10 | 2 : i10 | 4;
        }
        return i10 == 2 ? new c(iterable, iRemaining, z10) : newInstance(new u(iterable));
    }

    public static CodedInputStream newInstance(ByteBuffer byteBuffer) {
        return newInstance(byteBuffer, false);
    }

    public static CodedInputStream newInstance(ByteBuffer byteBuffer, boolean z10) {
        if (byteBuffer.hasArray()) {
            return newInstance(byteBuffer.array(), byteBuffer.position() + byteBuffer.arrayOffset(), byteBuffer.remaining(), z10);
        }
        if (byteBuffer.isDirect() && x0.f12607d) {
            return new e(byteBuffer, z10);
        }
        int iRemaining = byteBuffer.remaining();
        byte[] bArr = new byte[iRemaining];
        byteBuffer.duplicate().get(bArr);
        return newInstance(bArr, 0, iRemaining, true);
    }

    public static CodedInputStream newInstance(byte[] bArr) {
        return newInstance(bArr, 0, bArr.length);
    }

    public static CodedInputStream newInstance(byte[] bArr, int i10, int i11) {
        return newInstance(bArr, i10, i11, false);
    }

    public static CodedInputStream newInstance(byte[] bArr, int i10, int i11, boolean z10) {
        b bVar = new b(bArr, i10, i11, z10);
        try {
            bVar.pushLimit(i11);
            return bVar;
        } catch (InvalidProtocolBufferException e10) {
            throw new IllegalArgumentException(e10);
        }
    }

    public static int readRawVarint32(int i10, InputStream inputStream) throws IOException {
        if ((i10 & 128) == 0) {
            return i10;
        }
        int i11 = i10 & 127;
        int i12 = 7;
        while (i12 < 32) {
            int i13 = inputStream.read();
            if (i13 == -1) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            i11 |= (i13 & 127) << i12;
            if ((i13 & 128) == 0) {
                return i11;
            }
            i12 += 7;
        }
        while (i12 < 64) {
            int i14 = inputStream.read();
            if (i14 == -1) {
                throw InvalidProtocolBufferException.truncatedMessage();
            }
            if ((i14 & 128) == 0) {
                return i11;
            }
            i12 += 7;
        }
        throw InvalidProtocolBufferException.malformedVarint();
    }

    public static int readRawVarint32(InputStream inputStream) throws IOException {
        int i10 = inputStream.read();
        if (i10 != -1) {
            return readRawVarint32(i10, inputStream);
        }
        throw InvalidProtocolBufferException.truncatedMessage();
    }

    public abstract void checkLastTagWas(int i10) throws InvalidProtocolBufferException;

    public void checkRecursionLimit() throws InvalidProtocolBufferException {
        if (this.recursionDepth >= this.recursionLimit) {
            throw InvalidProtocolBufferException.recursionLimitExceeded();
        }
    }

    public final void discardUnknownFields() {
        this.shouldDiscardUnknownFields = true;
    }

    public abstract void enableAliasing(boolean z10);

    public abstract int getBytesUntilLimit();

    public abstract int getLastTag();

    public abstract int getTotalBytesRead();

    public abstract boolean isAtEnd() throws IOException;

    public abstract void popLimit(int i10);

    public abstract int pushLimit(int i10) throws InvalidProtocolBufferException;

    public abstract boolean readBool() throws IOException;

    public abstract byte[] readByteArray() throws IOException;

    public abstract ByteBuffer readByteBuffer() throws IOException;

    public abstract ByteString readBytes() throws IOException;

    public abstract double readDouble() throws IOException;

    public abstract int readEnum() throws IOException;

    public abstract int readFixed32() throws IOException;

    public abstract long readFixed64() throws IOException;

    public abstract float readFloat() throws IOException;

    public abstract <T extends MessageLite> T readGroup(int i10, Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException;

    public abstract void readGroup(int i10, MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException;

    public abstract int readInt32() throws IOException;

    public abstract long readInt64() throws IOException;

    public abstract <T extends MessageLite> T readMessage(Parser<T> parser, ExtensionRegistryLite extensionRegistryLite) throws IOException;

    public abstract void readMessage(MessageLite.Builder builder, ExtensionRegistryLite extensionRegistryLite) throws IOException;

    public abstract byte readRawByte() throws IOException;

    public abstract byte[] readRawBytes(int i10) throws IOException;

    public abstract int readRawLittleEndian32() throws IOException;

    public abstract long readRawLittleEndian64() throws IOException;

    public abstract int readRawVarint32() throws IOException;

    public abstract long readRawVarint64() throws IOException;

    public abstract long readRawVarint64SlowPath() throws IOException;

    public abstract int readSFixed32() throws IOException;

    public abstract long readSFixed64() throws IOException;

    public abstract int readSInt32() throws IOException;

    public abstract long readSInt64() throws IOException;

    public abstract String readString() throws IOException;

    public abstract String readStringRequireUtf8() throws IOException;

    public abstract int readTag() throws IOException;

    public abstract int readUInt32() throws IOException;

    public abstract long readUInt64() throws IOException;

    @Deprecated
    public abstract void readUnknownGroup(int i10, MessageLite.Builder builder) throws IOException;

    public abstract void resetSizeCounter();

    public final int setRecursionLimit(int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "Recursion limit cannot be negative: "));
        }
        int i11 = this.recursionLimit;
        this.recursionLimit = i10;
        return i11;
    }

    public final int setSizeLimit(int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "Size limit cannot be negative: "));
        }
        int i11 = this.sizeLimit;
        this.sizeLimit = i10;
        return i11;
    }

    public final boolean shouldDiscardUnknownFields() {
        return this.shouldDiscardUnknownFields;
    }

    public abstract boolean skipField(int i10) throws IOException;

    @Deprecated
    public abstract boolean skipField(int i10, CodedOutputStream codedOutputStream) throws IOException;

    public void skipMessage() throws IOException {
        boolean zSkipField;
        do {
            int tag = readTag();
            if (tag == 0) {
                return;
            }
            checkRecursionLimit();
            this.recursionDepth++;
            zSkipField = skipField(tag);
            this.recursionDepth--;
        } while (zSkipField);
    }

    public void skipMessage(CodedOutputStream codedOutputStream) throws IOException {
        boolean zSkipField;
        do {
            int tag = readTag();
            if (tag == 0) {
                return;
            }
            checkRecursionLimit();
            this.recursionDepth++;
            zSkipField = skipField(tag, codedOutputStream);
            this.recursionDepth--;
        } while (zSkipField);
    }

    public abstract void skipRawBytes(int i10) throws IOException;

    public final void unsetDiscardUnknownFields() {
        this.shouldDiscardUnknownFields = false;
    }
}
