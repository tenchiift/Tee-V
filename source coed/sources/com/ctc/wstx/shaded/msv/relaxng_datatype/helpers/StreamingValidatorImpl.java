package com.ctc.wstx.shaded.msv.relaxng_datatype.helpers;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeStreamingValidator;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public final class StreamingValidatorImpl implements DatatypeStreamingValidator {
    private final Datatype baseType;
    private final StringBuffer buffer = new StringBuffer();
    private final ValidationContext context;

    public StreamingValidatorImpl(Datatype datatype, ValidationContext validationContext) {
        this.baseType = datatype;
        this.context = validationContext;
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeStreamingValidator
    public void addCharacters(char[] cArr, int i10, int i11) {
        this.buffer.append(cArr, i10, i11);
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeStreamingValidator
    public void checkValid() throws DatatypeException {
        this.baseType.checkValid(this.buffer.toString(), this.context);
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeStreamingValidator
    public boolean isValid() {
        return this.baseType.isValid(this.buffer.toString(), this.context);
    }
}
