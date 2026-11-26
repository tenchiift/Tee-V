###### Class c4.g0 (c4.g0)
.class public interface abstract Lc4/g0;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a([J)[J
.end method

###### Class c4.g0.a (c4.g0$a)
.class public final Lc4/g0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/g0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:J

.field public final c:J

.field public final d:J

.field public final e:La4/b;


# direct methods
.method public constructor <init>(JJJJLa4/b;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lc4/g0$a;->a:J

    iput-wide p3, p0, Lc4/g0$a;->b:J

    iput-wide p5, p0, Lc4/g0$a;->c:J

    iput-wide p7, p0, Lc4/g0$a;->d:J

    iput-object p9, p0, Lc4/g0$a;->e:La4/b;

    return-void
.end method


# virtual methods
.method public final a([J)[J
    .registers 11

    const/4 v0, 0x2

    if-eqz p1, :cond_6

    array-length v1, p1

    if-ge v1, v0, :cond_8

    :cond_6
    new-array p1, v0, [J

    :cond_8
    iget-object v0, p0, Lc4/g0$a;->e:La4/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iget-wide v2, p0, Lc4/g0$a;->c:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lc4/g0$a;->b:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    iget-wide v4, p0, Lc4/g0$a;->a:J

    iget-wide v6, p0, Lc4/g0$a;->d:J

    cmp-long v8, v6, v2

    if-eqz v8, :cond_2e

    sub-long v2, v0, v6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    :cond_2e
    const/4 v2, 0x0

    aput-wide v4, p1, v2

    const/4 v2, 0x1

    aput-wide v0, p1, v2

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_33

    const-class v2, Lc4/g0$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_33

    :cond_10
    check-cast p1, Lc4/g0$a;

    iget-wide v2, p1, Lc4/g0$a;->a:J

    iget-wide v4, p0, Lc4/g0$a;->a:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_33

    iget-wide v2, p1, Lc4/g0$a;->b:J

    iget-wide v4, p0, Lc4/g0$a;->b:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_33

    iget-wide v2, p1, Lc4/g0$a;->c:J

    iget-wide v4, p0, Lc4/g0$a;->c:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_33

    iget-wide v2, p1, Lc4/g0$a;->d:J

    iget-wide v4, p0, Lc4/g0$a;->d:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_33

    return v0

    :cond_33
    :goto_33
    return v1
.end method

.method public final hashCode()I
    .registers 4

    iget-wide v0, p0, Lc4/g0$a;->a:J

    long-to-int v1, v0

    const/16 v0, 0x20f

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lc4/g0$a;->b:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lc4/g0$a;->c:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lc4/g0$a;->d:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    return v0
.end method

###### Class c4.g0.b (c4.g0$b)
.class public final Lc4/g0$b;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/g0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:J

.field public final b:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lc4/g0$b;->a:J

    iput-wide p3, p0, Lc4/g0$b;->b:J

    return-void
.end method


# virtual methods
.method public final a([J)[J
    .registers 5

    const/4 v0, 0x2

    if-eqz p1, :cond_6

    array-length v1, p1

    if-ge v1, v0, :cond_8

    :cond_6
    new-array p1, v0, [J

    :cond_8
    const/4 v0, 0x0

    iget-wide v1, p0, Lc4/g0$b;->a:J

    aput-wide v1, p1, v0

    const/4 v0, 0x1

    iget-wide v1, p0, Lc4/g0$b;->b:J

    aput-wide v1, p1, v0

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_23

    const-class v2, Lc4/g0$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_23

    :cond_10
    check-cast p1, Lc4/g0$b;

    iget-wide v2, p1, Lc4/g0$b;->a:J

    iget-wide v4, p0, Lc4/g0$b;->a:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_23

    iget-wide v2, p1, Lc4/g0$b;->b:J

    iget-wide v4, p0, Lc4/g0$b;->b:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_23

    return v0

    :cond_23
    :goto_23
    return v1
.end method

.method public final hashCode()I
    .registers 4

    iget-wide v0, p0, Lc4/g0$b;->a:J

    long-to-int v1, v0

    const/16 v0, 0x20f

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lc4/g0$b;->b:J

    long-to-int v2, v1

    add-int/2addr v0, v2

    return v0
.end method
