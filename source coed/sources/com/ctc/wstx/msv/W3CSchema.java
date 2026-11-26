package com.ctc.wstx.msv;

import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaGrammar;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema.XSREDocDecl;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public class W3CSchema implements XMLValidationSchema {
    protected final XMLSchemaGrammar mGrammar;

    public W3CSchema(XMLSchemaGrammar xMLSchemaGrammar) {
        this.mGrammar = xMLSchemaGrammar;
    }

    @Override // org.codehaus.stax2.validation.XMLValidationSchema
    public XMLValidator createValidator(ValidationContext validationContext) throws XMLStreamException {
        return new GenericMsvValidator(this, validationContext, new XSREDocDecl(this.mGrammar));
    }

    @Override // org.codehaus.stax2.validation.XMLValidationSchema
    public String getSchemaType() {
        return "http://www.w3.org/2001/XMLSchema";
    }
}
