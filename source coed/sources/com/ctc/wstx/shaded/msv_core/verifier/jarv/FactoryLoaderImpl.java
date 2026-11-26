package com.ctc.wstx.shaded.msv_core.verifier.jarv;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFactory;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFactoryLoader;
import com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader;
import com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader;
import com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader;
import com.ctc.wstx.shaded.msv_core.relaxns.reader.RELAXNSReader;
import org.codehaus.stax2.validation.XMLValidationSchema;

/* JADX INFO: loaded from: classes.dex */
public class FactoryLoaderImpl implements VerifierFactoryLoader {
    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFactoryLoader
    public VerifierFactory createFactory(String str) {
        if (str.equals(RELAXNGReader.RELAXNGNamespace)) {
            return new RELAXNGFactoryImpl();
        }
        if (str.equals(RELAXReader.RELAXCoreNamespace)) {
            return new RELAXCoreFactoryImpl();
        }
        if (str.equals("http://www.thaiopensource.com/trex")) {
            return new TREXFactoryImpl();
        }
        if (str.equals("http://www.w3.org/2001/XMLSchema") || str.equals(XMLSchemaReader.XMLSchemaNamespace_old)) {
            return new XSFactoryImpl();
        }
        if (str.equals(RELAXNSReader.RELAXNamespaceNamespace)) {
            return new TheFactoryImpl();
        }
        if (str.equals(XMLValidationSchema.SCHEMA_ID_DTD)) {
            return new DTDFactoryImpl();
        }
        if (str.equals("relax")) {
            return new TheFactoryImpl();
        }
        if (str.toUpperCase().equals("DTD")) {
            return new DTDFactoryImpl();
        }
        return null;
    }
}
