###### Class yc.g (yc.g)
.class public final Lyc/g;
.super Ljava/lang/Object;

# interfaces
.implements Lyc/h;


# static fields
.field public static final a:Lyc/g;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lyc/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lyc/g;->a:Lyc/g;

    return-void
.end method


# virtual methods
.method public final a()Lyc/g$a;
    .registers 4

    invoke-static {}, Lyc/e;->b()J

    move-result-wide v0

    new-instance v2, Lyc/g$a;

    invoke-direct {v2, v0, v1}, Lyc/g$a;-><init>(J)V

    return-object v2
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    sget v0, Lyc/e;->b:I

    const-string v0, "TimeSource(System.nanoTime())"

    return-object v0
.end method

###### Class yc.g.a (yc.g$a)
.class public final Lyc/g$a;
.super Ljava/lang/Object;

# interfaces
.implements Lyc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J


# direct methods
.method public synthetic constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lyc/g$a;->a:J

    return-void
.end method

.method public static b(J)J
    .registers 10

    invoke-static {}, Lyc/e;->b()J

    move-result-wide v0

    sget-object v2, Lyc/d;->b:Lyc/d;

    const-wide/16 v3, 0x1

    sub-long v5, p0, v3

    or-long/2addr v3, v5

    const-wide v5, 0x7fffffffffffffffL

    cmp-long v7, v3, v5

    if-nez v7, :cond_1d

    invoke-static {p0, p1}, La1/h;->m(J)J

    move-result-wide p0

    invoke-static {p0, p1}, Lyc/b;->h(J)J

    move-result-wide p0

    return-wide p0

    :cond_1d
    invoke-static {v0, v1, p0, p1, v2}, La1/h;->p(JJLyc/d;)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public final a()J
    .registers 3

    iget-wide v0, p0, Lyc/g$a;->a:J

    invoke-static {v0, v1}, Lyc/g$a;->b(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 15

    check-cast p1, Lyc/a;

    instance-of v0, p1, Lyc/g$a;

    iget-wide v1, p0, Lyc/g$a;->a:J

    if-eqz v0, :cond_46

    check-cast p1, Lyc/g$a;

    iget-wide v3, p1, Lyc/g$a;->a:J

    sget p1, Lyc/e;->b:I

    sget-object p1, Lyc/d;->b:Lyc/d;

    const-wide/16 v5, 0x1

    sub-long v7, v3, v5

    or-long/2addr v7, v5

    const-wide/16 v9, 0x0

    const-wide v11, 0x7fffffffffffffffL

    cmp-long v0, v7, v11

    if-nez v0, :cond_31

    cmp-long p1, v1, v3

    if-nez p1, :cond_28

    sget p1, Lyc/b;->d:I

    move-wide v0, v9

    goto :goto_41

    :cond_28
    invoke-static {v3, v4}, La1/h;->m(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Lyc/b;->h(J)J

    move-result-wide v0

    goto :goto_41

    :cond_31
    sub-long v7, v1, v5

    or-long/2addr v5, v7

    cmp-long v0, v5, v11

    if-nez v0, :cond_3d

    invoke-static {v1, v2}, La1/h;->m(J)J

    move-result-wide v0

    goto :goto_41

    :cond_3d
    invoke-static {v1, v2, v3, v4, p1}, La1/h;->p(JJLyc/d;)J

    move-result-wide v0

    :goto_41
    invoke-static {v0, v1, v9, v10}, Lyc/b;->c(JJ)I

    move-result p1

    return p1

    :cond_46
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Subtracting or comparing time marks from different time sources is not possible: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ValueTimeMark(reading="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " and "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Lyc/g$a;

    if-nez v0, :cond_5

    goto :goto_f

    :cond_5
    check-cast p1, Lyc/g$a;

    iget-wide v0, p1, Lyc/g$a;->a:J

    iget-wide v2, p0, Lyc/g$a;->a:J

    cmp-long p1, v2, v0

    if-eqz p1, :cond_11

    :goto_f
    const/4 p1, 0x0

    return p1

    :cond_11
    const/4 p1, 0x1

    return p1
.end method

.method public final hashCode()I
    .registers 6

    const/16 v0, 0x20

    iget-wide v1, p0, Lyc/g$a;->a:J

    ushr-long v3, v1, v0

    xor-long/2addr v1, v3

    long-to-int v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ValueTimeMark(reading="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lyc/g$a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
