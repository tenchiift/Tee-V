package com.ctc.wstx.io;

import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.util.TextBuffer;
import java.io.IOException;
import java.io.Reader;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class BranchingReaderSource extends ReaderSource {
    TextBuffer mBranchBuffer;
    int mBranchStartOffset;
    boolean mConvertLFs;
    boolean mGotCR;

    public BranchingReaderSource(ReaderConfig readerConfig, String str, SystemId systemId, Reader reader, boolean z10) {
        super(readerConfig, null, null, str, systemId, reader, z10);
        this.mBranchBuffer = null;
        this.mBranchStartOffset = 0;
        this.mConvertLFs = false;
        this.mGotCR = false;
    }

    private void appendBranched(int i10, int i11) {
        if (!this.mConvertLFs) {
            this.mBranchBuffer.append(this.mBuffer, i10, i11 - i10);
            return;
        }
        char[] cArr = this.mBuffer;
        char[] currentSegment = this.mBranchBuffer.getCurrentSegment();
        int currentSegmentSize = this.mBranchBuffer.getCurrentSegmentSize();
        if (this.mGotCR && cArr[i10] == '\n') {
            i10++;
        }
        while (i10 < i11) {
            int i12 = i10 + 1;
            char c10 = cArr[i10];
            if (c10 == '\r') {
                if (i12 >= i11) {
                    this.mGotCR = true;
                } else if (cArr[i12] == '\n') {
                    i12 = i10 + 2;
                }
                c10 = '\n';
            }
            i10 = i12;
            int i13 = currentSegmentSize + 1;
            currentSegment[currentSegmentSize] = c10;
            if (i13 >= currentSegment.length) {
                currentSegment = this.mBranchBuffer.finishCurrentSegment();
                currentSegmentSize = 0;
            } else {
                currentSegmentSize = i13;
            }
        }
        this.mBranchBuffer.setCurrentLength(currentSegmentSize);
    }

    public void endBranch(int i10) {
        if (this.mBranchBuffer != null) {
            int i11 = this.mBranchStartOffset;
            if (i10 > i11) {
                appendBranched(i11, i10);
            }
            this.mBranchBuffer = null;
        }
    }

    @Override // com.ctc.wstx.io.ReaderSource, com.ctc.wstx.io.BaseInputSource, com.ctc.wstx.io.WstxInputSource
    public int readInto(WstxInputData wstxInputData) throws XMLStreamException, IOException {
        if (this.mBranchBuffer != null) {
            int i10 = this.mInputLast;
            int i11 = this.mBranchStartOffset;
            if (i10 > i11) {
                appendBranched(i11, i10);
            }
            this.mBranchStartOffset = 0;
        }
        return super.readInto(wstxInputData);
    }

    @Override // com.ctc.wstx.io.ReaderSource, com.ctc.wstx.io.BaseInputSource, com.ctc.wstx.io.WstxInputSource
    public boolean readMore(WstxInputData wstxInputData, int i10) throws XMLStreamException, IOException {
        if (this.mBranchBuffer != null) {
            int i11 = wstxInputData.mInputPtr;
            if (this.mInputLast - i11 > 0) {
                int i12 = this.mBranchStartOffset;
                if (i11 > i12) {
                    appendBranched(i12, i11);
                }
                this.mBranchStartOffset = 0;
            }
        }
        return super.readMore(wstxInputData, i10);
    }

    public void startBranch(TextBuffer textBuffer, int i10, boolean z10) {
        this.mBranchBuffer = textBuffer;
        this.mBranchStartOffset = i10;
        this.mConvertLFs = z10;
        this.mGotCR = false;
    }
}
