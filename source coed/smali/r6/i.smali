###### Class r6.i (r6.i)
.class public abstract Lr6/i;
.super Lf5/i;

# interfaces
.implements Lr6/d;


# instance fields
.field public d:Lr6/d;

.field public e:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lf5/i;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(J)I
    .registers 6

    iget-object v0, p0, Lr6/i;->d:Lr6/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v1, p0, Lr6/i;->e:J

    sub-long/2addr p1, v1

    invoke-interface {v0, p1, p2}, Lr6/d;->a(J)I

    move-result p1

    return p1
.end method

.method public final b(J)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lr6/i;->d:Lr6/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v1, p0, Lr6/i;->e:J

    sub-long/2addr p1, v1

    invoke-interface {v0, p1, p2}, Lr6/d;->b(J)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final d(I)J
    .registers 6

    iget-object v0, p0, Lr6/i;->d:Lr6/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p1}, Lr6/d;->d(I)J

    move-result-wide v0

    iget-wide v2, p0, Lr6/i;->e:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final e()I
    .registers 2

    iget-object v0, p0, Lr6/i;->d:Lr6/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Lr6/d;->e()I

    move-result v0

    return v0
.end method

.method public final f()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lf5/a;->a:I

    const/4 v0, 0x0

    iput-object v0, p0, Lr6/i;->d:Lr6/d;

    return-void
.end method
