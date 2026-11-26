###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.NormalizedStringType (com.ctc.wstx.shaded.msv_core.datatype.xsd.NormalizedStringType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;

    const-string v1, "normalizedString"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 4

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theReplace:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;Z)V

    return-void
.end method


# virtual methods
.method public getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object v0
.end method
