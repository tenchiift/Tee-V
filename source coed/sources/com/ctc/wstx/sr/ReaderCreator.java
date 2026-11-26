package com.ctc.wstx.sr;

import com.ctc.wstx.dtd.DTDId;
import com.ctc.wstx.dtd.DTDSubset;
import com.ctc.wstx.util.SymbolTable;

/* JADX INFO: loaded from: classes.dex */
public interface ReaderCreator {
    void addCachedDTD(DTDId dTDId, DTDSubset dTDSubset);

    DTDSubset findCachedDTD(DTDId dTDId);

    void updateSymbolTable(SymbolTable symbolTable);
}
