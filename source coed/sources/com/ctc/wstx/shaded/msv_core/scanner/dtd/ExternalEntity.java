package com.ctc.wstx.shaded.msv_core.scanner.dtd;

import java.io.IOException;
import java.net.URL;
import org.xml.sax.EntityResolver;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
class ExternalEntity extends EntityDecl {
    String notation;
    String publicId;
    String systemId;

    public ExternalEntity(InputEntity inputEntity) {
    }

    public InputSource getInputSource(EntityResolver entityResolver) throws SAXException, IOException {
        InputSource inputSourceResolveEntity = entityResolver.resolveEntity(this.publicId, this.systemId);
        return inputSourceResolveEntity == null ? Resolver.createInputSource(new URL(this.systemId), false) : inputSourceResolveEntity;
    }
}
