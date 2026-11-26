###### Class d1.d (d1.d)
.class public abstract Ld1/d;
.super Ljava/lang/Object;

# interfaces
.implements Ld1/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ld1/d<",
        "TT;>;>",
        "Ljava/lang/Object;",
        "Ld1/a$b;"
    }
.end annotation


# static fields
.field public static final m:Ld1/d$b;

.field public static final n:Ld1/d$c;

.field public static final o:Ld1/d$d;

.field public static final p:Ld1/d$e;

.field public static final q:Ld1/d$f;

.field public static final r:Ld1/d$a;


# instance fields
.field public a:F

.field public b:F

.field public c:Z

.field public final d:Ll9/o;

.field public final e:Lk7/c;

.field public f:Z

.field public final g:F

.field public final h:F

.field public i:J

.field public final j:F

.field public final k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ld1/d$h;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ld1/d$i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ld1/d$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld1/d;->m:Ld1/d$b;

    new-instance v0, Ld1/d$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld1/d;->n:Ld1/d$c;

    new-instance v0, Ld1/d$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld1/d;->o:Ld1/d$d;

    new-instance v0, Ld1/d$e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld1/d;->p:Ld1/d$e;

    new-instance v0, Ld1/d$f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld1/d;->q:Ld1/d$f;

    new-instance v0, Ld1/d$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld1/d;->r:Ld1/d$a;

    return-void
.end method

