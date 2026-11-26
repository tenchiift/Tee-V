package com.ctc.wstx.sw;

import java.io.IOException;
import java.io.Writer;

/* JADX INFO: loaded from: classes.dex */
public abstract class XmlWriterWrapper extends Writer {
    private char[] mBuffer = null;
    protected final XmlWriter mWriter;

    public static final class RawWrapper extends XmlWriterWrapper {
        public RawWrapper(XmlWriter xmlWriter) {
            super(xmlWriter);
        }

        @Override // com.ctc.wstx.sw.XmlWriterWrapper, java.io.Writer
        public final void write(String str) throws IOException {
            this.mWriter.writeRaw(str, 0, str.length());
        }

        @Override // com.ctc.wstx.sw.XmlWriterWrapper, java.io.Writer
        public void write(String str, int i10, int i11) throws IOException {
            this.mWriter.writeRaw(str, i10, i11);
        }

        @Override // com.ctc.wstx.sw.XmlWriterWrapper, java.io.Writer
        public void write(char[] cArr, int i10, int i11) throws IOException {
            this.mWriter.writeRaw(cArr, i10, i11);
        }
    }

    public static class TextWrapper extends XmlWriterWrapper {
        public TextWrapper(XmlWriter xmlWriter) {
            super(xmlWriter);
        }

        @Override // com.ctc.wstx.sw.XmlWriterWrapper, java.io.Writer
        public void write(String str) throws IOException {
            this.mWriter.writeCharacters(str);
        }

        @Override // com.ctc.wstx.sw.XmlWriterWrapper, java.io.Writer
        public void write(String str, int i10, int i11) throws IOException {
            this.mWriter.writeCharacters(str.substring(i10, i11 + i10));
        }

        @Override // com.ctc.wstx.sw.XmlWriterWrapper, java.io.Writer
        public void write(char[] cArr, int i10, int i11) throws IOException {
            this.mWriter.writeCharacters(cArr, i10, i11);
        }
    }

    public XmlWriterWrapper(XmlWriter xmlWriter) {
        this.mWriter = xmlWriter;
    }

    public static XmlWriterWrapper wrapWriteCharacters(XmlWriter xmlWriter) {
        return new TextWrapper(xmlWriter);
    }

    public static XmlWriterWrapper wrapWriteRaw(XmlWriter xmlWriter) {
        return new RawWrapper(xmlWriter);
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.mWriter.close(false);
    }

    @Override // java.io.Writer, java.io.Flushable
    public final void flush() throws IOException {
        this.mWriter.flush();
    }

    @Override // java.io.Writer
    public final void write(int i10) throws IOException {
        if (this.mBuffer == null) {
            this.mBuffer = new char[1];
        }
        char[] cArr = this.mBuffer;
        cArr[0] = (char) i10;
        write(cArr, 0, 1);
    }

    @Override // java.io.Writer
    public abstract void write(String str) throws IOException;

    @Override // java.io.Writer
    public abstract void write(String str, int i10, int i11) throws IOException;

    @Override // java.io.Writer
    public final void write(char[] cArr) throws IOException {
        write(cArr, 0, cArr.length);
    }

    @Override // java.io.Writer
    public abstract void write(char[] cArr, int i10, int i11) throws IOException;
}
