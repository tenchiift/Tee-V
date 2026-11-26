###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.NcnameType (com.ctc.wstx.shaded.msv_core.datatype.xsd.NcnameType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;

    const-string v1, "NCName"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XmlNames;->isNCName(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;

    return-object v0
.end method
