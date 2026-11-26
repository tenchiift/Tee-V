###### Class j$.time.s (j$.time.s)
.class public final Lj$/time/s;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Externalizable;


# static fields
.field private static final serialVersionUID:J = -0x6aa27b45e4ddb74eL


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

    iput-byte p1, p0, Lj$/time/s;->a:B

    iput-object p2, p0, Lj$/time/s;->b:Ljava/lang/Object;

    return-void
.end method

.method public static a(BLjava/io/ObjectInput;)Ljava/lang/Object;
    .registers 8

    packed-switch p0, :pswitch_data_196

    new-instance p0, Ljava/io/StreamCorruptedException;

    const-string p1, "Unknown serialized type"

    invoke-direct {p0, p1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_b
    sget-object p0, Lj$/time/r;->d:Lj$/time/r;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p1

    or-int v1, p0, v0

    or-int/2addr v1, p1

    if-nez v1, :cond_21

    sget-object p0, Lj$/time/r;->d:Lj$/time/r;

    return-object p0

    :cond_21
    new-instance v1, Lj$/time/r;

    invoke-direct {v1, p0, v0, p1}, Lj$/time/r;-><init>(III)V

    return-object v1

    :pswitch_27
    sget p0, Lj$/time/n;->c:I

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result p0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result p1

    invoke-static {p0}, Lj$/time/l;->F(I)Lj$/time/l;

    move-result-object p0

    const-string v0, "month"

    invoke-static {p0, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    sget-object v0, Lj$/time/temporal/a;->DAY_OF_MONTH:Lj$/time/temporal/a;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    invoke-virtual {p0}, Lj$/time/l;->E()I

    move-result v0

    if-gt p1, v0, :cond_50

    new-instance v0, Lj$/time/n;

    invoke-virtual {p0}, Lj$/time/l;->getValue()I

    move-result p0

    invoke-direct {v0, p0, p1}, Lj$/time/n;-><init>(II)V

    return-object v0

    :cond_50
    new-instance v0, Lj$/time/a;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal value for DayOfMonth field, value "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is not valid for month "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_70
    sget p0, Lj$/time/w;->c:I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result p1

    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    int-to-long v1, p0

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    sget-object v0, Lj$/time/temporal/a;->MONTH_OF_YEAR:Lj$/time/temporal/a;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    new-instance v0, Lj$/time/w;

    invoke-direct {v0, p0, p1}, Lj$/time/w;-><init>(II)V

    return-object v0

    :pswitch_8c
    sget p0, Lj$/time/u;->b:I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    invoke-static {p0}, Lj$/time/u;->C(I)Lj$/time/u;

    move-result-object p0

    return-object p0

    :pswitch_97
    sget p0, Lj$/time/p;->c:I

    sget-object p0, Lj$/time/f;->d:Lj$/time/f;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v1

    invoke-static {p0, v0, v1}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object p0

    invoke-static {p1}, Lj$/time/j;->M(Ljava/io/DataInput;)Lj$/time/j;

    move-result-object v0

    invoke-static {p0, v0}, Lj$/time/h;->F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p0

    invoke-static {p1}, Lj$/time/x;->L(Ljava/io/DataInput;)Lj$/time/x;

    move-result-object p1

    new-instance v0, Lj$/time/p;

    invoke-direct {v0, p0, p1}, Lj$/time/p;-><init>(Lj$/time/h;Lj$/time/x;)V

    return-object v0

    :pswitch_bd
    sget p0, Lj$/time/q;->c:I

    invoke-static {p1}, Lj$/time/j;->M(Ljava/io/DataInput;)Lj$/time/j;

    move-result-object p0

    invoke-static {p1}, Lj$/time/x;->L(Ljava/io/DataInput;)Lj$/time/x;

    move-result-object p1

    new-instance v0, Lj$/time/q;

    invoke-direct {v0, p0, p1}, Lj$/time/q;-><init>(Lj$/time/j;Lj$/time/x;)V

    return-object v0

    :pswitch_cd
    invoke-static {p1}, Lj$/time/x;->L(Ljava/io/DataInput;)Lj$/time/x;

    move-result-object p0

    return-object p0

    :pswitch_d2
    sget p0, Lj$/time/y;->d:I

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lj$/time/ZoneId;->D(Ljava/lang/String;Z)Lj$/time/ZoneId;

    move-result-object p0

    return-object p0

    :pswitch_de
    sget-object p0, Lj$/time/h;->c:Lj$/time/h;

    sget-object p0, Lj$/time/f;->d:Lj$/time/f;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v1

    invoke-static {p0, v0, v1}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object p0

    invoke-static {p1}, Lj$/time/j;->M(Ljava/io/DataInput;)Lj$/time/j;

    move-result-object v0

    invoke-static {p0, v0}, Lj$/time/h;->F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p0

    invoke-static {p1}, Lj$/time/x;->L(Ljava/io/DataInput;)Lj$/time/x;

    move-result-object v0

    invoke-interface {p1}, Ljava/io/ObjectInput;->readByte()B

    move-result v1

    invoke-static {v1, p1}, Lj$/time/s;->a(BLjava/io/ObjectInput;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/time/ZoneId;

    const-string v1, "localDateTime"

    invoke-static {p0, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "offset"

    invoke-static {v0, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "zone"

    invoke-static {p1, v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    instance-of v1, p1, Lj$/time/x;

    if-eqz v1, :cond_12a

    invoke-virtual {v0, p1}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_122

    goto :goto_12a

    :cond_122
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ZoneId must match ZoneOffset"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_12a
    :goto_12a
    new-instance v1, Lj$/time/a0;

    invoke-direct {v1, p0, p1, v0}, Lj$/time/a0;-><init>(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)V

    return-object v1

    :pswitch_130
    sget-object p0, Lj$/time/h;->c:Lj$/time/h;

    sget-object p0, Lj$/time/f;->d:Lj$/time/f;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v1

    invoke-static {p0, v0, v1}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object p0

    invoke-static {p1}, Lj$/time/j;->M(Ljava/io/DataInput;)Lj$/time/j;

    move-result-object p1

    invoke-static {p0, p1}, Lj$/time/h;->F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p0

    return-object p0

    :pswitch_14d
    invoke-static {p1}, Lj$/time/j;->M(Ljava/io/DataInput;)Lj$/time/j;

    move-result-object p0

    return-object p0

    :pswitch_152
    sget-object p0, Lj$/time/f;->d:Lj$/time/f;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v0

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result p1

    invoke-static {p0, v0, p1}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object p0

    return-object p0

    :pswitch_165
    sget-object p0, Lj$/time/Instant;->c:Lj$/time/Instant;

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    int-to-long p0, p0

    invoke-static {v0, v1, p0, p1}, Lj$/time/Instant;->D(JJ)Lj$/time/Instant;

    move-result-object p0

    return-object p0

    :pswitch_175
    sget-object p0, Lj$/time/Duration;->c:Lj$/time/Duration;

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p0

    int-to-long p0, p0

    const-wide/32 v2, 0x3b9aca00

    invoke-static {p0, p1, v2, v3}, Lj$/com/android/tools/r8/a;->A(JJ)J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Lj$/com/android/tools/r8/a;->w(JJ)J

    move-result-wide v0

    invoke-static {p0, p1, v2, v3}, Lj$/com/android/tools/r8/a;->z(JJ)J

    move-result-wide p0

    long-to-int p1, p0

    invoke-static {v0, v1, p1}, Lj$/time/Duration;->i(JI)Lj$/time/Duration;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_196
    .packed-switch 0x1
        :pswitch_175
        :pswitch_165
        :pswitch_152
        :pswitch_14d
        :pswitch_130
        :pswitch_de
        :pswitch_d2
        :pswitch_cd
        :pswitch_bd
        :pswitch_97
        :pswitch_8c
        :pswitch_70
        :pswitch_27
        :pswitch_b
    .end packed-switch
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/time/s;->b:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public final readExternal(Ljava/io/ObjectInput;)V
    .registers 3

    invoke-interface {p1}, Ljava/io/ObjectInput;->readByte()B

    move-result v0

    iput-byte v0, p0, Lj$/time/s;->a:B

    invoke-static {v0, p1}, Lj$/time/s;->a(BLjava/io/ObjectInput;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lj$/time/s;->b:Ljava/lang/Object;

    return-void
.end method

.method public final writeExternal(Ljava/io/ObjectOutput;)V
    .registers 6

    iget-byte v0, p0, Lj$/time/s;->a:B

    iget-object v1, p0, Lj$/time/s;->b:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/io/ObjectOutput;->writeByte(I)V

    packed-switch v0, :pswitch_data_f2

    new-instance p1, Ljava/io/InvalidClassException;

    const-string v0, "Unknown serialized type"

    invoke-direct {p1, v0}, Ljava/io/InvalidClassException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_12
    check-cast v1, Lj$/time/r;

    iget v0, v1, Lj$/time/r;->a:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget v0, v1, Lj$/time/r;->b:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget v0, v1, Lj$/time/r;->c:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    return-void

    :pswitch_24
    check-cast v1, Lj$/time/n;

    iget v0, v1, Lj$/time/n;->a:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget v0, v1, Lj$/time/n;->b:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    return-void

    :pswitch_31
    check-cast v1, Lj$/time/w;

    iget v0, v1, Lj$/time/w;->a:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget v0, v1, Lj$/time/w;->b:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    return-void

    :pswitch_3e
    check-cast v1, Lj$/time/u;

    iget v0, v1, Lj$/time/u;->a:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    return-void

    :pswitch_46
    check-cast v1, Lj$/time/p;

    iget-object v0, v1, Lj$/time/p;->a:Lj$/time/h;

    iget-object v2, v0, Lj$/time/h;->a:Lj$/time/f;

    iget v3, v2, Lj$/time/f;->a:I

    invoke-interface {p1, v3}, Ljava/io/DataOutput;->writeInt(I)V

    iget-short v3, v2, Lj$/time/f;->b:S

    invoke-interface {p1, v3}, Ljava/io/DataOutput;->writeByte(I)V

    iget-short v2, v2, Lj$/time/f;->c:S

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeByte(I)V

    iget-object v0, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->R(Ljava/io/DataOutput;)V

    iget-object v0, v1, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {v0, p1}, Lj$/time/x;->M(Ljava/io/DataOutput;)V

    return-void

    :pswitch_66
    check-cast v1, Lj$/time/q;

    iget-object v0, v1, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->R(Ljava/io/DataOutput;)V

    iget-object v0, v1, Lj$/time/q;->b:Lj$/time/x;

    invoke-virtual {v0, p1}, Lj$/time/x;->M(Ljava/io/DataOutput;)V

    return-void

    :pswitch_73
    check-cast v1, Lj$/time/x;

    invoke-virtual {v1, p1}, Lj$/time/x;->M(Ljava/io/DataOutput;)V

    return-void

    :pswitch_79
    check-cast v1, Lj$/time/y;

    iget-object v0, v1, Lj$/time/y;->b:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeUTF(Ljava/lang/String;)V

    return-void

    :pswitch_81
    check-cast v1, Lj$/time/a0;

    iget-object v0, v1, Lj$/time/a0;->a:Lj$/time/h;

    iget-object v2, v0, Lj$/time/h;->a:Lj$/time/f;

    iget v3, v2, Lj$/time/f;->a:I

    invoke-interface {p1, v3}, Ljava/io/DataOutput;->writeInt(I)V

    iget-short v3, v2, Lj$/time/f;->b:S

    invoke-interface {p1, v3}, Ljava/io/DataOutput;->writeByte(I)V

    iget-short v2, v2, Lj$/time/f;->c:S

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeByte(I)V

    iget-object v0, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->R(Ljava/io/DataOutput;)V

    iget-object v0, v1, Lj$/time/a0;->b:Lj$/time/x;

    invoke-virtual {v0, p1}, Lj$/time/x;->M(Ljava/io/DataOutput;)V

    iget-object v0, v1, Lj$/time/a0;->c:Lj$/time/ZoneId;

    invoke-virtual {v0, p1}, Lj$/time/ZoneId;->G(Ljava/io/DataOutput;)V

    return-void

    :pswitch_a6
    check-cast v1, Lj$/time/h;

    iget-object v0, v1, Lj$/time/h;->a:Lj$/time/f;

    iget v2, v0, Lj$/time/f;->a:I

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeInt(I)V

    iget-short v2, v0, Lj$/time/f;->b:S

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeByte(I)V

    iget-short v0, v0, Lj$/time/f;->c:S

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget-object v0, v1, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->R(Ljava/io/DataOutput;)V

    return-void

    :pswitch_bf
    check-cast v1, Lj$/time/j;

    invoke-virtual {v1, p1}, Lj$/time/j;->R(Ljava/io/DataOutput;)V

    return-void

    :pswitch_c5
    check-cast v1, Lj$/time/f;

    iget v0, v1, Lj$/time/f;->a:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget-short v0, v1, Lj$/time/f;->b:S

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget-short v0, v1, Lj$/time/f;->c:S

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    return-void

    :pswitch_d7
    check-cast v1, Lj$/time/Instant;

    iget-wide v2, v1, Lj$/time/Instant;->a:J

    invoke-interface {p1, v2, v3}, Ljava/io/DataOutput;->writeLong(J)V

    iget v0, v1, Lj$/time/Instant;->b:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    return-void

    :pswitch_e4
    check-cast v1, Lj$/time/Duration;

    iget-wide v2, v1, Lj$/time/Duration;->a:J

    invoke-interface {p1, v2, v3}, Ljava/io/DataOutput;->writeLong(J)V

    iget v0, v1, Lj$/time/Duration;->b:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    return-void

    nop

    :pswitch_data_f2
    .packed-switch 0x1
        :pswitch_e4
        :pswitch_d7
        :pswitch_c5
        :pswitch_bf
        :pswitch_a6
        :pswitch_81
        :pswitch_79
        :pswitch_73
        :pswitch_66
        :pswitch_46
        :pswitch_3e
        :pswitch_31
        :pswitch_24
        :pswitch_12
    .end packed-switch
.end method
