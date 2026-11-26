###### Class wb.c (wb.c)
.class public final Lwb/c;
.super Lwb/b;


# instance fields
.field public b:Z


# direct methods
.method public constructor <init>(IZ)V
    .registers 3

    invoke-direct {p0}, Lwb/b;-><init>()V

    iput p1, p0, Lwb/b;->a:I

    iput-boolean p2, p0, Lwb/c;->b:Z

    return-void
.end method


# virtual methods
.method public final a()B
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final b()Z
    .registers 2

    iget-boolean v0, p0, Lwb/c;->b:Z

    return v0
.end method

.method public final c()F
    .registers 2

    iget-boolean v0, p0, Lwb/c;->b:Z

    if-eqz v0, :cond_7

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public final d()I
    .registers 2

    iget-boolean v0, p0, Lwb/c;->b:Z

    return v0
.end method

.method public final e()J
    .registers 3

    iget-boolean v0, p0, Lwb/c;->b:Z

    if-eqz v0, :cond_7

    const-wide/16 v0, 0x1

    return-wide v0

    :cond_7
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final f()Ljava/lang/String;
    .registers 2

    iget-boolean v0, p0, Lwb/c;->b:Z

    if-eqz v0, :cond_7

    const-string v0, "true"

    return-object v0

    :cond_7
    const-string v0, "false"

    return-object v0
.end method
