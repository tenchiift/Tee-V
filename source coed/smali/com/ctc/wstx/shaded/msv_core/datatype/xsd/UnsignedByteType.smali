###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.UnsignedByteType (com.ctc.wstx.shaded.msv_core.datatype.xsd.UnsignedByteType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedByteType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedByteType;

.field private static final upperBound:S = 0xffs


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedByteType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedByteType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedByteType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedByteType;

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;

    new-instance v1, Ljava/lang/Short;

    const/16 v2, 0xff

    invoke-direct {v1, v2}, Ljava/lang/Short;-><init>(S)V

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->createRangeFacet(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Number;Ljava/lang/Number;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v0

    const-string v1, "unsignedByte"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Short;

    if-nez p1, :cond_a

    return-object v0

    :cond_a
    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p2

    if-gez p2, :cond_11

    return-object v0

    :cond_11
    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p2
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_15} :catch_1b

    const/16 v1, 0xff

    if-le p2, v1, :cond_1a

    return-object v0

    :cond_1a
    return-object p1

    :catch_1b
    return-object v0
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;

    return-object v0
.end method
