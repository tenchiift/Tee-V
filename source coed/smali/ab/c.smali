###### Class ab.c (ab.c)
.class public final Lab/c;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:Lza/a;

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Lza/l;

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Z

.field public n:I

.field public o:Z

.field public p:I

.field public q:I

.field public r:Z

.field public s:Z

.field public t:Lza/h;

.field public u:F

.field public v:Z

.field public w:Z


# virtual methods
.method public final a()Z
    .registers 2

    iget v0, p0, Lab/c;->a:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final b()Z
    .registers 3

    iget v0, p0, Lab/c;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method
