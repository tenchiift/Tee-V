package com.ctc.wstx.evt;

import javax.xml.stream.Location;
import javax.xml.stream.events.EntityDeclaration;
import javax.xml.stream.events.EntityReference;
import org.codehaus.stax2.ri.evt.EntityReferenceEventImpl;

/* JADX INFO: loaded from: classes.dex */
public class WEntityReference extends EntityReferenceEventImpl implements EntityReference {
    final String mName;

    public WEntityReference(Location location, String str) {
        super(location, (EntityDeclaration) null);
        this.mName = str;
    }

    public WEntityReference(Location location, EntityDeclaration entityDeclaration) {
        super(location, entityDeclaration);
        this.mName = null;
    }

    @Override // org.codehaus.stax2.ri.evt.EntityReferenceEventImpl, javax.xml.stream.events.EntityReference
    public String getName() {
        String str = this.mName;
        return str != null ? str : super.getName();
    }
}
