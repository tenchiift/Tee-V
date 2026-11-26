package com.ctc.wstx.evt;

import java.net.URL;
import javax.xml.stream.Location;
import org.codehaus.stax2.ri.evt.NotationDeclarationEventImpl;

/* JADX INFO: loaded from: classes.dex */
public class WNotationDeclaration extends NotationDeclarationEventImpl {
    final URL _baseURL;

    public WNotationDeclaration(Location location, String str, String str2, String str3, URL url) {
        super(location, str, str2, str3);
        this._baseURL = url;
    }

    @Override // org.codehaus.stax2.ri.evt.NotationDeclarationEventImpl, org.codehaus.stax2.evt.NotationDeclaration2
    public String getBaseURI() {
        URL url = this._baseURL;
        return url == null ? super.getBaseURI() : url.toExternalForm();
    }
}
