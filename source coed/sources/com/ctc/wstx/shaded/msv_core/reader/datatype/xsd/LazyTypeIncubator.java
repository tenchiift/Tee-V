package com.ctc.wstx.shaded.msv_core.reader.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.TypeIncubator;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class LazyTypeIncubator implements XSTypeIncubator {
    private final XSDatatypeExp baseType;
    private final List<Facet> facets = new LinkedList();
    private final GrammarReader reader;

    public class Facet {
        ValidationContext context;
        boolean fixed;
        String name;
        String value;

        public Facet(String str, String str2, boolean z10, ValidationContext validationContext) {
            this.name = str;
            this.value = str2;
            this.fixed = z10;
            this.context = validationContext;
        }
    }

    public LazyTypeIncubator(XSDatatypeExp xSDatatypeExp, GrammarReader grammarReader) {
        this.baseType = xSDatatypeExp;
        this.reader = grammarReader;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeIncubator
    public void addFacet(String str, String str2, boolean z10, ValidationContext validationContext) {
        this.facets.add(new Facet(str, str2, z10, validationContext));
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeIncubator
    public XSDatatypeExp derive(final String str, final String str2) throws DatatypeException {
        final int size = this.facets.size();
        return size == 0 ? this.baseType : new XSDatatypeExp(str, str2, this.reader, new XSDatatypeExp.Renderer() { // from class: com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.LazyTypeIncubator.1
            @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp.Renderer
            public XSDatatype render(XSDatatypeExp.RenderingContext renderingContext) throws DatatypeException {
                TypeIncubator typeIncubator = new TypeIncubator(LazyTypeIncubator.this.baseType.getType(renderingContext));
                Iterator it = LazyTypeIncubator.this.facets.iterator();
                for (int i10 = 0; i10 < size; i10++) {
                    Facet facet = (Facet) it.next();
                    typeIncubator.addFacet(facet.name, facet.value, facet.fixed, facet.context);
                }
                return typeIncubator.derive(str, str2);
            }
        });
    }
}
