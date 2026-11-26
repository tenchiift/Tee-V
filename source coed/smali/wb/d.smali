###### Class wb.d (wb.d)
.class public final Lwb/d;
.super Lwb/b;


# instance fields
.field public b:D


# direct methods
.method public constructor <init>(ID)V
    .registers 4

    invoke-direct {p0}, Lwb/b;-><init>()V

    iput p1, p0, Lwb/b;->a:I

    iput-wide p2, p0, Lwb/d;->b:D

    return-void
.end method


# virtual methods
.method public final a()B
    .registers 2

    const/4 v0, 0x5

    return v0
.end method

.method public final b()Z
    .registers 6

    iget-wide v0, p0, Lwb/d;->b:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final c()F
    .registers 3

    iget-wide v0, p0, Lwb/d;->b:D

    double-to-float v0, v0

    return v0
.end method

.method public final d()I
    .registers 3

    iget-wide v0, p0, Lwb/d;->b:D

    double-to-int v0, v0

    return v0
.end method

.method public final e()J
    .registers 3

    iget-wide v0, p0, Lwb/d;->b:D

    double-to-long v0, v0

    return-wide v0
.end method

.method public final f()Ljava/lang/String;
    .registers 3

    iget-wide v0, p0, Lwb/d;->b:D

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
