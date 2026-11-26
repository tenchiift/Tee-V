###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.IntType (com.ctc.wstx.shaded.msv_core.datatype.xsd.IntType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;

    new-instance v2, Ljava/lang/Integer;

    const/high16 v3, -0x80000000

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v3, Ljava/lang/Integer;

    const v4, 0x7fffffff

    invoke-direct {v3, v4}, Ljava/lang/Integer;-><init>(I)V

    invoke-static {v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->createRangeFacet(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Number;Ljava/lang/Number;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v1

    const-string v2, "int"

    invoke-direct {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void
.end method

.method public static load(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 2

    :try_start_0
    new-instance v0, Ljava/lang/Integer;

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->removeOptionalPlus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Integer;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_9} :catch_a

    return-object v0

    :catch_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static save(Ljava/lang/Integer;)Ljava/lang/String;
    .registers 1

    invoke-virtual {p0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;->load(Ljava/lang/String;)Ljava/lang/Integer;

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

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;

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

    const-class v0, Ljava/lang/Integer;

    return-object v0
.end method
