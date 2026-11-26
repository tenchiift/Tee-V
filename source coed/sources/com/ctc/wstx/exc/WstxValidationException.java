package com.ctc.wstx.exc;

import com.ctc.wstx.util.StringUtil;
import javax.xml.stream.Location;
import org.codehaus.stax2.validation.XMLValidationException;
import org.codehaus.stax2.validation.XMLValidationProblem;

/* JADX INFO: loaded from: classes.dex */
public class WstxValidationException extends XMLValidationException {
    public WstxValidationException(XMLValidationProblem xMLValidationProblem, String str) {
        super(xMLValidationProblem, str);
    }

    public WstxValidationException(XMLValidationProblem xMLValidationProblem, String str, Location location) {
        super(xMLValidationProblem, str, location);
    }

    public static WstxValidationException create(XMLValidationProblem xMLValidationProblem) {
        Location location = xMLValidationProblem.getLocation();
        return location == null ? new WstxValidationException(xMLValidationProblem, xMLValidationProblem.getMessage()) : new WstxValidationException(xMLValidationProblem, xMLValidationProblem.getMessage(), location);
    }

    public String getLocationDesc() {
        Location location = getLocation();
        if (location == null) {
            return null;
        }
        return location.toString();
    }

    @Override // java.lang.Throwable
    public String getMessage() {
        String locationDesc = getLocationDesc();
        if (locationDesc == null) {
            return super.getMessage();
        }
        String message = getValidationProblem().getMessage();
        StringBuilder sb2 = new StringBuilder(locationDesc.length() + message.length() + 20);
        sb2.append(message);
        StringUtil.appendLF(sb2);
        sb2.append(" at ");
        sb2.append(locationDesc);
        return sb2.toString();
    }

    @Override // java.lang.Throwable
    public String toString() {
        return getClass().getName() + ": " + getMessage();
    }
}
