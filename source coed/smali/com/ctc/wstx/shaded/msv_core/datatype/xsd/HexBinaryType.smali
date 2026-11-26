###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.HexBinaryType (com.ctc.wstx.shaded.msv_core.datatype.xsd.HexBinaryType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryBaseType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "hexBinary"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryBaseType;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static encode(I)C
    .registers 2

    and-int/lit8 p0, p0, 0xf

    const/16 v0, 0xa

    if-ge p0, v0, :cond_a

    add-int/lit8 p0, p0, 0x30

    :goto_8
    int-to-char p0, p0

    return p0

    :cond_a
    add-int/lit8 p0, p0, 0x37

    goto :goto_8
.end method

.method private static hexToBin(C)I
    .registers 3

    const/16 v0, 0x30

    if-gt v0, p0, :cond_a

    const/16 v1, 0x39

    if-gt p0, v1, :cond_a

    sub-int/2addr p0, v0

    return p0

    :cond_a
    const/16 v0, 0x41

    if-gt v0, p0, :cond_15

    const/16 v0, 0x46

    if-gt p0, v0, :cond_15

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_15
    const/16 v0, 0x61

    if-gt v0, p0, :cond_20

    const/16 v0, 0x66

    if-gt p0, v0, :cond_20

    add-int/lit8 p0, p0, -0x57

    return p0

    :cond_20
    const/4 p0, -0x1

    return p0
.end method

.method public static load(Ljava/lang/String;)[B
    .registers 8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v1, v0, 0x2

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return-object v2

    :cond_a
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v0, :cond_35

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->hexToBin(C)I

    move-result v4

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->hexToBin(C)I

    move-result v5

    const/4 v6, -0x1

    if-eq v4, v6, :cond_34

    if-ne v5, v6, :cond_29

    goto :goto_34

    :cond_29
    div-int/lit8 v6, v3, 0x2

    mul-int/lit8 v4, v4, 0x10

    add-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v6

    add-int/lit8 v3, v3, 0x2

    goto :goto_f

    :cond_34
    :goto_34
    return-object v2

    :cond_35
    return-object v1
.end method

.method public static save([B)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuffer;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v1, 0x0

    :goto_9
    array-length v2, p0

    if-ge v1, v2, :cond_25

    aget-byte v2, p0, v1

    shr-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    aget-byte v2, p0, v1

    and-int/lit8 v2, v2, 0xf

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->encode(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic _createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryBaseType;->_createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->load(Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;-><init>([B)V

    return-object p2
.end method

.method public checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    rem-int/lit8 v0, p2, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x0

    :goto_b
    if-ge v0, p2, :cond_1c

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->hexToBin(C)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_19

    return v1

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_1c
    const/4 p1, 0x1

    return p1
.end method

.method public convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 4

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;

    if-eqz v0, :cond_d

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryValueType;->rawData:[B

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->serializeJavaObject(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public bridge synthetic getJavaObjectType()Ljava/lang/Class;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BinaryBaseType;->getJavaObjectType()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public serializeJavaObject(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    instance-of p2, p1, [B

    if-eqz p2, :cond_b

    check-cast p1, [B

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->save([B)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
