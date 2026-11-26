###### Class r5.f (r5.f)
.class public final Lr5/f;
.super Ljava/lang/Object;

# interfaces
.implements Lr5/e;


# instance fields
.field public final a:[J

.field public final b:[J

.field public final c:J

.field public final d:J


# direct methods
.method public constructor <init>([J[JJJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr5/f;->a:[J

    iput-object p2, p0, Lr5/f;->b:[J

    iput-wide p3, p0, Lr5/f;->c:J

    iput-wide p5, p0, Lr5/f;->d:J

    return-void
.end method


# virtual methods
.method public final a(J)J
    .registers 5

    iget-object v0, p0, Lr5/f;->b:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Ld7/j0;->f([JJZ)I

    move-result p1

    iget-object p2, p0, Lr5/f;->a:[J

    aget-wide p1, p2, p1

    return-wide p1
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Lr5/f;->c:J

    return-wide v0
.end method

.method public final g(J)Ll5/u$a;
    .registers 12

    iget-object v0, p0, Lr5/f;->a:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Ld7/j0;->f([JJZ)I

    move-result v2

    new-instance v3, Ll5/v;

    aget-wide v4, v0, v2

    iget-object v6, p0, Lr5/f;->b:[J

    aget-wide v7, v6, v2

    invoke-direct {v3, v4, v5, v7, v8}, Ll5/v;-><init>(JJ)V

    cmp-long v7, v4, p1

    if-gez v7, :cond_2b

    array-length p1, v0

    sub-int/2addr p1, v1

    if-ne v2, p1, :cond_1b

    goto :goto_2b

    :cond_1b
    new-instance p1, Ll5/v;

    add-int/2addr v2, v1

    aget-wide v4, v0, v2

    aget-wide v0, v6, v2

    invoke-direct {p1, v4, v5, v0, v1}, Ll5/v;-><init>(JJ)V

    new-instance p2, Ll5/u$a;

    invoke-direct {p2, v3, p1}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p2

    :cond_2b
    :goto_2b
    new-instance p1, Ll5/u$a;

    invoke-direct {p1, v3, v3}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p1
.end method

.method public final h()J
    .registers 3

    iget-wide v0, p0, Lr5/f;->d:J

    return-wide v0
.end method