.method public constructor <init>(Ll9/o;Lk7/c;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ld1/d;->a:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Ld1/d;->b:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Ld1/d;->c:Z

    iput-boolean v1, p0, Ld1/d;->f:Z

    iput v0, p0, Ld1/d;->g:F

    const v0, -0x800001

    iput v0, p0, Ld1/d;->h:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ld1/d;->i:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ld1/d;->k:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ld1/d;->l:Ljava/util/ArrayList;

    iput-object p1, p0, Ld1/d;->d:Ll9/o;

    iput-object p2, p0, Ld1/d;->e:Lk7/c;

    sget-object p1, Ld1/d;->o:Ld1/d$d;

    if-eq p2, p1, :cond_57

    sget-object p1, Ld1/d;->p:Ld1/d$e;

    if-eq p2, p1, :cond_57

    sget-object p1, Ld1/d;->q:Ld1/d$f;

    if-ne p2, p1, :cond_3a

    goto :goto_57

    :cond_3a
    sget-object p1, Ld1/d;->r:Ld1/d$a;

    if-ne p2, p1, :cond_43

    const/high16 p1, 0x3b800000    # 0.00390625f

    iput p1, p0, Ld1/d;->j:F

    return-void

    :cond_43
    sget-object p1, Ld1/d;->m:Ld1/d$b;

    if-eq p2, p1, :cond_51

    sget-object p1, Ld1/d;->n:Ld1/d$c;

    if-ne p2, p1, :cond_4c

    goto :goto_51

    :cond_4c
    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Ld1/d;->j:F

    return-void

    :cond_51
    :goto_51
    const p1, 0x3b03126f    # 0.002f

    iput p1, p0, Ld1/d;->j:F

    return-void

    :cond_57
    :goto_57
    const p1, 0x3dcccccd    # 0.1f

    iput p1, p0, Ld1/d;->j:F

    return-void
.end method

.method public static b()Ld1/a;
    .registers 3

    sget-object v0, Ld1/a;->i:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_15

    new-instance v1, Ld1/a;

    new-instance v2, Ld1/a$d;

    invoke-direct {v2}, Ld1/a$d;-><init>()V

    invoke-direct {v1, v2}, Ld1/a;-><init>(Ld1/a$d;)V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_15
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld1/a;

    return-object v0
.end method


# virtual methods
.method public final a(J)Z
    .registers 28

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-wide v3, v0, Ld1/d;->i:J

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    cmp-long v8, v3, v6

    if-nez v8, :cond_15

    iput-wide v1, v0, Ld1/d;->i:J

    iget v1, v0, Ld1/d;->b:F

    invoke-virtual {v0, v1}, Ld1/d;->c(F)V

    return v5

    :cond_15
    sub-long v3, v1, v3

    iput-wide v1, v0, Ld1/d;->i:J

    invoke-static {}, Ld1/d;->b()Ld1/a;

    move-result-object v1

    iget v1, v1, Ld1/a;->g:F

    const/4 v2, 0x0

    cmpl-float v8, v1, v2

    if-nez v8, :cond_29

    const-wide/32 v3, 0x7fffffff

    :goto_27
    move-wide v13, v3

    goto :goto_2d

    :cond_29
    long-to-float v3, v3

    div-float/2addr v3, v1

    float-to-long v3, v3

    goto :goto_27

    :goto_2d
    move-object v1, v0

    check-cast v1, Ld1/e;

    iget-boolean v3, v1, Ld1/e;->u:Z

    const/4 v4, 0x1

    const v8, 0x7f7fffff    # Float.MAX_VALUE

    if-eqz v3, :cond_53

    iget v3, v1, Ld1/e;->t:F

    cmpl-float v9, v3, v8

    if-eqz v9, :cond_45

    iget-object v9, v1, Ld1/e;->s:Ld1/f;

    float-to-double v10, v3

    iput-wide v10, v9, Ld1/f;->i:D

    iput v8, v1, Ld1/e;->t:F

    :cond_45
    iget-object v3, v1, Ld1/e;->s:Ld1/f;

    iget-wide v8, v3, Ld1/f;->i:D

    double-to-float v3, v8

    iput v3, v1, Ld1/d;->b:F

    iput v2, v1, Ld1/d;->a:F

    iput-boolean v5, v1, Ld1/e;->u:Z

    :goto_50
    const/4 v1, 0x1

    goto/16 :goto_e4

    :cond_53
    iget v3, v1, Ld1/e;->t:F

    cmpl-float v3, v3, v8

    if-eqz v3, :cond_91

    iget-object v15, v1, Ld1/e;->s:Ld1/f;

    iget v3, v1, Ld1/d;->b:F

    float-to-double v9, v3

    iget v3, v1, Ld1/d;->a:F

    float-to-double v11, v3

    const-wide/16 v16, 0x2

    div-long v20, v13, v16

    move-wide/from16 v16, v9

    move-wide/from16 v18, v11

    invoke-virtual/range {v15 .. v21}, Ld1/f;->c(DDJ)Ld1/d$g;

    move-result-object v3

    iget-object v9, v1, Ld1/e;->s:Ld1/f;

    iget v10, v1, Ld1/e;->t:F

    float-to-double v10, v10

    iput-wide v10, v9, Ld1/f;->i:D

    iput v8, v1, Ld1/e;->t:F

    iget v8, v3, Ld1/d$g;->a:F

    float-to-double v10, v8

    iget v3, v3, Ld1/d$g;->b:F

    float-to-double v12, v3

    move-object/from16 v18, v9

    move-wide/from16 v23, v20

    move-wide/from16 v19, v10

    move-wide/from16 v21, v12

    invoke-virtual/range {v18 .. v24}, Ld1/f;->c(DDJ)Ld1/d$g;

    move-result-object v3

    iget v8, v3, Ld1/d$g;->a:F

    iput v8, v1, Ld1/d;->b:F

    iget v3, v3, Ld1/d$g;->b:F

    iput v3, v1, Ld1/d;->a:F

    goto :goto_a5

    :cond_91
    iget-object v8, v1, Ld1/e;->s:Ld1/f;

    iget v3, v1, Ld1/d;->b:F

    float-to-double v9, v3

    iget v3, v1, Ld1/d;->a:F

    float-to-double v11, v3

    invoke-virtual/range {v8 .. v14}, Ld1/f;->c(DDJ)Ld1/d$g;

    move-result-object v3

    iget v8, v3, Ld1/d$g;->a:F

    iput v8, v1, Ld1/d;->b:F

    iget v3, v3, Ld1/d$g;->b:F

    iput v3, v1, Ld1/d;->a:F

    :goto_a5
    iget v3, v1, Ld1/d;->b:F

    iget v8, v1, Ld1/d;->h:F

    invoke-static {v3, v8}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, v1, Ld1/d;->b:F

    iget v8, v1, Ld1/d;->g:F

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, v1, Ld1/d;->b:F

    iget v8, v1, Ld1/d;->a:F

    iget-object v9, v1, Ld1/e;->s:Ld1/f;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    float-to-double v10, v8

    iget-wide v12, v9, Ld1/f;->e:D

    cmpg-double v8, v10, v12

    if-gez v8, :cond_e3

    iget-wide v10, v9, Ld1/f;->i:D

    double-to-float v8, v10

    sub-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    float-to-double v10, v3

    iget-wide v8, v9, Ld1/f;->d:D

    cmpg-double v3, v10, v8

    if-gez v3, :cond_e3

    iget-object v3, v1, Ld1/e;->s:Ld1/f;

    iget-wide v8, v3, Ld1/f;->i:D

    double-to-float v3, v8

    iput v3, v1, Ld1/d;->b:F

    iput v2, v1, Ld1/d;->a:F

    goto/16 :goto_50

    :cond_e3
    const/4 v1, 0x0

    :goto_e4
    iget v2, v0, Ld1/d;->b:F

    iget v3, v0, Ld1/d;->g:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v0, Ld1/d;->b:F

    iget v3, v0, Ld1/d;->h:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v0, Ld1/d;->b:F

    invoke-virtual {v0, v2}, Ld1/d;->c(F)V

    if-eqz v1, :cond_147

    iput-boolean v5, v0, Ld1/d;->f:Z

    invoke-static {}, Ld1/d;->b()Ld1/a;

    move-result-object v2

    iget-object v3, v2, Ld1/a;->a:Lv/g;

    invoke-virtual {v3, v0}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v2, Ld1/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v8

    if-ltz v8, :cond_114

    const/4 v9, 0x0

    invoke-virtual {v3, v8, v9}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iput-boolean v4, v2, Ld1/a;->f:Z

    :cond_114
    iput-wide v6, v0, Ld1/d;->i:J

    iput-boolean v5, v0, Ld1/d;->c:Z

    :goto_118
    iget-object v2, v0, Ld1/d;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v5, v3, :cond_134

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_131

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld1/d$h;

    iget v3, v0, Ld1/d;->b:F

    invoke-interface {v2, v3}, Ld1/d$h;->a(F)V

    :cond_131
    add-int/lit8 v5, v5, 0x1

    goto :goto_118

    :cond_134
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v4

    :goto_139
    if-ltz v3, :cond_147

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_144

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_144
    add-int/lit8 v3, v3, -0x1

    goto :goto_139

    :cond_147
    return v1
.end method

.method public final c(F)V
    .registers 4

    iget-object v0, p0, Ld1/d;->e:Lk7/c;

    iget-object v1, p0, Ld1/d;->d:Ll9/o;

    invoke-virtual {v0, v1, p1}, Lk7/c;->r(Ll9/o;F)V

    const/4 p1, 0x0

    :goto_8
    iget-object v0, p0, Ld1/d;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_24

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_21

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld1/d$i;

    iget v1, p0, Ld1/d;->b:F

    invoke-interface {v0, v1}, Ld1/d$i;->h(F)V

    :cond_21
    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    :cond_24
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_2a
    if-ltz p1, :cond_38

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_35

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_35
    add-int/lit8 p1, p1, -0x1

    goto :goto_2a

    :cond_38
    return-void
.end method

###### Class d1.d.a (d1.d$a)
.class public final Ld1/d$a;
.super Ld1/d$j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final l(Ll9/o;)F
    .registers 2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p1

    return p1
.end method

.method public final r(Ll9/o;F)V
    .registers 3

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

###### Class d1.d.b (d1.d$b)
.class public final Ld1/d$b;
.super Ld1/d$j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final l(Ll9/o;)F
    .registers 2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p1

    return p1
.end method

.method public final r(Ll9/o;F)V
    .registers 3

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    return-void
.end method

###### Class d1.d.c (d1.d$c)
.class public final Ld1/d$c;
.super Ld1/d$j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final l(Ll9/o;)F
    .registers 2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    return p1
.end method

.method public final r(Ll9/o;F)V
    .registers 3

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

###### Class d1.d.C0208d (d1.d$d)
.class public final Ld1/d$d;
.super Ld1/d$j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final l(Ll9/o;)F
    .registers 2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getRotation()F

    move-result p1

    return p1
.end method

.method public final r(Ll9/o;F)V
    .registers 3

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setRotation(F)V

    return-void
.end method

###### Class d1.d.e (d1.d$e)
.class public final Ld1/d$e;
.super Ld1/d$j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final l(Ll9/o;)F
    .registers 2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getRotationX()F

    move-result p1

    return p1
.end method

.method public final r(Ll9/o;F)V
    .registers 3

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setRotationX(F)V

    return-void
.end method

###### Class d1.d.f (d1.d$f)
.class public final Ld1/d$f;
.super Ld1/d$j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final l(Ll9/o;)F
    .registers 2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getRotationY()F

    move-result p1

    return p1
.end method

.method public final r(Ll9/o;F)V
    .registers 3

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setRotationY(F)V

    return-void
.end method

###### Class d1.d.g (d1.d$g)
.class public final Ld1/d$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field public a:F

.field public b:F

###### Class d1.d.h (d1.d$h)
.class public interface abstract Ld1/d$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "h"
.end annotation


# virtual methods
.method public abstract a(F)V
.end method

###### Class d1.d.i (d1.d$i)
.class public interface abstract Ld1/d$i;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "i"
.end annotation


# virtual methods
.method public abstract h(F)V
.end method

###### Class d1.d.j (d1.d$j)
.class public abstract Ld1/d$j;
.super Lk7/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "j"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lk7/c;"
    }
.end annotation
