###### Class r6.a (r6.a)
.class public final Lr6/a;
.super Ljava/lang/Object;


# static fields
.field public static final r:Lr6/a;


# instance fields
.field public final a:Ljava/lang/CharSequence;

.field public final b:Landroid/text/Layout$Alignment;

.field public final c:Landroid/text/Layout$Alignment;

.field public final d:Landroid/graphics/Bitmap;

.field public final e:F

.field public final f:I

.field public final g:I

.field public final h:F

.field public final i:I

.field public final j:F

.field public final k:F

.field public final l:Z

.field public final m:I

.field public final n:I

.field public final o:F

.field public final p:I

.field public final q:F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lr6/a$a;

    invoke-direct {v0}, Lr6/a$a;-><init>()V

    const-string v1, ""

    iput-object v1, v0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    invoke-virtual {v0}, Lr6/a$a;->a()Lr6/a;

    move-result-object v0

    sput-object v0, Lr6/a;->r:Lr6/a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;Landroid/text/Layout$Alignment;Landroid/graphics/Bitmap;FIIFIIFFFZIIF)V
    .registers 19

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_9

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_11

    :cond_9
    if-nez p4, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-static {v0}, Ld7/a;->b(Z)V

    :goto_11
    instance-of v0, p1, Landroid/text/Spanned;

    if-eqz v0, :cond_1c

    invoke-static {p1}, Landroid/text/SpannedString;->valueOf(Ljava/lang/CharSequence;)Landroid/text/SpannedString;

    move-result-object p1

    iput-object p1, p0, Lr6/a;->a:Ljava/lang/CharSequence;

    goto :goto_28

    :cond_1c
    if-eqz p1, :cond_25

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lr6/a;->a:Ljava/lang/CharSequence;

    goto :goto_28

    :cond_25
    const/4 p1, 0x0

    iput-object p1, p0, Lr6/a;->a:Ljava/lang/CharSequence;

    :goto_28
    iput-object p2, p0, Lr6/a;->b:Landroid/text/Layout$Alignment;

    iput-object p3, p0, Lr6/a;->c:Landroid/text/Layout$Alignment;

    iput-object p4, p0, Lr6/a;->d:Landroid/graphics/Bitmap;

    iput p5, p0, Lr6/a;->e:F

    iput p6, p0, Lr6/a;->f:I

    iput p7, p0, Lr6/a;->g:I

    iput p8, p0, Lr6/a;->h:F

    iput p9, p0, Lr6/a;->i:I

    iput p12, p0, Lr6/a;->j:F

    iput p13, p0, Lr6/a;->k:F

    iput-boolean p14, p0, Lr6/a;->l:Z

    move/from16 p1, p15

    iput p1, p0, Lr6/a;->m:I

    iput p10, p0, Lr6/a;->n:I

    iput p11, p0, Lr6/a;->o:F

    move/from16 p1, p16

    iput p1, p0, Lr6/a;->p:I

    move/from16 p1, p17

    iput p1, p0, Lr6/a;->q:F

    return-void
.end method


