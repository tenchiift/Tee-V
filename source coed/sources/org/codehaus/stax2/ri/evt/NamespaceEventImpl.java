package org.codehaus.stax2.ri.evt;

import javax.xml.stream.Location;
import javax.xml.stream.events.Namespace;

/* JADX INFO: loaded from: classes.dex */
public class NamespaceEventImpl extends AttributeEventImpl implements Namespace {
    final String mPrefix;
    final String mURI;

    public NamespaceEventImpl(Location location, String str) {
        super(location, "xmlns", "http://www.w3.org/2000/xmlns/", null, str, true);
        this.mPrefix = "";
        this.mURI = str;
    }

    public NamespaceEventImpl(Location location, String str, String str2) {
        super(location, str, "http://www.w3.org/2000/xmlns/", "xmlns", str2, true);
        this.mPrefix = str;
        this.mURI = str2;
    }

    public static NamespaceEventImpl constructDefaultNamespace(Location location, String str) {
        return new NamespaceEventImpl(location, str);
    }

    public static NamespaceEventImpl constructNamespace(Location location, String str, String str2) {
        return (str == null || str.length() == 0) ? new NamespaceEventImpl(location, str2) : new NamespaceEventImpl(location, str, str2);
    }

    @Override // org.codehaus.stax2.ri.evt.AttributeEventImpl, org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public int getEventType() {
        return 13;
    }

    @Override // javax.xml.stream.events.Namespace
    public String getNamespaceURI() {
        return this.mURI;
    }

    @Override // javax.xml.stream.events.Namespace
    public String getPrefix() {
        return this.mPrefix;
    }

    @Override // javax.xml.stream.events.Namespace
    public boolean isDefaultNamespaceDeclaration() {
        return this.mPrefix.length() == 0;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public boolean isNamespace() {
        return true;
    }
}
