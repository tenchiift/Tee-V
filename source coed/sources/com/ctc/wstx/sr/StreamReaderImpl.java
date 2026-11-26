package com.ctc.wstx.sr;

import com.ctc.wstx.ent.EntityDecl;
import javax.xml.stream.Location;
import org.codehaus.stax2.XMLStreamReader2;

/* JADX INFO: loaded from: classes.dex */
public interface StreamReaderImpl extends XMLStreamReader2 {
    AttributeCollector getAttributeCollector();

    EntityDecl getCurrentEntityDecl();

    InputElementStack getInputElementStack();

    boolean isNamespaceAware();

    Object withStartElement(ElemCallback elemCallback, Location location);
}
