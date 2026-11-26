###### Class wb.e (wb.e)
.class public final Lwb/e;
.super Lwb/b;


# instance fields
.field public b:F


# direct methods
.method public constructor <init>(IF)V
    .registers 3

    invoke-direct {p0}, Lwb/b;-><init>()V

    iput p1, p0, Lwb/b;->a:I

    iput p2, p0, Lwb/e;->b:F

    return-void
.end method


# virtual methods
.method public final a()B
    .registers 2

    const/4 v0, 0x3

    return v0
.end method

.method public final b()Z
    .registers 3

    iget v0, p0, Lwb/e;->b:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public final c()F
    .registers 2

    iget v0, p0, Lwb/e;->b:F

    return v0
.end method

.method public final d()I
    .registers 2

    iget v0, p0, Lwb/e;->b:F

    float-to-int v0, v0

    return v0
.end method

.method public final e()J
    .registers 3

    iget v0, p0, Lwb/e;->b:F

    float-to-long v0, v0

    return-wide v0
.end method

.method public final f()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lwb/e;->b:F

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
