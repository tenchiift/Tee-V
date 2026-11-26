###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.ShortType (com.ctc.wstx.shaded.msv_core.datatype.xsd.ShortType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;

    new-instance v2, Ljava/lang/Short;

    const/16 v3, -0x8000

    invoke-direct {v2, v3}, Ljava/lang/Short;-><init>(S)V

    new-instance v3, Ljava/lang/Short;

    const/16 v4, 0x7fff

    invoke-direct {v3, v4}, Ljava/lang/Short;-><init>(S)V

    invoke-static {v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->createRangeFacet(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Number;Ljava/lang/Number;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v1

    const-string v2, "short"

    invoke-direct {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void
.end method

.method public static load(Ljava/lang/String;)Ljava/lang/Short;
    .registers 2

    :try_start_0
    new-instance v0, Ljava/lang/Short;

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->removeOptionalPlus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Short;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_9} :catch_a

    return-object v0

    :catch_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static save(Ljava/lang/Short;)Ljava/lang/String;
    .registers 1

    invoke-virtual {p0}, Ljava/lang/Short;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;->load(Ljava/lang/String;)Ljava/lang/Short;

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

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;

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

    const-class v0, Ljava/lang/Short;

    return-object v0
.end method
