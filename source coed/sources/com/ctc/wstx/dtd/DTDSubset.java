package com.ctc.wstx.dtd;

import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.PrefixedName;
import java.util.HashMap;
import java.util.List;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.NotationDeclaration;
import org.codehaus.stax2.validation.DTDValidationSchema;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public abstract class DTDSubset implements DTDValidationSchema {
    public abstract DTDSubset combineWithExternalSubset(InputProblemReporter inputProblemReporter, DTDSubset dTDSubset) throws XMLStreamException;

    @Override // org.codehaus.stax2.validation.XMLValidationSchema
    public abstract XMLValidator createValidator(ValidationContext validationContext) throws XMLStreamException;

    public abstract HashMap<PrefixedName, DTDElement> getElementMap();

    @Override // org.codehaus.stax2.validation.DTDValidationSchema
    public abstract int getEntityCount();

    public abstract List<EntityDecl> getGeneralEntityList();

    public abstract HashMap<String, EntityDecl> getGeneralEntityMap();

    @Override // org.codehaus.stax2.validation.DTDValidationSchema
    public abstract int getNotationCount();

    public abstract List<NotationDeclaration> getNotationList();

    public abstract HashMap<String, NotationDeclaration> getNotationMap();

    public abstract HashMap<String, EntityDecl> getParameterEntityMap();

    @Override // org.codehaus.stax2.validation.XMLValidationSchema
    public String getSchemaType() {
        return XMLValidationSchema.SCHEMA_ID_DTD;
    }

    public abstract boolean isCachable();

    public abstract boolean isReusableWith(DTDSubset dTDSubset);
}
