package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class DatatypeFactory {
    private static final Map builtinType = createInitialBuiltinTypesMap();

    private DatatypeFactory() {
    }

    private static void add(Map map, XSDatatypeImpl xSDatatypeImpl) {
        String name = xSDatatypeImpl.getName();
        if (name == null) {
            throw new IllegalArgumentException("anonymous type");
        }
        if (map.containsKey(name)) {
            throw new IllegalArgumentException("multiple definition");
        }
        map.put(name, xSDatatypeImpl);
    }

    private static XSDatatypeImpl createBuiltinList(String str, XSDatatypeImpl xSDatatypeImpl) throws DatatypeException {
        TypeIncubator typeIncubator = new TypeIncubator(new ListType(null, null, xSDatatypeImpl));
        typeIncubator.addFacet(XSDatatype.FACET_MINLENGTH, "1", false, null);
        return new Proxy("http://www.w3.org/2001/XMLSchema", str, typeIncubator.derive(null, null)) { // from class: com.ctc.wstx.shaded.msv_core.datatype.xsd.DatatypeFactory.1
            private Object readResolve() {
                try {
                    return DatatypeFactory.getTypeByName(getName());
                } catch (DatatypeException e10) {
                    e10.printStackTrace();
                    throw new InternalError(e10.getMessage());
                }
            }
        };
    }

    private static Map createInitialBuiltinTypesMap() {
        HashMap map = new HashMap();
        add(map, StringType.theInstance);
        add(map, BooleanType.theInstance);
        add(map, NumberType.theInstance);
        add(map, QnameType.theInstance);
        add(map, NormalizedStringType.theInstance);
        add(map, TokenType.theInstance);
        add(map, NmtokenType.theInstance);
        add(map, NameType.theInstance);
        add(map, NcnameType.theInstance);
        add(map, IntegerType.theInstance);
        add(map, NegativeIntegerType.theInstance);
        add(map, LongType.theInstance);
        add(map, IntType.theInstance);
        add(map, ShortType.theInstance);
        add(map, ByteType.theInstance);
        add(map, NonNegativeIntegerType.theInstance);
        add(map, PositiveIntegerType.theInstance);
        return map;
    }

    public static XSDatatype deriveByList(String str, XSDatatype xSDatatype) throws DatatypeException {
        return deriveByList("", str, xSDatatype);
    }

    public static XSDatatype deriveByList(String str, String str2, XSDatatype xSDatatype) throws DatatypeException {
        return xSDatatype instanceof ErrorType ? xSDatatype : new ListType(str, str2, (XSDatatypeImpl) xSDatatype);
    }

    public static XSDatatype deriveByUnion(String str, String str2, Collection collection) throws DatatypeException {
        int size = collection.size();
        XSDatatypeImpl[] xSDatatypeImplArr = new XSDatatypeImpl[size];
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            for (int i10 = 0; i10 < size; i10++) {
                xSDatatypeImplArr[i10] = (XSDatatypeImpl) it.next();
            }
        }
        return deriveByUnion(str, str2, xSDatatypeImplArr);
    }

    public static XSDatatype deriveByUnion(String str, String str2, XSDatatype[] xSDatatypeArr) throws DatatypeException {
        for (XSDatatype xSDatatype : xSDatatypeArr) {
            if (xSDatatype instanceof ErrorType) {
                return xSDatatype;
            }
        }
        return new UnionType(str, str2, xSDatatypeArr);
    }

    public static XSDatatype deriveByUnion(String str, Collection collection) throws DatatypeException {
        return deriveByUnion("", str, collection);
    }

    public static XSDatatype deriveByUnion(String str, XSDatatype[] xSDatatypeArr) throws DatatypeException {
        return deriveByUnion("", str, xSDatatypeArr);
    }

    public static synchronized XSDatatype getTypeByName(String str) throws DatatypeException {
        try {
            Map map = builtinType;
            XSDatatype xSDatatype = (XSDatatype) map.get(str);
            if (xSDatatype != null) {
                return xSDatatype;
            }
            try {
                if (str.equals("float")) {
                    add(map, FloatType.theInstance);
                } else if (str.equals("double")) {
                    add(map, DoubleType.theInstance);
                } else if (str.equals(fv.f15045o)) {
                    add(map, DurationType.theInstance);
                } else if (str.equals("dateTime")) {
                    add(map, DateTimeType.theInstance);
                } else if (str.equals("time")) {
                    add(map, TimeType.theInstance);
                } else if (str.equals("date")) {
                    add(map, DateType.theInstance);
                } else if (str.equals("gYearMonth")) {
                    add(map, GYearMonthType.theInstance);
                } else if (str.equals("gYear")) {
                    add(map, GYearType.theInstance);
                } else if (str.equals("gMonthDay")) {
                    add(map, GMonthDayType.theInstance);
                } else if (str.equals("gDay")) {
                    add(map, GDayType.theInstance);
                } else if (str.equals("gMonth")) {
                    add(map, GMonthType.theInstance);
                } else if (str.equals("hexBinary")) {
                    add(map, HexBinaryType.theInstance);
                } else if (str.equals("base64Binary")) {
                    add(map, Base64BinaryType.theInstance);
                } else if (str.equals("anyURI")) {
                    add(map, AnyURIType.theInstance);
                } else if (str.equals(DTDParser.TYPE_ENTITY)) {
                    add(map, EntityType.theInstance);
                } else if (str.equals("language")) {
                    add(map, LanguageType.theInstance);
                } else if (str.equals(DTDParser.TYPE_ID)) {
                    add(map, IDType.theInstance);
                } else if (str.equals(DTDParser.TYPE_IDREF)) {
                    add(map, IDREFType.theInstance);
                } else if (str.equals(DTDParser.TYPE_IDREFS)) {
                    add(map, createBuiltinList(DTDParser.TYPE_IDREFS, IDREFType.theInstance));
                } else if (str.equals(DTDParser.TYPE_ENTITIES)) {
                    add(map, createBuiltinList(DTDParser.TYPE_ENTITIES, EntityType.theInstance));
                } else if (str.equals(DTDParser.TYPE_NMTOKENS)) {
                    add(map, createBuiltinList(DTDParser.TYPE_NMTOKENS, NmtokenType.theInstance));
                } else if (str.equals(DTDParser.TYPE_NOTATION)) {
                    add(map, new StringType(DTDParser.TYPE_NOTATION, WhiteSpaceProcessor.theCollapse, false));
                } else if (str.equals("nonPositiveInteger")) {
                    add(map, NonPositiveIntegerType.theInstance);
                } else if (str.equals("unsignedLong")) {
                    add(map, UnsignedLongType.theInstance);
                } else if (str.equals("unsignedInt")) {
                    add(map, UnsignedIntType.theInstance);
                } else if (str.equals("unsignedShort")) {
                    add(map, UnsignedShortType.theInstance);
                } else if (str.equals("unsignedByte")) {
                    add(map, UnsignedByteType.theInstance);
                } else if (str.equals("anySimpleType")) {
                    add(map, SimpleURType.theInstance);
                }
                XSDatatype xSDatatype2 = (XSDatatype) map.get(str);
                if (xSDatatype2 != null) {
                    return xSDatatype2;
                }
                throw new DatatypeException("undefined type name:".concat(str));
            } catch (DatatypeException unused) {
                throw new Error();
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
