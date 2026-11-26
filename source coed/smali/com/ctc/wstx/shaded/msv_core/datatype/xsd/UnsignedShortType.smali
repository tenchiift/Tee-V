###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.UnsignedShortType (com.ctc.wstx.shaded.msv_core.datatype.xsd.UnsignedShortType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;

.field private static final upperBound:I = 0xffff


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;

    new-instance v1, Ljava/lang/Integer;

    const v2, 0xffff

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->createRangeFacet(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Number;Ljava/lang/Number;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v0

    const-string v1, "unsignedShort"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_a

    return-object v0

    :cond_a
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-gez p2, :cond_11

    return-object v0

    :cond_11
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_15} :catch_1c

    const v1, 0xffff

    if-le p2, v1, :cond_1b

    return-object v0

    :cond_1b
    return-object p1

    :catch_1c
    return-object v0
.end method

.method public getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;

    return-object v0
.end method