# virtual methods
.method public final a()Lr6/a$a;
    .registers 3

    new-instance v0, Lr6/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lr6/a;->a:Ljava/lang/CharSequence;

    iput-object v1, v0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    iget-object v1, p0, Lr6/a;->d:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lr6/a$a;->b:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lr6/a;->b:Landroid/text/Layout$Alignment;

    iput-object v1, v0, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    iget-object v1, p0, Lr6/a;->c:Landroid/text/Layout$Alignment;

    iput-object v1, v0, Lr6/a$a;->d:Landroid/text/Layout$Alignment;

    iget v1, p0, Lr6/a;->e:F

    iput v1, v0, Lr6/a$a;->e:F

    iget v1, p0, Lr6/a;->f:I

    iput v1, v0, Lr6/a$a;->f:I

    iget v1, p0, Lr6/a;->g:I

    iput v1, v0, Lr6/a$a;->g:I

    iget v1, p0, Lr6/a;->h:F

    iput v1, v0, Lr6/a$a;->h:F

    iget v1, p0, Lr6/a;->i:I

    iput v1, v0, Lr6/a$a;->i:I

    iget v1, p0, Lr6/a;->n:I

    iput v1, v0, Lr6/a$a;->j:I

    iget v1, p0, Lr6/a;->o:F

    iput v1, v0, Lr6/a$a;->k:F

    iget v1, p0, Lr6/a;->j:F

    iput v1, v0, Lr6/a$a;->l:F

    iget v1, p0, Lr6/a;->k:F

    iput v1, v0, Lr6/a$a;->m:F

    iget-boolean v1, p0, Lr6/a;->l:Z

    iput-boolean v1, v0, Lr6/a$a;->n:Z

    iget v1, p0, Lr6/a;->m:I

    iput v1, v0, Lr6/a$a;->o:I

    iget v1, p0, Lr6/a;->p:I

    iput v1, v0, Lr6/a$a;->p:I

    iget v1, p0, Lr6/a;->q:F

    iput v1, v0, Lr6/a$a;->q:F

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    if-ne p0, p1, :cond_4

    goto/16 :goto_93

    :cond_4
    if-eqz p1, :cond_95

    const-class v0, Lr6/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_10

    goto/16 :goto_95

    :cond_10
    check-cast p1, Lr6/a;

    iget-object v0, p1, Lr6/a;->d:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lr6/a;->a:Ljava/lang/CharSequence;

    iget-object v2, p1, Lr6/a;->a:Ljava/lang/CharSequence;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_95

    iget-object v1, p0, Lr6/a;->b:Landroid/text/Layout$Alignment;

    iget-object v2, p1, Lr6/a;->b:Landroid/text/Layout$Alignment;

    if-ne v1, v2, :cond_95

    iget-object v1, p0, Lr6/a;->c:Landroid/text/Layout$Alignment;

    iget-object v2, p1, Lr6/a;->c:Landroid/text/Layout$Alignment;

    if-ne v1, v2, :cond_95

    iget-object v1, p0, Lr6/a;->d:Landroid/graphics/Bitmap;

    if-nez v1, :cond_31

    if-nez v0, :cond_95

    goto :goto_39

    :cond_31
    if-eqz v0, :cond_95

    invoke-virtual {v1, v0}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_95

    :goto_39
    iget v0, p0, Lr6/a;->e:F

    iget v1, p1, Lr6/a;->e:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_95

    iget v0, p0, Lr6/a;->f:I

    iget v1, p1, Lr6/a;->f:I

    if-ne v0, v1, :cond_95

    iget v0, p0, Lr6/a;->g:I

    iget v1, p1, Lr6/a;->g:I

    if-ne v0, v1, :cond_95

    iget v0, p0, Lr6/a;->h:F

    iget v1, p1, Lr6/a;->h:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_95

    iget v0, p0, Lr6/a;->i:I

    iget v1, p1, Lr6/a;->i:I

    if-ne v0, v1, :cond_95

    iget v0, p0, Lr6/a;->j:F

    iget v1, p1, Lr6/a;->j:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_95

    iget v0, p0, Lr6/a;->k:F

    iget v1, p1, Lr6/a;->k:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_95

    iget-boolean v0, p0, Lr6/a;->l:Z

    iget-boolean v1, p1, Lr6/a;->l:Z

    if-ne v0, v1, :cond_95

    iget v0, p0, Lr6/a;->m:I

    iget v1, p1, Lr6/a;->m:I

    if-ne v0, v1, :cond_95

    iget v0, p0, Lr6/a;->n:I

    iget v1, p1, Lr6/a;->n:I

    if-ne v0, v1, :cond_95

    iget v0, p0, Lr6/a;->o:F

    iget v1, p1, Lr6/a;->o:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_95

    iget v0, p0, Lr6/a;->p:I

    iget v1, p1, Lr6/a;->p:I

    if-ne v0, v1, :cond_95

    iget v0, p0, Lr6/a;->q:F

    iget p1, p1, Lr6/a;->q:F

    cmpl-float p1, v0, p1

    if-nez p1, :cond_95

    :goto_93
    const/4 p1, 0x1

    return p1

    :cond_95
    :goto_95
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 18

    move-object/from16 v0, p0

    iget v1, v0, Lr6/a;->e:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, v0, Lr6/a;->f:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, v0, Lr6/a;->g:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, v0, Lr6/a;->h:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget v5, v0, Lr6/a;->i:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, v0, Lr6/a;->j:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget v7, v0, Lr6/a;->k:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    iget-boolean v8, v0, Lr6/a;->l:Z

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iget v9, v0, Lr6/a;->m:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v10, v0, Lr6/a;->n:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v11, v0, Lr6/a;->o:F

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    iget v12, v0, Lr6/a;->p:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget v13, v0, Lr6/a;->q:F

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    const/16 v14, 0x11

    new-array v14, v14, [Ljava/lang/Object;

    const/16 v16, 0x0

    iget-object v15, v0, Lr6/a;->a:Ljava/lang/CharSequence;

    aput-object v15, v14, v16

    const/16 v16, 0x1

    iget-object v15, v0, Lr6/a;->b:Landroid/text/Layout$Alignment;

    aput-object v15, v14, v16

    const/16 v16, 0x2

    iget-object v15, v0, Lr6/a;->c:Landroid/text/Layout$Alignment;

    aput-object v15, v14, v16

    const/16 v16, 0x3

    iget-object v15, v0, Lr6/a;->d:Landroid/graphics/Bitmap;

    aput-object v15, v14, v16

    const/4 v15, 0x4

    aput-object v1, v14, v15

    const/4 v1, 0x5

    aput-object v2, v14, v1

    const/4 v1, 0x6

    aput-object v3, v14, v1

    const/4 v1, 0x7

    aput-object v4, v14, v1

    const/16 v1, 0x8

    aput-object v5, v14, v1

    const/16 v1, 0x9

    aput-object v6, v14, v1

    const/16 v1, 0xa

    aput-object v7, v14, v1

    const/16 v1, 0xb

    aput-object v8, v14, v1

    const/16 v1, 0xc

    aput-object v9, v14, v1

    const/16 v1, 0xd

    aput-object v10, v14, v1

    const/16 v1, 0xe

    aput-object v11, v14, v1

    const/16 v1, 0xf

    aput-object v12, v14, v1

    const/16 v1, 0x10

    aput-object v13, v14, v1

    invoke-static {v14}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    return v1
.end method

###### Class r6.a.C0327a (r6.a$a)
.class public final Lr6/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/CharSequence;

.field public b:Landroid/graphics/Bitmap;

.field public c:Landroid/text/Layout$Alignment;

.field public d:Landroid/text/Layout$Alignment;

.field public e:F

.field public f:I

.field public g:I

.field public h:F

.field public i:I

.field public j:I

.field public k:F

.field public l:F

.field public m:F

.field public n:Z

.field public o:I

.field public p:I

.field public q:F


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    iput-object v0, p0, Lr6/a$a;->b:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    iput-object v0, p0, Lr6/a$a;->d:Landroid/text/Layout$Alignment;

    const v0, -0x800001

    iput v0, p0, Lr6/a$a;->e:F

    const/high16 v1, -0x80000000

    iput v1, p0, Lr6/a$a;->f:I

    iput v1, p0, Lr6/a$a;->g:I

    iput v0, p0, Lr6/a$a;->h:F

    iput v1, p0, Lr6/a$a;->i:I

    iput v1, p0, Lr6/a$a;->j:I

    iput v0, p0, Lr6/a$a;->k:F

    iput v0, p0, Lr6/a$a;->l:F

    iput v0, p0, Lr6/a$a;->m:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lr6/a$a;->n:Z

    const/high16 v0, -0x1000000

    iput v0, p0, Lr6/a$a;->o:I

    iput v1, p0, Lr6/a$a;->p:I

    return-void
.end method


# virtual methods
.method public final a()Lr6/a;
    .registers 21

    move-object/from16 v0, p0

    new-instance v1, Lr6/a;

    iget-object v2, v0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    iget-object v3, v0, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    iget-object v4, v0, Lr6/a$a;->d:Landroid/text/Layout$Alignment;

    iget-object v5, v0, Lr6/a$a;->b:Landroid/graphics/Bitmap;

    iget v6, v0, Lr6/a$a;->e:F

    iget v7, v0, Lr6/a$a;->f:I

    iget v8, v0, Lr6/a$a;->g:I

    iget v9, v0, Lr6/a$a;->h:F

    iget v10, v0, Lr6/a$a;->i:I

    iget v11, v0, Lr6/a$a;->j:I

    iget v12, v0, Lr6/a$a;->k:F

    iget v13, v0, Lr6/a$a;->l:F

    iget v14, v0, Lr6/a$a;->m:F

    iget-boolean v15, v0, Lr6/a$a;->n:Z

    move-object/from16 v16, v1

    iget v1, v0, Lr6/a$a;->o:I

    move/from16 v17, v1

    iget v1, v0, Lr6/a$a;->p:I

    move/from16 v18, v1

    iget v1, v0, Lr6/a$a;->q:F

    move/from16 v19, v18

    move/from16 v18, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move/from16 v17, v19

    invoke-direct/range {v1 .. v18}, Lr6/a;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;Landroid/text/Layout$Alignment;Landroid/graphics/Bitmap;FIIFIIFFFZIIF)V

    move-object/from16 v16, v1

    return-object v16
.end method
