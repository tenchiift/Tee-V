###### Class u4.d (u4.d)
.class public final Lu4/d;
.super Ljava/lang/Object;

# interfaces
.implements Lu4/e;


# instance fields
.field public final a:J

.field public final b:Lu4/e;

.field public final c:J


# direct methods
.method public constructor <init>(Lu4/e;ZJJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu4/d;->b:Lu4/e;

    iput-wide p3, p0, Lu4/d;->a:J

    if-eqz p2, :cond_a

    goto :goto_c

    :cond_a
    const-wide/16 p3, 0x0

    :goto_c
    add-long/2addr p3, p5

    iput-wide p3, p0, Lu4/d;->c:J

    return-void
.end method


# virtual methods
.method public final a(J)I
    .registers 5

    iget-wide v0, p0, Lu4/d;->c:J

    sub-long/2addr p1, v0

    iget-object v0, p0, Lu4/d;->b:Lu4/e;

    invoke-interface {v0, p1, p2}, Lu4/e;->a(J)I

    move-result p1

    return p1
.end method

.method public final b(J)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lu4/b;",
            ">;"
        }
    .end annotation

    iget-wide v0, p0, Lu4/d;->c:J

    sub-long/2addr p1, v0

    iget-object v0, p0, Lu4/d;->b:Lu4/e;

    invoke-interface {v0, p1, p2}, Lu4/e;->b(J)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final d(I)J
    .registers 6

    iget-object v0, p0, Lu4/d;->b:Lu4/e;

    invoke-interface {v0, p1}, Lu4/e;->d(I)J

    move-result-wide v0

    iget-wide v2, p0, Lu4/d;->c:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final e()I
    .registers 2

    iget-object v0, p0, Lu4/d;->b:Lu4/e;

    invoke-interface {v0}, Lu4/e;->e()I

    move-result v0

    return v0
.end method
