###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.NameType (com.ctc.wstx.shaded.msv_core.datatype.xsd.NameType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    const-string v0, "Name"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XmlNames;->isName(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;

    return-object v0
.end method
