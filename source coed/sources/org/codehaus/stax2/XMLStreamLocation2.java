package org.codehaus.stax2;

import javax.xml.stream.Location;

/* JADX INFO: loaded from: classes.dex */
public interface XMLStreamLocation2 extends Location {
    public static final XMLStreamLocation2 NOT_AVAILABLE = new XMLStreamLocation2() { // from class: org.codehaus.stax2.XMLStreamLocation2.1
        @Override // javax.xml.stream.Location
        public int getCharacterOffset() {
            return -1;
        }

        @Override // javax.xml.stream.Location
        public int getColumnNumber() {
            return -1;
        }

        @Override // org.codehaus.stax2.XMLStreamLocation2
        public XMLStreamLocation2 getContext() {
            return null;
        }

        @Override // javax.xml.stream.Location
        public int getLineNumber() {
            return -1;
        }

        @Override // javax.xml.stream.Location
        public String getPublicId() {
            return null;
        }

        @Override // javax.xml.stream.Location
        public String getSystemId() {
            return null;
        }
    };

    XMLStreamLocation2 getContext();
}
