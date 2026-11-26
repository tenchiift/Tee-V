###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.NegativeIntegerType (com.ctc.wstx.shaded.msv_core.datatype.xsd.NegativeIntegerType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NegativeIntegerType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NegativeIntegerType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NegativeIntegerType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NegativeIntegerType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NegativeIntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NegativeIntegerType;

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NonPositiveIntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NonPositiveIntegerType;

    const-string v1, "-1"

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->create(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->createRangeFacet(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Number;Ljava/lang/Number;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v0

    const-string v1, "negativeInteger"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 4

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_8

    return-object p2

    :cond_8
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->isNegative()Z

    move-result v0

    if-nez v0, :cond_11

    return-object p2

    :cond_11
    return-object p1
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NonPositiveIntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NonPositiveIntegerType;

    return-object v0
.end method
