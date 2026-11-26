###### Class e7.b (e7.b)
.class public final Le7/b;
.super Ljava/lang/Object;


# instance fields
.field public a:Le7/b$a;

.field public b:Le7/b$a;

.field public c:Z

.field public d:J

.field public e:I

###### Class e7.b.a (e7.b$a)
.class public final Le7/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:J

.field public b:J

.field public c:J

.field public d:J

.field public e:J

.field public f:J

.field public final g:[Z

.field public h:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xf

    new-array v0, v0, [Z

    iput-object v0, p0, Le7/b$a;->g:[Z

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 6

    iget-wide v0, p0, Le7/b$a;->d:J

    const-wide/16 v2, 0xf

    cmp-long v4, v0, v2

    if-lez v4, :cond_e

    iget v0, p0, Le7/b$a;->h:I

    if-nez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final b(J)V
    .registers 15

    iget-wide v0, p0, Le7/b$a;->d:J

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1

    cmp-long v6, v0, v2

    if-nez v6, :cond_d

    iput-wide p1, p0, Le7/b$a;->a:J

    goto :goto_58

    :cond_d
    cmp-long v2, v0, v4

    if-nez v2, :cond_1c

    iget-wide v0, p0, Le7/b$a;->a:J

    sub-long v0, p1, v0

    iput-wide v0, p0, Le7/b$a;->b:J

    iput-wide v0, p0, Le7/b$a;->f:J

    iput-wide v4, p0, Le7/b$a;->e:J

    goto :goto_58

    :cond_1c
    iget-wide v2, p0, Le7/b$a;->c:J

    sub-long v2, p1, v2

    const-wide/16 v6, 0xf

    rem-long/2addr v0, v6

    long-to-int v1, v0

    iget-wide v6, p0, Le7/b$a;->b:J

    sub-long v6, v2, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    const-wide/32 v8, 0xf4240

    iget-object v0, p0, Le7/b$a;->g:[Z

    const/4 v10, 0x1

    cmp-long v11, v6, v8

    if-gtz v11, :cond_4d

    iget-wide v6, p0, Le7/b$a;->e:J

    add-long/2addr v6, v4

    iput-wide v6, p0, Le7/b$a;->e:J

    iget-wide v6, p0, Le7/b$a;->f:J

    add-long/2addr v6, v2

    iput-wide v6, p0, Le7/b$a;->f:J

    aget-boolean v2, v0, v1

    if-eqz v2, :cond_58

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    iget v0, p0, Le7/b$a;->h:I

    sub-int/2addr v0, v10

    iput v0, p0, Le7/b$a;->h:I

    goto :goto_58

    :cond_4d
    aget-boolean v2, v0, v1

    if-nez v2, :cond_58

    aput-boolean v10, v0, v1

    iget v0, p0, Le7/b$a;->h:I

    add-int/2addr v0, v10

    iput v0, p0, Le7/b$a;->h:I

    :cond_58
    :goto_58
    iget-wide v0, p0, Le7/b$a;->d:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Le7/b$a;->d:J

    iput-wide p1, p0, Le7/b$a;->c:J

    return-void
.end method

.method public final c()V
    .registers 3

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Le7/b$a;->d:J

    iput-wide v0, p0, Le7/b$a;->e:J

    iput-wide v0, p0, Le7/b$a;->f:J

    const/4 v0, 0x0

    iput v0, p0, Le7/b$a;->h:I

    iget-object v1, p0, Le7/b$a;->g:[Z

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([ZZ)V

    return-void
.end method
