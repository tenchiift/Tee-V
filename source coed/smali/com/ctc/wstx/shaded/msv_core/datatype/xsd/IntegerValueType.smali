###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerValueType (com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerValueType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;
.super Ljava/lang/Number;

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method private constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    return-void
.end method

.method public static create(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;
    .registers 8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2b

    const/4 v5, 0x1

    const-string v6, ""

    if-eq v3, v4, :cond_1e

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_1c

    packed-switch v3, :pswitch_data_60

    return-object v1

    :cond_1c
    const-string v6, "-"

    :cond_1e
    const/4 v2, 0x1

    :pswitch_1f
    if-ne v2, v0, :cond_22

    return-object v1

    :cond_22
    :goto_22
    const/16 v3, 0x30

    if-ge v2, v0, :cond_2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v3, :cond_2f

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    :cond_2f
    if-ne v2, v0, :cond_39

    new-instance p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    const-string v0, "0"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_39
    :goto_39
    if-ge v2, v0, :cond_59

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-gt v3, v2, :cond_58

    const/16 v5, 0x39

    if-gt v2, v5, :cond_58

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move v2, v4

    goto :goto_39

    :cond_58
    return-object v1

    :cond_59
    new-instance p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    invoke-direct {p0, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;-><init>(Ljava/lang/String;)V

    return-object p0

    nop

    :pswitch_data_60
    .packed-switch 0x30
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
    .end packed-switch
.end method

.method public static create(Ljava/math/BigInteger;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;
    .registers 1

    invoke-virtual {p0}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->create(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public compareTo(Ljava/lang/Object;)I
    .registers 12

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    if-eqz v0, :cond_7

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    goto :goto_13

    :cond_7
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;-><init>(J)V

    move-object p1, v0

    :goto_13
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2d

    const/4 v3, 0x1

    if-ne v0, v2, :cond_21

    const/4 v0, 0x1

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    iget-object v4, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v2, :cond_2c

    const/4 v2, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v2, 0x0

    :goto_2d
    const/4 v4, -0x1

    if-eqz v0, :cond_33

    if-nez v2, :cond_33

    return v4

    :cond_33
    if-eqz v2, :cond_38

    if-nez v0, :cond_38

    return v3

    :cond_38
    if-eqz v0, :cond_3e

    if-eqz v2, :cond_3e

    const/4 v2, 0x1

    goto :goto_3f

    :cond_3e
    const/4 v2, 0x0

    :goto_3f
    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v2

    iget-object v6, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v2

    if-le v5, v6, :cond_53

    if-eqz v0, :cond_52

    return v4

    :cond_52
    return v3

    :cond_53
    if-ge v5, v6, :cond_59

    if-eqz v0, :cond_58

    return v3

    :cond_58
    return v4

    :cond_59
    move v6, v5

    move v5, v2

    :goto_5b
    if-lez v6, :cond_7e

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    add-int/lit8 v8, v2, 0x1

    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    iget-object v7, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {v7, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-le v2, v5, :cond_73

    if-eqz v0, :cond_72

    return v4

    :cond_72
    return v3

    :cond_73
    if-ge v2, v5, :cond_79

    if-eqz v0, :cond_78

    return v3

    :cond_78
    return v4

    :cond_79
    add-int/lit8 v6, v6, -0x1

    move v2, v8

    move v5, v9

    goto :goto_5b

    :cond_7e
    return v1
.end method

.method public doubleValue()D
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public floatValue()F
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->doubleValue()D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public intValue()I
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    return v0
.end method

.method public isNegative()Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2d

    if-ne v0, v2, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    return v1
.end method

.method public isNonNegative()Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2d

    if-eq v0, v2, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    return v1
.end method

.method public isNonPositive()Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2d

    if-eq v0, v2, :cond_11

    const/16 v2, 0x30

    if-ne v0, v2, :cond_10

    goto :goto_11

    :cond_10
    return v1

    :cond_11
    :goto_11
    const/4 v0, 0x1

    return v0
.end method

.method public isPositive()Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2d

    if-eq v0, v2, :cond_12

    const/16 v2, 0x30

    if-ne v0, v2, :cond_10

    goto :goto_12

    :cond_10
    const/4 v0, 0x1

    return v0

    :cond_12
    :goto_12
    return v1
.end method

.method public longValue()J
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public precision()I
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-ne v1, v2, :cond_13

    add-int/lit8 v0, v0, -0x1

    :cond_13
    return v0
.end method

.method public toBigInteger()Ljava/math/BigInteger;
    .registers 3

    new-instance v0, Ljava/math/BigInteger;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerValueType;->value:Ljava/lang/String;

    return-object v0
.end method
