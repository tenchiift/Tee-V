package org.codehaus.stax2.ri;

import javax.xml.stream.Location;
import org.codehaus.stax2.XMLStreamLocation2;

/* JADX INFO: loaded from: classes.dex */
public class Stax2LocationAdapter implements XMLStreamLocation2 {
    protected final Location mParentLocation;
    protected final Location mWrappedLocation;

    public Stax2LocationAdapter(Location location) {
        this(location, null);
    }

    public Stax2LocationAdapter(Location location, Location location2) {
        this.mWrappedLocation = location;
        this.mParentLocation = location2;
    }

    @Override // javax.xml.stream.Location
    public int getCharacterOffset() {
        return this.mWrappedLocation.getCharacterOffset();
    }

    @Override // javax.xml.stream.Location
    public int getColumnNumber() {
        return this.mWrappedLocation.getColumnNumber();
    }

    @Override // org.codehaus.stax2.XMLStreamLocation2
    public XMLStreamLocation2 getContext() {
        Location location = this.mParentLocation;
        if (location == null) {
            return null;
        }
        return location instanceof XMLStreamLocation2 ? (XMLStreamLocation2) location : new Stax2LocationAdapter(location);
    }

    @Override // javax.xml.stream.Location
    public int getLineNumber() {
        return this.mWrappedLocation.getLineNumber();
    }

    @Override // javax.xml.stream.Location
    public String getPublicId() {
        return this.mWrappedLocation.getPublicId();
    }

    @Override // javax.xml.stream.Location
    public String getSystemId() {
        return this.mWrappedLocation.getSystemId();
    }
}
