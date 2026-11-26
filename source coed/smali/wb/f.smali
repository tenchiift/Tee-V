###### Class wb.f (wb.f)
.class public final Lwb/f;
.super Lwb/b;


# instance fields
.field public b:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Lwb/b;-><init>()V

    iput p1, p0, Lwb/b;->a:I

    iput p2, p0, Lwb/f;->b:I

    return-void
.end method


# virtual methods
.method public final a()B
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public final b()Z
    .registers 2

    iget v0, p0, Lwb/f;->b:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final c()F
    .registers 2

    iget v0, p0, Lwb/f;->b:I

    int-to-float v0, v0

    return v0
.end method

.method public final d()I
    .registers 2

    iget v0, p0, Lwb/f;->b:I

    return v0
.end method

.method public final e()J
    .registers 3

    iget v0, p0, Lwb/f;->b:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public final f()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lwb/f;->b:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
