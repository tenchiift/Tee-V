package com.ctc.wstx.dtd;

import com.ctc.wstx.cfg.ErrorConsts;
import java.text.MessageFormat;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.XMLValidationProblem;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public final class DefaultAttrValue {
    public static final int DEF_DEFAULT = 1;
    public static final int DEF_FIXED = 4;
    public static final int DEF_IMPLIED = 2;
    public static final int DEF_REQUIRED = 3;
    static final DefaultAttrValue sImplied = new DefaultAttrValue(2);
    static final DefaultAttrValue sRequired = new DefaultAttrValue(3);
    final int mDefValueType;
    private String mValue = null;
    private UndeclaredEntity mUndeclaredEntity = null;

    public static final class UndeclaredEntity {
        final boolean mIsPe;
        final Location mLocation;
        final String mName;

        public UndeclaredEntity(String str, Location location, boolean z10) {
            this.mName = str;
            this.mIsPe = z10;
            this.mLocation = location;
        }

        public void reportUndeclared(ValidationContext validationContext, XMLValidator xMLValidator) throws XMLStreamException {
            XMLValidationProblem xMLValidationProblem = new XMLValidationProblem(this.mLocation, MessageFormat.format(ErrorConsts.ERR_DTD_UNDECLARED_ENTITY, this.mIsPe ? "parsed" : "general", this.mName), 3);
            xMLValidationProblem.setReporter(xMLValidator);
            validationContext.reportProblem(xMLValidationProblem);
        }
    }

    private DefaultAttrValue(int i10) {
        this.mDefValueType = i10;
    }

    private void addUndeclaredEntity(String str, Location location, boolean z10) {
        if (this.mUndeclaredEntity == null) {
            this.mUndeclaredEntity = new UndeclaredEntity(str, location, z10);
        }
    }

    public static DefaultAttrValue constructFixed() {
        return new DefaultAttrValue(4);
    }

    public static DefaultAttrValue constructImplied() {
        return sImplied;
    }

    public static DefaultAttrValue constructOptional() {
        return new DefaultAttrValue(1);
    }

    public static DefaultAttrValue constructRequired() {
        return sRequired;
    }

    public void addUndeclaredGE(String str, Location location) {
        addUndeclaredEntity(str, location, false);
    }

    public void addUndeclaredPE(String str, Location location) {
        addUndeclaredEntity(str, location, true);
    }

    public String getValue() {
        return this.mValue;
    }

    public String getValueIfOk() {
        if (this.mUndeclaredEntity == null) {
            return this.mValue;
        }
        return null;
    }

    public boolean hasDefaultValue() {
        int i10 = this.mDefValueType;
        return i10 == 1 || i10 == 4;
    }

    public boolean hasUndeclaredEntities() {
        return this.mUndeclaredEntity != null;
    }

    public boolean isFixed() {
        return this.mDefValueType == 4;
    }

    public boolean isRequired() {
        return this == sRequired;
    }

    public boolean isSpecial() {
        return this != sImplied;
    }

    public void reportUndeclared(ValidationContext validationContext, XMLValidator xMLValidator) throws XMLStreamException {
        this.mUndeclaredEntity.reportUndeclared(validationContext, xMLValidator);
    }

    public void setValue(String str) {
        this.mValue = str;
    }
}
