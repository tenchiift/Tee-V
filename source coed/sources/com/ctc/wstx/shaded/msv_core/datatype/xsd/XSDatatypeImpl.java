package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeStreamingValidator;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv.relaxng_datatype.helpers.StreamingValidatorImpl;
import java.text.MessageFormat;
import java.util.ResourceBundle;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public abstract class XSDatatypeImpl implements XSDatatype {
    public static final String ERR_DUPLICATE_FACET = "BadTypeException.DuplicateFacet";
    public static final String ERR_EMPTY_UNION = "BadTypeException.EmptyUnion";
    public static final String ERR_ENUMERATION = "DataTypeErrorDiagnosis.Enumeration";
    public static final String ERR_ENUMERATION_WITH_ARG = "DataTypeErrorDiagnosis.Enumeration.Arg";
    public static final String ERR_FACET_MUST_BE_NON_NEGATIVE_INTEGER = "BadTypeException.FacetMustBeNonNegativeInteger";
    public static final String ERR_FACET_MUST_BE_POSITIVE_INTEGER = "BadTypeException.FacetMustBePositiveInteger";
    public static final String ERR_INAPPROPRIATE_FOR_TYPE = "DataTypeErrorDiagnosis.InappropriateForType";
    public static final String ERR_INCONSISTENT_FACETS_1 = "InconsistentFacets.1";
    public static final String ERR_INCONSISTENT_FACETS_2 = "InconsistentFacets.2";
    public static final String ERR_INVALID_BASE_TYPE = "BadTypeException.InvalidBaseType";
    public static final String ERR_INVALID_ITEMTYPE = "BadTypeException.InvalidItemType";
    public static final String ERR_INVALID_MEMBER_TYPE = "BadTypeException.InvalidMemberType";
    public static final String ERR_INVALID_VALUE_FOR_THIS_TYPE = "EnumerationFacet.InvalidValueForThisType";
    public static final String ERR_INVALID_WHITESPACE_VALUE = "WhiteSpaceProcessor.InvalidWhiteSpaceValue";
    public static final String ERR_LENGTH = "DataTypeErrorDiagnosis.Length";
    public static final String ERR_LOOSENED_FACET = "LoosenedFacet";
    public static final String ERR_MAXLENGTH = "DataTypeErrorDiagnosis.MaxLength";
    public static final String ERR_MINLENGTH = "DataTypeErrorDiagnosis.MinLength";
    public static final String ERR_NOT_APPLICABLE_FACET = "BadTypeException.NotApplicableFacet";
    public static final String ERR_OUT_OF_RANGE = "DataTypeErrorDiagnosis.OutOfRange";
    public static final String ERR_OVERRIDING_FIXED_FACET = "BadTypeException.OverridingFixedFacet";
    public static final String ERR_PARSE_ERROR = "PatternFacet.ParseError";
    public static final String ERR_PATTERN_1 = "DataTypeErrorDiagnosis.Pattern.1";
    public static final String ERR_PATTERN_MANY = "DataTypeErrorDiagnosis.Pattern.Many";
    public static final String ERR_SCALE_IS_GREATER_THAN_PRECISION = "PrecisionScaleFacet.ScaleIsGraterThanPrecision";
    public static final String ERR_TOO_MUCH_PRECISION = "DataTypeErrorDiagnosis.TooMuchPrecision";
    public static final String ERR_TOO_MUCH_SCALE = "DataTypeErrorDiagnosis.TooMuchScale";
    public static final String ERR_X_AND_Y_ARE_EXCLUSIVE = "XAndYAreExclusive";
    private static final long serialVersionUID = 1;
    protected static final ValidationContext serializedValueChecker = new ValidationContext() { // from class: com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl.1
        @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
        public String getBaseUri() {
            return null;
        }

        @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
        public boolean isNotation(String str) {
            return true;
        }

        @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
        public boolean isUnparsedEntity(String str) {
            return true;
        }

        @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
        public String resolveNamespacePrefix(String str) {
            return "abc";
        }
    };
    private final String namespaceUri;
    private final String typeName;
    public final WhiteSpaceProcessor whiteSpace;

    public XSDatatypeImpl(String str, String str2, WhiteSpaceProcessor whiteSpaceProcessor) {
        this.namespaceUri = str;
        this.typeName = str2;
        this.whiteSpace = whiteSpaceProcessor;
    }

    public static boolean isDerivedTypeOf(XSDatatype xSDatatype, XSDatatype xSDatatype2, boolean z10) {
        if (xSDatatype == xSDatatype2) {
            return true;
        }
        if (!z10) {
            return false;
        }
        if (xSDatatype == SimpleURType.theInstance) {
            return true;
        }
        if (xSDatatype.getVariety() == 3) {
            XSDatatype baseType = xSDatatype;
            while (!(baseType instanceof UnionType)) {
                baseType = baseType.getBaseType();
            }
            for (XSDatatypeImpl xSDatatypeImpl : ((UnionType) baseType).memberTypes) {
                if (isDerivedTypeOf(xSDatatypeImpl, xSDatatype2, z10)) {
                    return true;
                }
            }
        }
        while (xSDatatype2 != SimpleURType.theInstance) {
            if (xSDatatype == xSDatatype2) {
                return true;
            }
            xSDatatype2 = xSDatatype2.getBaseType();
        }
        return false;
    }

    public static String localize(String str) {
        return localize(str, (Object[]) null);
    }

    public static String localize(String str, Object obj) {
        return localize(str, new Object[]{obj});
    }

    public static String localize(String str, Object obj, Object obj2) {
        return localize(str, new Object[]{obj, obj2});
    }

    public static String localize(String str, Object obj, Object obj2, Object obj3) {
        return localize(str, new Object[]{obj, obj2, obj3});
    }

    public static String localize(String str, Object[] objArr) {
        return MessageFormat.format(ResourceBundle.getBundle("com.ctc.wstx.shaded.msv_core.datatype.xsd.Messages").getString(str), objArr);
    }

    public abstract void _checkValid(String str, ValidationContext validationContext) throws DatatypeException;

    public abstract Object _createJavaObject(String str, ValidationContext validationContext);

    public abstract Object _createValue(String str, ValidationContext validationContext);

    public abstract boolean checkFormat(String str, ValidationContext validationContext);

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public final void checkValid(String str, ValidationContext validationContext) throws DatatypeException {
        _checkValid(this.whiteSpace.process(str), validationContext);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public final Object createJavaObject(String str, ValidationContext validationContext) {
        return _createJavaObject(this.whiteSpace.process(str), validationContext);
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public DatatypeStreamingValidator createStreamingValidator(ValidationContext validationContext) {
        return new StreamingValidatorImpl(this, validationContext);
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public final Object createValue(String str, ValidationContext validationContext) {
        return _createValue(this.whiteSpace.process(str), validationContext);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public XSDatatype getAncestorBuiltinType() {
        XSDatatype baseType = this;
        while (!"http://www.w3.org/2001/XMLSchema".equals(baseType.getNamespaceUri())) {
            baseType = baseType.getBaseType();
        }
        return baseType;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String[] getApplicableFacetNames() {
        Vector vector = new Vector();
        String[] strArr = {XSDatatype.FACET_ENUMERATION, XSDatatype.FACET_FRACTIONDIGITS, XSDatatype.FACET_TOTALDIGITS, XSDatatype.FACET_LENGTH, XSDatatype.FACET_MINLENGTH, XSDatatype.FACET_MAXLENGTH, XSDatatype.FACET_MAXEXCLUSIVE, XSDatatype.FACET_MINEXCLUSIVE, XSDatatype.FACET_MAXINCLUSIVE, XSDatatype.FACET_MININCLUSIVE, XSDatatype.FACET_PATTERN, XSDatatype.FACET_WHITESPACE};
        for (int i10 = 0; i10 < 12; i10++) {
            if (isFacetApplicable(strArr[i10]) == 0) {
                vector.add(strArr[i10]);
            }
        }
        return (String[]) vector.toArray(new String[vector.size()]);
    }

    public abstract ConcreteType getConcreteType();

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public DataTypeWithFacet getFacetObject(String str) {
        XSDatatype baseType = getBaseType();
        if (baseType != null) {
            return baseType.getFacetObject(str);
        }
        return null;
    }

    public int getIdType() {
        return 0;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String getName() {
        return this.typeName;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String getNamespaceUri() {
        return this.namespaceUri;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public boolean isAlwaysValid() {
        return false;
    }

    public boolean isContextDependent() {
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final boolean isDerivedTypeOf(XSDatatype xSDatatype, boolean z10) {
        return isDerivedTypeOf(xSDatatype, this, z10);
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public final boolean isValid(String str, ValidationContext validationContext) {
        String strProcess = this.whiteSpace.process(str);
        if (needValueCheck()) {
            return _createValue(strProcess, validationContext) != null;
        }
        return checkFormat(strProcess, validationContext);
    }

    public boolean needValueCheck() {
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public final boolean sameValue(Object obj, Object obj2) {
        if (obj == null || obj2 == null) {
            return false;
        }
        return obj.equals(obj2);
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public final int valueHashCode(Object obj) {
        return obj.hashCode();
    }
}
