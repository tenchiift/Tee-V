package com.ctc.wstx.util;

/* JADX INFO: loaded from: classes.dex */
public final class TextBuilder {
    private static final int MAX_LEN = 120;
    private static final int MIN_LEN = 60;
    private char[] mBuffer;
    private int mBufferLen;
    private String mResultString;

    public TextBuilder(int i10) {
        int i11 = i10 << 4;
        if (i11 < 60) {
            i11 = 60;
        } else if (i11 > 120) {
            i11 = 120;
        }
        this.mBuffer = new char[i11];
    }

    private void resize(int i10) {
        char[] cArr = this.mBuffer;
        int length = cArr.length;
        int i11 = length >> 1;
        int i12 = this.mBufferLen;
        int i13 = i10 - (length - i12);
        if (i11 < i13) {
            i11 = i13;
        }
        char[] cArr2 = new char[length + i11];
        this.mBuffer = cArr2;
        System.arraycopy(cArr, 0, cArr2, 0, i12);
    }

    public void append(char c10) {
        if (this.mBuffer.length == this.mBufferLen) {
            resize(1);
        }
        char[] cArr = this.mBuffer;
        int i10 = this.mBufferLen;
        this.mBufferLen = i10 + 1;
        cArr[i10] = c10;
    }

    public void append(char[] cArr, int i10, int i11) {
        if (i11 > this.mBuffer.length - this.mBufferLen) {
            resize(i11);
        }
        System.arraycopy(cArr, i10, this.mBuffer, this.mBufferLen, i11);
        this.mBufferLen += i11;
    }

    public char[] bufferFull(int i10) {
        this.mBufferLen = this.mBuffer.length;
        resize(i10);
        return this.mBuffer;
    }

    public String getAllValues() {
        if (this.mResultString == null) {
            this.mResultString = new String(this.mBuffer, 0, this.mBufferLen);
        }
        return this.mResultString;
    }

    public char[] getCharBuffer() {
        return this.mBuffer;
    }

    public int getCharSize() {
        return this.mBufferLen;
    }

    public boolean isEmpty() {
        return this.mBufferLen == 0;
    }

    public void reset() {
        this.mBufferLen = 0;
        this.mResultString = null;
    }

    public void setBufferSize(int i10) {
        this.mBufferLen = i10;
    }

    public String toString() {
        return new String(this.mBuffer, 0, this.mBufferLen);
    }
}
