###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.UnsignedIntType (com.ctc.wstx.shaded.msv_core.datatype.xsd.UnsignedIntType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;

.field private static final upperBound:J = 0xffffffffL


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;

    return-void
.end method

.method private constructor <init>()V
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedLongType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedLongType;

    new-instance v1, Ljava/lang/Long;

    const-wide v2, 0xffffffffL

    invoke-direct {v1, v2, v3}, Ljava/lang/Long;-><init>(J)V

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerDerivedType;->createRangeFacet(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Number;Ljava/lang/Number;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v0

    const-string v1, "unsignedInt"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-nez p1, :cond_a

    return-object v0

    :cond_a
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-gez p2, :cond_15

    return-object v0

    :cond_15
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1
    :try_end_19
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_19} :catch_24

    const-wide v3, 0xffffffffL

    cmp-long p2, v1, v3

    if-lez p2, :cond_23

    return-object v0

    :cond_23
    return-object p1

    :catch_24
    return-object v0
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedLongType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedLongType;

    return-object v0
.end method
