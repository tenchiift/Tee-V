###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.LanguageType (com.ctc.wstx.shaded.msv_core.datatype.xsd.LanguageType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LanguageType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LanguageType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LanguageType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LanguageType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LanguageType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LanguageType;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    const-string v0, "language"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    const/4 v3, 0x0

    if-ge v1, p2, :cond_32

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x61

    if-gt v5, v1, :cond_18

    const/16 v5, 0x7a

    if-le v1, v5, :cond_20

    :cond_18
    const/16 v5, 0x41

    if-gt v5, v1, :cond_27

    const/16 v5, 0x5a

    if-gt v1, v5, :cond_27

    :cond_20
    add-int/lit8 v2, v2, 0x1

    const/16 v1, 0x9

    if-ne v2, v1, :cond_2f

    return-object v3

    :cond_27
    const/16 v5, 0x2d

    if-ne v1, v5, :cond_31

    if-nez v2, :cond_2e

    return-object v3

    :cond_2e
    const/4 v2, 0x0

    :cond_2f
    move v1, v4

    goto :goto_7

    :cond_31
    return-object v3

    :cond_32
    if-nez v2, :cond_35

    return-object v3

    :cond_35
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;

    return-object v0
.end method
