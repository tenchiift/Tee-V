###### Class y6.f (y6.f)
.class public final Ly6/f;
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

.field public m:I

.field public n:I

.field public o:Landroid/text/Layout$Alignment;

.field public p:Landroid/text/Layout$Alignment;

.field public q:I

.field public r:Ly6/b;

.field public s:F


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Ly6/f;->f:I

    iput v0, p0, Ly6/f;->g:I

    iput v0, p0, Ly6/f;->h:I

    iput v0, p0, Ly6/f;->i:I

    iput v0, p0, Ly6/f;->j:I

    iput v0, p0, Ly6/f;->m:I

    iput v0, p0, Ly6/f;->n:I

    iput v0, p0, Ly6/f;->q:I

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Ly6/f;->s:F

    return-void
.end method


# virtual methods
.method public final a(Ly6/f;)V
    .registers 6

    if-eqz p1, :cond_99

    iget-boolean v0, p0, Ly6/f;->c:Z

    const/4 v1, 0x1

    if-nez v0, :cond_11

    iget-boolean v0, p1, Ly6/f;->c:Z

    if-eqz v0, :cond_11

    iget v0, p1, Ly6/f;->b:I

    iput v0, p0, Ly6/f;->b:I

    iput-boolean v1, p0, Ly6/f;->c:Z

    :cond_11
    iget v0, p0, Ly6/f;->h:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1a

    iget v0, p1, Ly6/f;->h:I

    iput v0, p0, Ly6/f;->h:I

    :cond_1a
    iget v0, p0, Ly6/f;->i:I

    if-ne v0, v2, :cond_22

    iget v0, p1, Ly6/f;->i:I

    iput v0, p0, Ly6/f;->i:I

    :cond_22
    iget-object v0, p0, Ly6/f;->a:Ljava/lang/String;

    if-nez v0, :cond_2c

    iget-object v0, p1, Ly6/f;->a:Ljava/lang/String;

    if-eqz v0, :cond_2c

    iput-object v0, p0, Ly6/f;->a:Ljava/lang/String;

    :cond_2c
    iget v0, p0, Ly6/f;->f:I

    if-ne v0, v2, :cond_34

    iget v0, p1, Ly6/f;->f:I

    iput v0, p0, Ly6/f;->f:I

    :cond_34
    iget v0, p0, Ly6/f;->g:I

    if-ne v0, v2, :cond_3c

    iget v0, p1, Ly6/f;->g:I

    iput v0, p0, Ly6/f;->g:I

    :cond_3c
    iget v0, p0, Ly6/f;->n:I

    if-ne v0, v2, :cond_44

    iget v0, p1, Ly6/f;->n:I

    iput v0, p0, Ly6/f;->n:I

    :cond_44
    iget-object v0, p0, Ly6/f;->o:Landroid/text/Layout$Alignment;

    if-nez v0, :cond_4e

    iget-object v0, p1, Ly6/f;->o:Landroid/text/Layout$Alignment;

    if-eqz v0, :cond_4e

    iput-object v0, p0, Ly6/f;->o:Landroid/text/Layout$Alignment;

    :cond_4e
    iget-object v0, p0, Ly6/f;->p:Landroid/text/Layout$Alignment;

    if-nez v0, :cond_58

    iget-object v0, p1, Ly6/f;->p:Landroid/text/Layout$Alignment;

    if-eqz v0, :cond_58

    iput-object v0, p0, Ly6/f;->p:Landroid/text/Layout$Alignment;

    :cond_58
    iget v0, p0, Ly6/f;->q:I

    if-ne v0, v2, :cond_60

    iget v0, p1, Ly6/f;->q:I

    iput v0, p0, Ly6/f;->q:I

    :cond_60
    iget v0, p0, Ly6/f;->j:I

    if-ne v0, v2, :cond_6c

    iget v0, p1, Ly6/f;->j:I

    iput v0, p0, Ly6/f;->j:I

    iget v0, p1, Ly6/f;->k:F

    iput v0, p0, Ly6/f;->k:F

    :cond_6c
    iget-object v0, p0, Ly6/f;->r:Ly6/b;

    if-nez v0, :cond_74

    iget-object v0, p1, Ly6/f;->r:Ly6/b;

    iput-object v0, p0, Ly6/f;->r:Ly6/b;

    :cond_74
    iget v0, p0, Ly6/f;->s:F

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v0, v0, v3

    if-nez v0, :cond_81

    iget v0, p1, Ly6/f;->s:F

    iput v0, p0, Ly6/f;->s:F

    :cond_81
    iget-boolean v0, p0, Ly6/f;->e:Z

    if-nez v0, :cond_8f

    iget-boolean v0, p1, Ly6/f;->e:Z

    if-eqz v0, :cond_8f

    iget v0, p1, Ly6/f;->d:I

    iput v0, p0, Ly6/f;->d:I

    iput-boolean v1, p0, Ly6/f;->e:Z

    :cond_8f
    iget v0, p0, Ly6/f;->m:I

    if-ne v0, v2, :cond_99

    iget p1, p1, Ly6/f;->m:I

    if-eq p1, v2, :cond_99

    iput p1, p0, Ly6/f;->m:I

    :cond_99
    return-void
.end method
