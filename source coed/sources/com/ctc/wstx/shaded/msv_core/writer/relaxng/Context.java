package com.ctc.wstx.shaded.msv_core.writer.relaxng;

import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.writer.XMLWriter;

/* JADX INFO: loaded from: classes.dex */
public interface Context {
    String getTargetNamespace();

    XMLWriter getWriter();

    void writeNameClass(NameClass nameClass);
}
