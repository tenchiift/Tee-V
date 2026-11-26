###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.DateTimeType (com.ctc.wstx.shaded.msv_core.datatype.xsd.DateTimeType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeType;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "dateTime"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final getFormat()Ljava/lang/String;
    .registers 2

    const-string v0, "%Y-%M-%DT%h:%m:%s%z"

    return-object v0
.end method

.method public bridge synthetic getJavaObjectType()Ljava/lang/Class;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;->getJavaObjectType()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method
