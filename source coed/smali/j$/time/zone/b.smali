###### Class j$.time.zone.b (j$.time.zone.b)
.class public final Lj$/time/zone/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/io/Serializable;


# static fields
.field public static final synthetic e:I = 0x0

.field private static final serialVersionUID:J = -0x60654e82b3c68362L


# instance fields
.field public final a:J

.field public final b:Lj$/time/h;

.field public final c:Lj$/time/x;

.field public final d:Lj$/time/x;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lj$/time/zone/b;

    return-void
.end method

.method public constructor <init>(JLj$/time/x;Lj$/time/x;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lj$/time/zone/b;->a:J

    const/4 v0, 0x0

    invoke-static {p1, p2, v0, p3}, Lj$/time/h;->G(JILj$/time/x;)Lj$/time/h;

    move-result-object p1

    iput-object p1, p0, Lj$/time/zone/b;->b:Lj$/time/h;

    iput-object p3, p0, Lj$/time/zone/b;->c:Lj$/time/x;

    iput-object p4, p0, Lj$/time/zone/b;->d:Lj$/time/x;

    return-void
.end method

.method public constructor <init>(Lj$/time/h;Lj$/time/x;Lj$/time/x;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2}, Lj$/com/android/tools/r8/a;->s(Lj$/time/chrono/e;Lj$/time/x;)J

    move-result-wide v0

    iput-wide v0, p0, Lj$/time/zone/b;->a:J

    iput-object p1, p0, Lj$/time/zone/b;->b:Lj$/time/h;

    iput-object p2, p0, Lj$/time/zone/b;->c:Lj$/time/x;

    iput-object p3, p0, Lj$/time/zone/b;->d:Lj$/time/x;

    return-void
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

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lj$/time/zone/a;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 6

    check-cast p1, Lj$/time/zone/b;

    iget-wide v0, p0, Lj$/time/zone/b;->a:J

    iget-wide v2, p1, Lj$/time/zone/b;->a:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj$/time/zone/b;

    const/4 v2, 0x0

    if-eqz v1, :cond_28

    check-cast p1, Lj$/time/zone/b;

    iget-wide v3, p0, Lj$/time/zone/b;->a:J

    iget-wide v5, p1, Lj$/time/zone/b;->a:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_28

    iget-object v1, p0, Lj$/time/zone/b;->c:Lj$/time/x;

    iget-object v3, p1, Lj$/time/zone/b;->c:Lj$/time/x;

    invoke-virtual {v1, v3}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    iget-object v1, p0, Lj$/time/zone/b;->d:Lj$/time/x;

    iget-object p1, p1, Lj$/time/zone/b;->d:Lj$/time/x;

    invoke-virtual {v1, p1}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    return v0

    :cond_28
    return v2
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lj$/time/zone/b;->b:Lj$/time/h;

    invoke-virtual {v0}, Lj$/time/h;->hashCode()I

    move-result v0

    iget-object v1, p0, Lj$/time/zone/b;->c:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    xor-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/b;->d:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final i()Z
    .registers 3

    iget-object v0, p0, Lj$/time/zone/b;->d:Lj$/time/x;

    iget v0, v0, Lj$/time/x;->b:I

    iget-object v1, p0, Lj$/time/zone/b;->c:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    if-le v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Transition["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lj$/time/zone/b;->i()Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v1, "Gap"

    goto :goto_12

    :cond_10
    const-string v1, "Overlap"

    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/b;->b:Lj$/time/h;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/b;->c:Lj$/time/x;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lj$/time/zone/b;->d:Lj$/time/x;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
