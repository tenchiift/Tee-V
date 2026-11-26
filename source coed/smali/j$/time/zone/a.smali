###### Class j$.time.zone.a (j$.time.zone.a)
.class public final Lj$/time/zone/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Externalizable;


# static fields
.field private static final serialVersionUID:J = -0x7b4f011483e5ac42L


# instance fields
.field public a:B

.field public b:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(BLjava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-byte p1, p0, Lj$/time/zone/a;->a:B

    iput-object p2, p0, Lj$/time/zone/a;->b:Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/io/DataInput;)J
    .registers 5

    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v0

    const/16 v1, 0xff

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_e

    invoke-interface {p0}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    return-wide v0

    :cond_e
    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v2

    and-int/2addr v2, v1

    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result p0

    and-int/2addr p0, v1

    shl-int/lit8 v0, v0, 0x10

    shl-int/lit8 v1, v2, 0x8

    add-int/2addr v0, v1

    add-int/2addr v0, p0

    int-to-long v0, v0

    const-wide/16 v2, 0x384

    mul-long v0, v0, v2

    const-wide v2, 0x110bc5000L

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public static b(Ljava/io/DataInput;)Lj$/time/x;
    .registers 3

    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v0

    const/16 v1, 0x7f

    if-ne v0, v1, :cond_11

    invoke-interface {p0}, Ljava/io/DataInput;->readInt()I

    move-result p0

    invoke-static {p0}, Lj$/time/x;->J(I)Lj$/time/x;

    move-result-object p0

    return-object p0

    :cond_11
    mul-int/lit16 v0, v0, 0x384

    invoke-static {v0}, Lj$/time/x;->J(I)Lj$/time/x;

    move-result-object p0

    return-object p0
.end method

.method public static c(JLjava/io/DataOutput;)V
    .registers 11

    const-wide v0, -0x110bc5000L

    const/16 v2, 0xff

    cmp-long v3, p0, v0

    if-ltz v3, :cond_38

    const-wide v0, 0x26cb5db00L

    cmp-long v3, p0, v0

    if-gez v3, :cond_38

    const-wide/16 v0, 0x384

    rem-long v3, p0, v0

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-nez v7, :cond_38

    const-wide v3, 0x110bc5000L

    add-long/2addr p0, v3

    div-long/2addr p0, v0

    long-to-int p1, p0

    ushr-int/lit8 p0, p1, 0x10

    and-int/2addr p0, v2

    invoke-interface {p2, p0}, Ljava/io/DataOutput;->writeByte(I)V

    ushr-int/lit8 p0, p1, 0x8

    and-int/2addr p0, v2

    invoke-interface {p2, p0}, Ljava/io/DataOutput;->writeByte(I)V

    and-int/lit16 p0, p1, 0xff

    invoke-interface {p2, p0}, Ljava/io/DataOutput;->writeByte(I)V

    return-void

    :cond_38
    invoke-interface {p2, v2}, Ljava/io/DataOutput;->writeByte(I)V

    invoke-interface {p2, p0, p1}, Ljava/io/DataOutput;->writeLong(J)V

    return-void
.end method

