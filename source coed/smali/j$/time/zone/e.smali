###### Class j$.time.zone.e (j$.time.zone.e)
.class public final Lj$/time/zone/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x5f9acf201199524bL


# instance fields
.field public final a:Lj$/time/l;

.field public final b:B

.field public final c:Lj$/time/c;

.field public final d:Lj$/time/j;

.field public final e:Z

.field public final f:Lj$/time/zone/d;

.field public final g:Lj$/time/x;

.field public final h:Lj$/time/x;

.field public final i:Lj$/time/x;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lj$/time/zone/e;

    return-void
.end method

.method public constructor <init>(Lj$/time/l;ILj$/time/c;Lj$/time/j;ZLj$/time/zone/d;Lj$/time/x;Lj$/time/x;Lj$/time/x;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/time/zone/e;->a:Lj$/time/l;

    int-to-byte p1, p2

    iput-byte p1, p0, Lj$/time/zone/e;->b:B

    iput-object p3, p0, Lj$/time/zone/e;->c:Lj$/time/c;

    iput-object p4, p0, Lj$/time/zone/e;->d:Lj$/time/j;

    iput-boolean p5, p0, Lj$/time/zone/e;->e:Z

    iput-object p6, p0, Lj$/time/zone/e;->f:Lj$/time/zone/d;

    iput-object p7, p0, Lj$/time/zone/e;->g:Lj$/time/x;

    iput-object p8, p0, Lj$/time/zone/e;->h:Lj$/time/x;

    iput-object p9, p0, Lj$/time/zone/e;->i:Lj$/time/x;

    return-void
.end method

.method public static a(Ljava/io/DataInput;)Lj$/time/zone/e;
    .registers 17

    invoke-interface/range {p0 .. p0}, Ljava/io/DataInput;->readInt()I

    move-result v0

    ushr-int/lit8 v1, v0, 0x1c

    invoke-static {v1}, Lj$/time/l;->F(I)Lj$/time/l;

    move-result-object v3

    const/high16 v1, 0xfc00000

    and-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0x16

    add-int/lit8 v4, v1, -0x20

    const/high16 v1, 0x380000

    and-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0x13

    if-nez v1, :cond_1b

    const/4 v1, 0x0

    :goto_19
    move-object v5, v1

    goto :goto_20

    :cond_1b
    invoke-static {v1}, Lj$/time/c;->C(I)Lj$/time/c;

    move-result-object v1

    goto :goto_19

    :goto_20
    const v1, 0x7c000

    and-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0xe

    invoke-static {}, Lj$/time/zone/d;->values()[Lj$/time/zone/d;

    move-result-object v2

    and-int/lit16 v6, v0, 0x3000

    ushr-int/lit8 v6, v6, 0xc

    aget-object v8, v2, v6

    and-int/lit16 v2, v0, 0xff0

    ushr-int/lit8 v2, v2, 0x4

    and-int/lit8 v6, v0, 0xc

    ushr-int/lit8 v6, v6, 0x2

    const/4 v7, 0x3

    and-int/2addr v0, v7

    const/16 v9, 0x1f

    if-ne v1, v9, :cond_64

    invoke-interface/range {p0 .. p0}, Ljava/io/DataInput;->readInt()I

    move-result v11

    int-to-long v11, v11

    sget-object v13, Lj$/time/j;->e:Lj$/time/j;

    sget-object v13, Lj$/time/temporal/a;->SECOND_OF_DAY:Lj$/time/temporal/a;

    invoke-virtual {v13, v11, v12}, Lj$/time/temporal/a;->s(J)V

    const-wide/16 v13, 0xe10

    div-long v13, v11, v13

    long-to-int v14, v13

    mul-int/lit16 v13, v14, 0xe10

    move-object v15, v8

    int-to-long v7, v13

    sub-long/2addr v11, v7

    const-wide/16 v7, 0x3c

    div-long v7, v11, v7

    long-to-int v8, v7

    mul-int/lit8 v7, v8, 0x3c

    int-to-long v9, v7

    sub-long/2addr v11, v9

    long-to-int v7, v11

    const/4 v9, 0x0

    invoke-static {v14, v8, v7, v9}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object v7

    goto :goto_74

    :cond_64
    move-object v15, v8

    const/4 v9, 0x0

    rem-int/lit8 v7, v1, 0x18

    sget-object v8, Lj$/time/j;->e:Lj$/time/j;

    sget-object v8, Lj$/time/temporal/a;->HOUR_OF_DAY:Lj$/time/temporal/a;

    int-to-long v10, v7

    invoke-virtual {v8, v10, v11}, Lj$/time/temporal/a;->s(J)V

    sget-object v8, Lj$/time/j;->h:[Lj$/time/j;

    aget-object v7, v8, v7

    :goto_74
    const/16 v8, 0xff

    if-ne v2, v8, :cond_81

    invoke-interface/range {p0 .. p0}, Ljava/io/DataInput;->readInt()I

    move-result v2

    :goto_7c
    invoke-static {v2}, Lj$/time/x;->J(I)Lj$/time/x;

    move-result-object v2

    goto :goto_86

    :cond_81
    add-int/lit8 v2, v2, -0x80

    mul-int/lit16 v2, v2, 0x384

    goto :goto_7c

    :goto_86
    const/4 v8, 0x3

    if-ne v6, v8, :cond_93

    invoke-interface/range {p0 .. p0}, Ljava/io/DataInput;->readInt()I

    move-result v6

    :goto_8d
    invoke-static {v6}, Lj$/time/x;->J(I)Lj$/time/x;

    move-result-object v6

    move-object v10, v6

    goto :goto_99

    :cond_93
    iget v10, v2, Lj$/time/x;->b:I

    mul-int/lit16 v6, v6, 0x708

    add-int/2addr v6, v10

    goto :goto_8d

    :goto_99
    if-ne v0, v8, :cond_a5

    invoke-interface/range {p0 .. p0}, Ljava/io/DataInput;->readInt()I

    move-result v0

    :goto_9f
    invoke-static {v0}, Lj$/time/x;->J(I)Lj$/time/x;

    move-result-object v0

    move-object v11, v0

    goto :goto_ab

    :cond_a5
    iget v6, v2, Lj$/time/x;->b:I

    mul-int/lit16 v0, v0, 0x708

    add-int/2addr v0, v6

    goto :goto_9f

    :goto_ab
    const/16 v0, 0x18

    if-ne v1, v0, :cond_b1

    const/4 v0, 0x1

    goto :goto_b2

    :cond_b1
    const/4 v0, 0x0

    :goto_b2
    const-string v1, "month"

    invoke-static {v3, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "time"

    invoke-static {v7, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "timeDefnition"

    invoke-static {v15, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "standardOffset"

    invoke-static {v2, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "offsetBefore"

    invoke-static {v10, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "offsetAfter"

    invoke-static {v11, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/16 v1, -0x1c

    if-lt v4, v1, :cond_103

    const/16 v13, 0x1f

    if-gt v4, v13, :cond_103

    if-eqz v4, :cond_103

    if-eqz v0, :cond_ed

    sget-object v1, Lj$/time/j;->g:Lj$/time/j;

    invoke-virtual {v7, v1}, Lj$/time/j;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e5

    goto :goto_ed

    :cond_e5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Time must be midnight when end of day flag is true"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ed
    :goto_ed
    iget v1, v7, Lj$/time/j;->d:I

    if-nez v1, :cond_fb

    move-object v9, v2

    new-instance v2, Lj$/time/zone/e;

    move-object v6, v7

    move-object v8, v15

    move v7, v0

    invoke-direct/range {v2 .. v11}, Lj$/time/zone/e;-><init>(Lj$/time/l;ILj$/time/c;Lj$/time/j;ZLj$/time/zone/d;Lj$/time/x;Lj$/time/x;Lj$/time/x;)V

    return-object v2

    :cond_fb
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Time\'s nano-of-second must be zero"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_103
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Day of month indicator must be between -28 and 31 inclusive excluding zero"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 3

    new-instance p1, Ljava/io/InvalidObjectException;

    const-string v0, "Deserialization via serialization delegate"

    invoke-direct {p1, v0}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeReplace()Ljava/lang/Object;
    .registers 3

    new-instance v0, Lj$/time/zone/a;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lj$/time/zone/a;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final b(Ljava/io/DataOutput;)V
    .registers 14

    iget-boolean v0, p0, Lj$/time/zone/e;->e:Z

    if-eqz v0, :cond_8

    const v0, 0x15180

    goto :goto_e

    :cond_8
    iget-object v0, p0, Lj$/time/zone/e;->d:Lj$/time/j;

    invoke-virtual {v0}, Lj$/time/j;->O()I

    move-result v0

    :goto_e
    iget-object v1, p0, Lj$/time/zone/e;->g:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    iget-object v2, p0, Lj$/time/zone/e;->h:Lj$/time/x;

    iget v2, v2, Lj$/time/x;->b:I

    sub-int/2addr v2, v1

    iget-object v3, p0, Lj$/time/zone/e;->i:Lj$/time/x;

    iget v3, v3, Lj$/time/x;->b:I

    sub-int/2addr v3, v1

    rem-int/lit16 v4, v0, 0xe10

    const/16 v5, 0x1f

    if-nez v4, :cond_2e

    iget-boolean v4, p0, Lj$/time/zone/e;->e:Z

    if-eqz v4, :cond_29

    const/16 v4, 0x18

    goto :goto_30

    :cond_29
    iget-object v4, p0, Lj$/time/zone/e;->d:Lj$/time/j;

    iget-byte v4, v4, Lj$/time/j;->a:B

    goto :goto_30

    :cond_2e
    const/16 v4, 0x1f

    :goto_30
    rem-int/lit16 v6, v1, 0x384

    const/16 v7, 0xff

    if-nez v6, :cond_3b

    div-int/lit16 v6, v1, 0x384

    add-int/lit16 v6, v6, 0x80

    goto :goto_3d

    :cond_3b
    const/16 v6, 0xff

    :goto_3d
    const/16 v8, 0xe10

    const/4 v9, 0x3

    const/16 v10, 0x708

    if-eqz v2, :cond_4b

    if-eq v2, v10, :cond_4b

    if-ne v2, v8, :cond_49

    goto :goto_4b

    :cond_49
    const/4 v2, 0x3

    goto :goto_4c

    :cond_4b
    :goto_4b
    div-int/2addr v2, v10

    :goto_4c
    if-eqz v3, :cond_55

    if-eq v3, v10, :cond_55

    if-ne v3, v8, :cond_53

    goto :goto_55

    :cond_53
    const/4 v3, 0x3

    goto :goto_56

    :cond_55
    :goto_55
    div-int/2addr v3, v10

    :goto_56
    iget-object v8, p0, Lj$/time/zone/e;->c:Lj$/time/c;

    if-nez v8, :cond_5c

    const/4 v8, 0x0

    goto :goto_60

    :cond_5c
    invoke-virtual {v8}, Lj$/time/c;->getValue()I

    move-result v8

    :goto_60
    iget-object v10, p0, Lj$/time/zone/e;->a:Lj$/time/l;

    invoke-virtual {v10}, Lj$/time/l;->getValue()I

    move-result v10

    shl-int/lit8 v10, v10, 0x1c

    iget-byte v11, p0, Lj$/time/zone/e;->b:B

    add-int/lit8 v11, v11, 0x20

    shl-int/lit8 v11, v11, 0x16

    add-int/2addr v10, v11

    shl-int/lit8 v8, v8, 0x13

    add-int/2addr v10, v8

    shl-int/lit8 v8, v4, 0xe

    add-int/2addr v10, v8

    iget-object v8, p0, Lj$/time/zone/e;->f:Lj$/time/zone/d;

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    shl-int/lit8 v8, v8, 0xc

    add-int/2addr v10, v8

    shl-int/lit8 v8, v6, 0x4

    add-int/2addr v10, v8

    shl-int/lit8 v8, v2, 0x2

    add-int/2addr v10, v8

    add-int/2addr v10, v3

    invoke-interface {p1, v10}, Ljava/io/DataOutput;->writeInt(I)V

    if-ne v4, v5, :cond_8d

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    :cond_8d
    if-ne v6, v7, :cond_92

    invoke-interface {p1, v1}, Ljava/io/DataOutput;->writeInt(I)V

    :cond_92
    if-ne v2, v9, :cond_9b

    iget-object v0, p0, Lj$/time/zone/e;->h:Lj$/time/x;

    iget v0, v0, Lj$/time/x;->b:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    :cond_9b
    if-ne v3, v9, :cond_a4

    iget-object v0, p0, Lj$/time/zone/e;->i:Lj$/time/x;

    iget v0, v0, Lj$/time/x;->b:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    :cond_a4
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj$/time/zone/e;

    const/4 v2, 0x0

    if-eqz v1, :cond_52

    check-cast p1, Lj$/time/zone/e;

    iget-object v1, p0, Lj$/time/zone/e;->a:Lj$/time/l;

    iget-object v3, p1, Lj$/time/zone/e;->a:Lj$/time/l;

    if-ne v1, v3, :cond_52

    iget-byte v1, p0, Lj$/time/zone/e;->b:B

    iget-byte v3, p1, Lj$/time/zone/e;->b:B

    if-ne v1, v3, :cond_52

    iget-object v1, p0, Lj$/time/zone/e;->c:Lj$/time/c;

    iget-object v3, p1, Lj$/time/zone/e;->c:Lj$/time/c;

    if-ne v1, v3, :cond_52

    iget-object v1, p0, Lj$/time/zone/e;->f:Lj$/time/zone/d;

    iget-object v3, p1, Lj$/time/zone/e;->f:Lj$/time/zone/d;

    if-ne v1, v3, :cond_52

    iget-object v1, p0, Lj$/time/zone/e;->d:Lj$/time/j;

    iget-object v3, p1, Lj$/time/zone/e;->d:Lj$/time/j;

    invoke-virtual {v1, v3}, Lj$/time/j;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    iget-boolean v1, p0, Lj$/time/zone/e;->e:Z

    iget-boolean v3, p1, Lj$/time/zone/e;->e:Z

    if-ne v1, v3, :cond_52

    iget-object v1, p0, Lj$/time/zone/e;->g:Lj$/time/x;

    iget-object v3, p1, Lj$/time/zone/e;->g:Lj$/time/x;

    invoke-virtual {v1, v3}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    iget-object v1, p0, Lj$/time/zone/e;->h:Lj$/time/x;

    iget-object v3, p1, Lj$/time/zone/e;->h:Lj$/time/x;

    invoke-virtual {v1, v3}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    iget-object v1, p0, Lj$/time/zone/e;->i:Lj$/time/x;

    iget-object p1, p1, Lj$/time/zone/e;->i:Lj$/time/x;

    invoke-virtual {v1, p1}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_52

    return v0

    :cond_52
    return v2
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lj$/time/zone/e;->d:Lj$/time/j;

    invoke-virtual {v0}, Lj$/time/j;->O()I

    move-result v0

    iget-boolean v1, p0, Lj$/time/zone/e;->e:Z

    add-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0xf

    iget-object v1, p0, Lj$/time/zone/e;->a:Lj$/time/l;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    shl-int/lit8 v1, v1, 0xb

    add-int/2addr v0, v1

    iget-byte v1, p0, Lj$/time/zone/e;->b:B

    add-int/lit8 v1, v1, 0x20

    shl-int/lit8 v1, v1, 0x5

    add-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/e;->c:Lj$/time/c;

    if-nez v1, :cond_21

    const/4 v1, 0x7

    goto :goto_25

    :cond_21
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    :goto_25
    shl-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/e;->f:Lj$/time/zone/d;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    add-int/2addr v1, v0

    iget-object v0, p0, Lj$/time/zone/e;->g:Lj$/time/x;

    iget v0, v0, Lj$/time/x;->b:I

    xor-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/e;->h:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    xor-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/e;->i:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TransitionRule["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lj$/time/zone/e;->h:Lj$/time/x;

    iget-object v2, p0, Lj$/time/zone/e;->i:Lj$/time/x;

    iget v2, v2, Lj$/time/x;->b:I

    iget v1, v1, Lj$/time/x;->b:I

    sub-int/2addr v2, v1

    if-lez v2, :cond_15

    const-string v1, "Gap "

    goto :goto_17

    :cond_15
    const-string v1, "Overlap "

    :goto_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/e;->h:Lj$/time/x;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/e;->i:Lj$/time/x;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/e;->c:Lj$/time/c;

    const/16 v2, 0x20

    if-eqz v1, :cond_92

    iget-byte v3, p0, Lj$/time/zone/e;->b:B

    const/4 v4, -0x1

    if-ne v3, v4, :cond_4f

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " on or before last day of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/e;->a:Lj$/time/l;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a3

    :cond_4f
    if-gez v3, :cond_74

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " on or before last day minus "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lj$/time/zone/e;->b:B

    neg-int v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/e;->a:Lj$/time/l;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a3

    :cond_74
    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " on or after "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/e;->a:Lj$/time/l;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lj$/time/zone/e;->b:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_a3

    :cond_92
    iget-object v1, p0, Lj$/time/zone/e;->a:Lj$/time/l;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lj$/time/zone/e;->b:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_a3
    const-string v1, " at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lj$/time/zone/e;->e:Z

    if-eqz v1, :cond_af

    const-string v1, "24:00"

    goto :goto_b5

    :cond_af
    iget-object v1, p0, Lj$/time/zone/e;->d:Lj$/time/j;

    invoke-virtual {v1}, Lj$/time/j;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_b5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/e;->f:Lj$/time/zone/d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", standard offset "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/e;->g:Lj$/time/x;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
