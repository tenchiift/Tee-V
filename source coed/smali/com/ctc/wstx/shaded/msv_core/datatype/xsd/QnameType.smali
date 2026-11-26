###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.QnameType (com.ctc.wstx.shaded.msv_core.datatype.xsd.QnameType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Discrete;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "QName"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private serialize(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 4

    invoke-interface {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;->getNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return-object p2

    :cond_7
    const-string p3, ":"

    invoke-static {p1, p3, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public _createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;

    if-nez p1, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    iget-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->namespaceURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->localPart:Ljava/lang/String;

    filled-new-array {p2, p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 6

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-gtz v1, :cond_17

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    return-object v2

    :cond_10
    const-string v0, ""

    invoke-interface {p2, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_3a

    :cond_17
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-eq v0, v1, :cond_1e

    return-object v2

    :cond_1e
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    goto :goto_43

    :cond_36
    invoke-interface {p2, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_3a
    if-nez p2, :cond_3d

    return-object v2

    :cond_3d
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;

    invoke-direct {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_43
    :goto_43
    return-object v2
.end method

.method public checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 7

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_d

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_d
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v2, 0x0

    if-eq v0, v1, :cond_15

    return v2

    :cond_15
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_32

    const/4 v3, 0x1

    add-int/2addr v1, v3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XmlNames;->isUnqualifiedName(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_32

    invoke-interface {p2, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_32

    return v3

    :cond_32
    return v2
.end method

.method public convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 4

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;

    if-eqz v0, :cond_f

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->namespaceURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->localPart:Ljava/lang/String;

    invoke-direct {p0, v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;->serialize(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final countLength(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->namespaceURI:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnicodeUtil;->countLength(Ljava/lang/String;)I

    move-result v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->localPart:Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnicodeUtil;->countLength(Ljava/lang/String;)I

    move-result p1

    add-int/2addr p1, v0

    return p1
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;

    return-object v0
.end method

.method public getJavaObjectType()Ljava/lang/Class;
    .registers 2

    const-class v0, [Ljava/lang/String;

    return-object v0
.end method

.method public isContextDependent()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final isFacetApplicable(Ljava/lang/String;)I
    .registers 3

    const-string v0, "pattern"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "enumeration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "whiteSpace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "maxLength"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "minLength"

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

.method public serializeJavaObject(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 5

    instance-of v0, p1, [Ljava/lang/String;

    if-eqz v0, :cond_1b

    check-cast p1, [Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_15

    const/4 v0, 0x0

    aget-object v0, p1, v0

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-direct {p0, v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;->serialize(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_1b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
