package com.ctc.wstx.shaded.msv_core.verifier;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierHandler;
import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import org.xml.sax.ErrorHandler;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public interface IVerifier extends VerifierHandler {
    Object getCurrentElementType();

    ErrorHandler getErrorHandler();

    Datatype[] getLastCharacterType();

    Locator getLocator();

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierHandler
    boolean isValid();

    void setErrorHandler(ErrorHandler errorHandler);

    void setPanicMode(boolean z10);
}
