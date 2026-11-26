###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.EntityType (com.ctc.wstx.shaded.msv_core.datatype.xsd.EntityType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "ENTITY"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-interface {p2, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->isUnparsedEntity(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 3

    invoke-interface {p2, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->isUnparsedEntity(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_7

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;

    return-object v0
.end method

.method public getJavaObjectType()Ljava/lang/Class;
    .registers 2

    const-class v0, Ljava/lang/String;

    return-object v0
.end method

.method public isContextDependent()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final isFacetApplicable(Ljava/lang/String;)I
    .registers 3

    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "minLength"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "maxLength"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "pattern"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "whiteSpace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "enumeration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_33

    :cond_31
    const/4 p1, -0x2

    return p1

    :cond_33
    :goto_33
    const/4 p1, 0x0

    return p1
.end method