.method public static d(Lj$/time/x;Ljava/io/DataOutput;)V
    .registers 4

    iget p0, p0, Lj$/time/x;->b:I

    rem-int/lit16 v0, p0, 0x384

    const/16 v1, 0x7f

    if-nez v0, :cond_b

    div-int/lit16 v0, p0, 0x384

    goto :goto_d

    :cond_b
    const/16 v0, 0x7f

    :goto_d
    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    if-ne v0, v1, :cond_15

    invoke-interface {p1, p0}, Ljava/io/DataOutput;->writeInt(I)V

    :cond_15
    return-void
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/time/zone/a;->b:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public final readExternal(Ljava/io/ObjectInput;)V
    .registers 12

    invoke-interface {p1}, Ljava/io/ObjectInput;->readByte()B

    move-result v0

    iput-byte v0, p0, Lj$/time/zone/a;->a:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_54

    const/4 v1, 0x2

    if-eq v0, v1, :cond_30

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2a

    const/16 v1, 0x64

    if-ne v0, v1, :cond_22

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    new-instance v0, Lj$/time/zone/f;

    invoke-direct {v0, p1}, Lj$/time/zone/f;-><init>(Ljava/util/TimeZone;)V

    goto/16 :goto_c1

    :cond_22
    new-instance p1, Ljava/io/StreamCorruptedException;

    const-string v0, "Unknown serialized type"

    invoke-direct {p1, v0}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2a
    invoke-static {p1}, Lj$/time/zone/e;->a(Ljava/io/DataInput;)Lj$/time/zone/e;

    move-result-object v0

    goto/16 :goto_c1

    :cond_30
    sget v0, Lj$/time/zone/b;->e:I

    invoke-static {p1}, Lj$/time/zone/a;->a(Ljava/io/DataInput;)J

    move-result-wide v0

    invoke-static {p1}, Lj$/time/zone/a;->b(Ljava/io/DataInput;)Lj$/time/x;

    move-result-object v2

    invoke-static {p1}, Lj$/time/zone/a;->b(Ljava/io/DataInput;)Lj$/time/x;

    move-result-object p1

    invoke-virtual {v2, p1}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4c

    new-instance v3, Lj$/time/zone/b;

    invoke-direct {v3, v0, v1, v2, p1}, Lj$/time/zone/b;-><init>(JLj$/time/x;Lj$/time/x;)V

    move-object v0, v3

    goto/16 :goto_c1

    :cond_4c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Offsets must not be equal"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_54
    sget-object v0, Lj$/time/zone/f;->i:[J

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v2

    if-nez v2, :cond_5e

    move-object v5, v0

    goto :goto_61

    :cond_5e
    new-array v3, v2, [J

    move-object v5, v3

    :goto_61
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_63
    if-ge v4, v2, :cond_6e

    invoke-static {p1}, Lj$/time/zone/a;->a(Ljava/io/DataInput;)J

    move-result-wide v6

    aput-wide v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_63

    :cond_6e
    add-int/2addr v2, v1

    new-array v6, v2, [Lj$/time/x;

    const/4 v4, 0x0

    :goto_72
    if-ge v4, v2, :cond_7d

    invoke-static {p1}, Lj$/time/zone/a;->b(Ljava/io/DataInput;)Lj$/time/x;

    move-result-object v7

    aput-object v7, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_72

    :cond_7d
    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v2

    if-nez v2, :cond_85

    :goto_83
    move-object v7, v0

    goto :goto_88

    :cond_85
    new-array v0, v2, [J

    goto :goto_83

    :goto_88
    const/4 v0, 0x0

    :goto_89
    if-ge v0, v2, :cond_94

    invoke-static {p1}, Lj$/time/zone/a;->a(Ljava/io/DataInput;)J

    move-result-wide v8

    aput-wide v8, v7, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_89

    :cond_94
    add-int/2addr v2, v1

    new-array v8, v2, [Lj$/time/x;

    const/4 v0, 0x0

    :goto_98
    if-ge v0, v2, :cond_a3

    invoke-static {p1}, Lj$/time/zone/a;->b(Ljava/io/DataInput;)Lj$/time/x;

    move-result-object v1

    aput-object v1, v8, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_98

    :cond_a3
    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v0

    if-nez v0, :cond_ad

    sget-object v1, Lj$/time/zone/f;->j:[Lj$/time/zone/e;

    :goto_ab
    move-object v9, v1

    goto :goto_b0

    :cond_ad
    new-array v1, v0, [Lj$/time/zone/e;

    goto :goto_ab

    :goto_b0
    if-ge v3, v0, :cond_bb

    invoke-static {p1}, Lj$/time/zone/e;->a(Ljava/io/DataInput;)Lj$/time/zone/e;

    move-result-object v1

    aput-object v1, v9, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_b0

    :cond_bb
    new-instance v4, Lj$/time/zone/f;

    invoke-direct/range {v4 .. v9}, Lj$/time/zone/f;-><init>([J[Lj$/time/x;[J[Lj$/time/x;[Lj$/time/zone/e;)V

    move-object v0, v4

    :goto_c1
    iput-object v0, p0, Lj$/time/zone/a;->b:Ljava/lang/Object;

    return-void
.end method

.method public final writeExternal(Ljava/io/ObjectOutput;)V
    .registers 9

    iget-byte v0, p0, Lj$/time/zone/a;->a:B

    iget-object v1, p0, Lj$/time/zone/a;->b:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    const/4 v2, 0x1

    if-eq v0, v2, :cond_40

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2e

    const/4 v2, 0x3

    if-eq v0, v2, :cond_28

    const/16 v2, 0x64

    if-ne v0, v2, :cond_20

    check-cast v1, Lj$/time/zone/f;

    iget-object v0, v1, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeUTF(Ljava/lang/String;)V

    return-void

    :cond_20
    new-instance p1, Ljava/io/InvalidClassException;

    const-string v0, "Unknown serialized type"

    invoke-direct {p1, v0}, Ljava/io/InvalidClassException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_28
    check-cast v1, Lj$/time/zone/e;

    invoke-virtual {v1, p1}, Lj$/time/zone/e;->b(Ljava/io/DataOutput;)V

    return-void

    :cond_2e
    check-cast v1, Lj$/time/zone/b;

    iget-wide v2, v1, Lj$/time/zone/b;->a:J

    invoke-static {v2, v3, p1}, Lj$/time/zone/a;->c(JLjava/io/DataOutput;)V

    iget-object v0, v1, Lj$/time/zone/b;->c:Lj$/time/x;

    invoke-static {v0, p1}, Lj$/time/zone/a;->d(Lj$/time/x;Ljava/io/DataOutput;)V

    iget-object v0, v1, Lj$/time/zone/b;->d:Lj$/time/x;

    invoke-static {v0, p1}, Lj$/time/zone/a;->d(Lj$/time/x;Ljava/io/DataOutput;)V

    return-void

    :cond_40
    check-cast v1, Lj$/time/zone/f;

    iget-object v0, v1, Lj$/time/zone/f;->a:[J

    array-length v0, v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget-object v0, v1, Lj$/time/zone/f;->a:[J

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_4d
    if-ge v4, v2, :cond_57

    aget-wide v5, v0, v4

    invoke-static {v5, v6, p1}, Lj$/time/zone/a;->c(JLjava/io/DataOutput;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_4d

    :cond_57
    iget-object v0, v1, Lj$/time/zone/f;->b:[Lj$/time/x;

    array-length v2, v0

    const/4 v4, 0x0

    :goto_5b
    if-ge v4, v2, :cond_65

    aget-object v5, v0, v4

    invoke-static {v5, p1}, Lj$/time/zone/a;->d(Lj$/time/x;Ljava/io/DataOutput;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_5b

    :cond_65
    iget-object v0, v1, Lj$/time/zone/f;->c:[J

    array-length v0, v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget-object v0, v1, Lj$/time/zone/f;->c:[J

    array-length v2, v0

    const/4 v4, 0x0

    :goto_6f
    if-ge v4, v2, :cond_79

    aget-wide v5, v0, v4

    invoke-static {v5, v6, p1}, Lj$/time/zone/a;->c(JLjava/io/DataOutput;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_6f

    :cond_79
    iget-object v0, v1, Lj$/time/zone/f;->e:[Lj$/time/x;

    array-length v2, v0

    const/4 v4, 0x0

    :goto_7d
    if-ge v4, v2, :cond_87

    aget-object v5, v0, v4

    invoke-static {v5, p1}, Lj$/time/zone/a;->d(Lj$/time/x;Ljava/io/DataOutput;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_7d

    :cond_87
    iget-object v0, v1, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    array-length v0, v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget-object v0, v1, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    array-length v1, v0

    :goto_90
    if-ge v3, v1, :cond_9a

    aget-object v2, v0, v3

    invoke-virtual {v2, p1}, Lj$/time/zone/e;->b(Ljava/io/DataOutput;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_90

    :cond_9a
    return-void
.end method
