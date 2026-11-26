###### Class x4.e (x4.e)
.class public final Lx4/e;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:Z

.field public d:I

.field public e:Z

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:F

.field public l:Ljava/lang/String;

.field public m:Landroid/text/Layout$Alignment;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lx4/e;->f:I

    iput v0, p0, Lx4/e;->g:I

    iput v0, p0, Lx4/e;->h:I

    iput v0, p0, Lx4/e;->i:I

    iput v0, p0, Lx4/e;->j:I

    return-void
.end method


# virtual methods
.method public final a(Lx4/e;)V
    .registers 5

    if-eqz p1, :cond_5c

    iget-boolean v0, p0, Lx4/e;->c:Z

    const/4 v1, 0x1

    if-nez v0, :cond_11

    iget-boolean v0, p1, Lx4/e;->c:Z

    if-eqz v0, :cond_11

    iget v0, p1, Lx4/e;->b:I

    iput v0, p0, Lx4/e;->b:I

    iput-boolean v1, p0, Lx4/e;->c:Z

    :cond_11
    iget v0, p0, Lx4/e;->h:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1a

    iget v0, p1, Lx4/e;->h:I

    iput v0, p0, Lx4/e;->h:I

    :cond_1a
    iget v0, p0, Lx4/e;->i:I

    if-ne v0, v2, :cond_22

    iget v0, p1, Lx4/e;->i:I

    iput v0, p0, Lx4/e;->i:I

    :cond_22
    iget-object v0, p0, Lx4/e;->a:Ljava/lang/String;

    if-nez v0, :cond_2a

    iget-object v0, p1, Lx4/e;->a:Ljava/lang/String;

    iput-object v0, p0, Lx4/e;->a:Ljava/lang/String;

    :cond_2a
    iget v0, p0, Lx4/e;->f:I

    if-ne v0, v2, :cond_32

    iget v0, p1, Lx4/e;->f:I

    iput v0, p0, Lx4/e;->f:I

    :cond_32
    iget v0, p0, Lx4/e;->g:I

    if-ne v0, v2, :cond_3a

    iget v0, p1, Lx4/e;->g:I

    iput v0, p0, Lx4/e;->g:I

    :cond_3a
    iget-object v0, p0, Lx4/e;->m:Landroid/text/Layout$Alignment;

    if-nez v0, :cond_42

    iget-object v0, p1, Lx4/e;->m:Landroid/text/Layout$Alignment;

    iput-object v0, p0, Lx4/e;->m:Landroid/text/Layout$Alignment;

    :cond_42
    iget v0, p0, Lx4/e;->j:I

    if-ne v0, v2, :cond_4e

    iget v0, p1, Lx4/e;->j:I

    iput v0, p0, Lx4/e;->j:I

    iget v0, p1, Lx4/e;->k:F

    iput v0, p0, Lx4/e;->k:F

    :cond_4e
    iget-boolean v0, p0, Lx4/e;->e:Z

    if-nez v0, :cond_5c

    iget-boolean v0, p1, Lx4/e;->e:Z

    if-eqz v0, :cond_5c

    iget p1, p1, Lx4/e;->d:I

    iput p1, p0, Lx4/e;->d:I

    iput-boolean v1, p0, Lx4/e;->e:Z

    :cond_5c
    return-void
.end method
