package com.ctc.wstx.shaded.msv_core.reader.trex.ng;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibrary;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibraryFactory;
import com.ctc.wstx.shaded.msv.relaxng_datatype.helpers.DatatypeLibraryLoader;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.ngimpl.DataTypeLibraryImpl;
import com.ctc.wstx.shaded.msv_core.grammar.relaxng.datatype.BuiltinDatatypeLibrary;
import com.ctc.wstx.shaded.msv_core.grammar.relaxng.datatype.CompatibilityDatatypeLibrary;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDVocabulary;

/* JADX INFO: loaded from: classes.dex */
class DefaultDatatypeLibraryFactory implements DatatypeLibraryFactory {
    private DatatypeLibrary compatibilityLib;
    private final DatatypeLibraryFactory loader = new DatatypeLibraryLoader();
    private DatatypeLibrary xsdlib;

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibraryFactory
    public DatatypeLibrary createDatatypeLibrary(String str) {
        DatatypeLibrary datatypeLibraryCreateDatatypeLibrary = this.loader.createDatatypeLibrary(str);
        if (datatypeLibraryCreateDatatypeLibrary != null) {
            return datatypeLibraryCreateDatatypeLibrary;
        }
        if (str.equals("")) {
            return BuiltinDatatypeLibrary.theInstance;
        }
        if (str.equals(XSDVocabulary.XMLSchemaNamespace) || str.equals("http://www.w3.org/2001/XMLSchema")) {
            if (this.xsdlib == null) {
                this.xsdlib = new DataTypeLibraryImpl();
            }
            return this.xsdlib;
        }
        if (!str.equals(CompatibilityDatatypeLibrary.namespaceURI)) {
            return null;
        }
        if (this.compatibilityLib == null) {
            this.compatibilityLib = new CompatibilityDatatypeLibrary();
        }
        return this.compatibilityLib;
    }
}
