###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerType (com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    :try_start_0
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;

    const-string v1, "integer"

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;

    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NumberType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NumberType;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;IZ)V

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;
    :try_end_14
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_14} :catch_15

    return-void

    :catch_15
    new-instance v0, Ljava/lang/InternalError;

    invoke-direct {v0}, Ljava/lang/InternalError;-><init>()V

    throw v0
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void
.end method

.method public static load(Ljava/lang/String;)Ljava/math/BigInteger;
    .registers 2

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->create(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    new-instance v0, Ljava/math/BigInteger;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static save(Ljava/math/BigInteger;)Ljava/lang/String;
    .registers 1

    invoke-virtual {p0}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public _createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    if-nez p1, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    new-instance p2, Ljava/math/BigInteger;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    return-object p2
.end method

.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->create(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NumberType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NumberType;

    return-object v0
.end method

.method public bridge synthetic getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object p1

    return-object p1
.end method

.method public getJavaObjectType()Ljava/lang/Class;
    .registers 2

    const-class v0, Ljava/math/BigInteger;

    return-object v0
.end method
