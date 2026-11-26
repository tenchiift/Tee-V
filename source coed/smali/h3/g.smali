###### Class h3.g (h3.g)
.class public final Lh3/g;
.super Ljava/lang/Object;


# instance fields
.field public final A:I

.field public final B:I

.field public final C:I

.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/Object;

.field public final c:Lj3/b;

.field public final d:Lh3/g$b;

.field public final e:Landroid/graphics/Bitmap$Config;

.field public final f:Li3/c;

.field public final g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lk3/b;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ll3/c$a;

.field public final i:Lokhttp3/Headers;

.field public final j:Lh3/q;

.field public final k:Z

.field public final l:Z

.field public final m:Z

.field public final n:Z

.field public final o:Lzc/y;

.field public final p:Lzc/y;

.field public final q:Lzc/y;

.field public final r:Lzc/y;

.field public final s:Landroidx/lifecycle/k;

.field public final t:Li3/h;

.field public final u:Li3/f;

.field public final v:Lh3/m;

.field public final w:Ljava/lang/Integer;

.field public final x:Ljava/lang/Integer;

.field public final y:Lh3/c;

.field public final z:Lh3/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;Lj3/b;Lh3/g$b;Landroid/graphics/Bitmap$Config;Li3/c;Ljava/util/List;Ll3/c$a;Lokhttp3/Headers;Lh3/q;ZZZZIIILzc/y;Lzc/y;Lzc/y;Lzc/y;Landroidx/lifecycle/k;Li3/h;Li3/f;Lh3/m;Ljava/lang/Integer;Ljava/lang/Integer;Lh3/c;Lh3/b;)V
    .registers 30

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/g;->a:Landroid/content/Context;

    iput-object p2, p0, Lh3/g;->b:Ljava/lang/Object;

    iput-object p3, p0, Lh3/g;->c:Lj3/b;

    iput-object p4, p0, Lh3/g;->d:Lh3/g$b;

    iput-object p5, p0, Lh3/g;->e:Landroid/graphics/Bitmap$Config;

    iput-object p6, p0, Lh3/g;->f:Li3/c;

    iput-object p7, p0, Lh3/g;->g:Ljava/util/List;

    iput-object p8, p0, Lh3/g;->h:Ll3/c$a;

    iput-object p9, p0, Lh3/g;->i:Lokhttp3/Headers;

    iput-object p10, p0, Lh3/g;->j:Lh3/q;

    iput-boolean p11, p0, Lh3/g;->k:Z

    iput-boolean p12, p0, Lh3/g;->l:Z

    iput-boolean p13, p0, Lh3/g;->m:Z

    iput-boolean p14, p0, Lh3/g;->n:Z

    iput p15, p0, Lh3/g;->A:I

    move/from16 p1, p16

    iput p1, p0, Lh3/g;->B:I

    move/from16 p1, p17

    iput p1, p0, Lh3/g;->C:I

    move-object/from16 p1, p18

    iput-object p1, p0, Lh3/g;->o:Lzc/y;

    move-object/from16 p1, p19

    iput-object p1, p0, Lh3/g;->p:Lzc/y;

    move-object/from16 p1, p20

    iput-object p1, p0, Lh3/g;->q:Lzc/y;

    move-object/from16 p1, p21

    iput-object p1, p0, Lh3/g;->r:Lzc/y;

    move-object/from16 p1, p22

    iput-object p1, p0, Lh3/g;->s:Landroidx/lifecycle/k;

    move-object/from16 p1, p23

    iput-object p1, p0, Lh3/g;->t:Li3/h;

    move-object/from16 p1, p24

    iput-object p1, p0, Lh3/g;->u:Li3/f;

    move-object/from16 p1, p25

    iput-object p1, p0, Lh3/g;->v:Lh3/m;

    move-object/from16 p1, p26

    iput-object p1, p0, Lh3/g;->w:Ljava/lang/Integer;

    move-object/from16 p1, p27

    iput-object p1, p0, Lh3/g;->x:Ljava/lang/Integer;

    move-object/from16 p1, p28

    iput-object p1, p0, Lh3/g;->y:Lh3/c;

    move-object/from16 p1, p29

    iput-object p1, p0, Lh3/g;->z:Lh3/b;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    goto/16 :goto_104

    :cond_4
    instance-of v0, p1, Lh3/g;

    if-eqz v0, :cond_106

    check-cast p1, Lh3/g;

    iget-object v0, p1, Lh3/g;->a:Landroid/content/Context;

    iget-object v1, p0, Lh3/g;->a:Landroid/content/Context;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->b:Ljava/lang/Object;

    iget-object v1, p1, Lh3/g;->b:Ljava/lang/Object;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->c:Lj3/b;

    iget-object v1, p1, Lh3/g;->c:Lj3/b;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->d:Lh3/g$b;

    iget-object v1, p1, Lh3/g;->d:Lh3/g$b;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->e:Landroid/graphics/Bitmap$Config;

    iget-object v1, p1, Lh3/g;->e:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_106

    iget-object v0, p0, Lh3/g;->f:Li3/c;

    iget-object v1, p1, Lh3/g;->f:Li3/c;

    if-ne v0, v1, :cond_106

    iget-object v0, p0, Lh3/g;->g:Ljava/util/List;

    iget-object v1, p1, Lh3/g;->g:Ljava/util/List;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->h:Ll3/c$a;

    iget-object v1, p1, Lh3/g;->h:Ll3/c$a;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->i:Lokhttp3/Headers;

    iget-object v1, p1, Lh3/g;->i:Lokhttp3/Headers;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->j:Lh3/q;

    iget-object v1, p1, Lh3/g;->j:Lh3/q;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-boolean v0, p0, Lh3/g;->k:Z

    iget-boolean v1, p1, Lh3/g;->k:Z

    if-ne v0, v1, :cond_106

    iget-boolean v0, p0, Lh3/g;->l:Z

    iget-boolean v1, p1, Lh3/g;->l:Z

    if-ne v0, v1, :cond_106

    iget-boolean v0, p0, Lh3/g;->m:Z

    iget-boolean v1, p1, Lh3/g;->m:Z

    if-ne v0, v1, :cond_106

    iget-boolean v0, p0, Lh3/g;->n:Z

    iget-boolean v1, p1, Lh3/g;->n:Z

    if-ne v0, v1, :cond_106

    iget v0, p0, Lh3/g;->A:I

    iget v1, p1, Lh3/g;->A:I

    if-ne v0, v1, :cond_106

    iget v0, p0, Lh3/g;->B:I

    iget v1, p1, Lh3/g;->B:I

    if-ne v0, v1, :cond_106

    iget v0, p0, Lh3/g;->C:I

    iget v1, p1, Lh3/g;->C:I

    if-ne v0, v1, :cond_106

    iget-object v0, p0, Lh3/g;->o:Lzc/y;

    iget-object v1, p1, Lh3/g;->o:Lzc/y;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->p:Lzc/y;

    iget-object v1, p1, Lh3/g;->p:Lzc/y;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->q:Lzc/y;

    iget-object v1, p1, Lh3/g;->q:Lzc/y;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->r:Lzc/y;

    iget-object v1, p1, Lh3/g;->r:Lzc/y;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->w:Ljava/lang/Integer;

    iget-object v1, p1, Lh3/g;->w:Ljava/lang/Integer;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->x:Ljava/lang/Integer;

    iget-object v1, p1, Lh3/g;->x:Ljava/lang/Integer;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->s:Landroidx/lifecycle/k;

    iget-object v1, p1, Lh3/g;->s:Landroidx/lifecycle/k;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->t:Li3/h;

    iget-object v1, p1, Lh3/g;->t:Li3/h;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->u:Li3/f;

    iget-object v1, p1, Lh3/g;->u:Li3/f;

    if-ne v0, v1, :cond_106

    iget-object v0, p0, Lh3/g;->v:Lh3/m;

    iget-object v1, p1, Lh3/g;->v:Lh3/m;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->y:Lh3/c;

    iget-object v1, p1, Lh3/g;->y:Lh3/c;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    iget-object v0, p0, Lh3/g;->z:Lh3/b;

    iget-object p1, p1, Lh3/g;->z:Lh3/b;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_106

    :goto_104
    const/4 p1, 0x1

    return p1

    :cond_106
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 6

    iget-object v0, p0, Lh3/g;->a:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/g;->b:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    const/4 v0, 0x0

    iget-object v2, p0, Lh3/g;->c:Lj3/b;

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lh3/g;->d:Lh3/g$b;

    if-eqz v2, :cond_28

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_29

    :cond_28
    const/4 v2, 0x0

    :goto_29
    add-int/2addr v1, v2

    mul-int/lit16 v1, v1, 0x745f

    iget-object v2, p0, Lh3/g;->e:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit16 v2, v2, 0x3c1

    iget-object v1, p0, Lh3/g;->f:Li3/c;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit16 v1, v1, 0x745f

    iget-object v2, p0, Lh3/g;->g:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-object v1, p0, Lh3/g;->h:Ll3/c$a;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lh3/g;->i:Lokhttp3/Headers;

    invoke-virtual {v2}, Lokhttp3/Headers;->hashCode()I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-object v1, p0, Lh3/g;->j:Lh3/q;

    iget-object v1, v1, Lh3/q;->a:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v2, p0, Lh3/g;->k:Z

    const/16 v3, 0x4d5

    const/16 v4, 0x4cf

    if-eqz v2, :cond_6f

    const/16 v2, 0x4cf

    goto :goto_71

    :cond_6f
    const/16 v2, 0x4d5

    :goto_71
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v2, p0, Lh3/g;->l:Z

    if-eqz v2, :cond_7b

    const/16 v2, 0x4cf

    goto :goto_7d

    :cond_7b
    const/16 v2, 0x4d5

    :goto_7d
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v2, p0, Lh3/g;->m:Z

    if-eqz v2, :cond_87

    const/16 v2, 0x4cf

    goto :goto_89

    :cond_87
    const/16 v2, 0x4d5

    :goto_89
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v2, p0, Lh3/g;->n:Z

    if-eqz v2, :cond_92

    const/16 v3, 0x4cf

    :cond_92
    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lh3/g;->A:I

    invoke-static {v2}, Lt1/d;->a(I)I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget v1, p0, Lh3/g;->B:I

    invoke-static {v1}, Lt1/d;->a(I)I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lh3/g;->C:I

    invoke-static {v2}, Lt1/d;->a(I)I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-object v1, p0, Lh3/g;->o:Lzc/y;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lh3/g;->p:Lzc/y;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-object v1, p0, Lh3/g;->q:Lzc/y;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lh3/g;->r:Lzc/y;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-object v1, p0, Lh3/g;->s:Landroidx/lifecycle/k;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lh3/g;->t:Li3/h;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-object v1, p0, Lh3/g;->u:Li3/f;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lh3/g;->v:Lh3/m;

    iget-object v2, v2, Lh3/m;->a:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit16 v2, v2, 0x3c1

    iget-object v1, p0, Lh3/g;->w:Ljava/lang/Integer;

    if-eqz v1, :cond_103

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_104

    :cond_103
    const/4 v1, 0x0

    :goto_104
    add-int/2addr v2, v1

    mul-int/lit16 v2, v2, 0x3c1

    iget-object v1, p0, Lh3/g;->x:Ljava/lang/Integer;

    if-eqz v1, :cond_10f

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :cond_10f
    add-int/2addr v2, v0

    const v0, 0xe1781

    mul-int v2, v2, v0

    iget-object v0, p0, Lh3/g;->y:Lh3/c;

    invoke-virtual {v0}, Lh3/c;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lh3/g;->z:Lh3/b;

    invoke-virtual {v1}, Lh3/b;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

###### Class h3.g.a (h3.g$a)
.class public final Lh3/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lh3/b;

.field public c:Ljava/lang/Object;

.field public d:Lj3/b;

.field public e:Lh3/g$b;

.field public f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lk3/b;",
            ">;"
        }
    .end annotation
.end field

.field public g:Ll3/c$a;

.field public final h:Lokhttp3/Headers$Builder;

.field public final i:Ljava/util/LinkedHashMap;

.field public final j:Z

.field public k:Ljava/lang/Boolean;

.field public l:Ljava/lang/Boolean;

.field public final m:Z

.field public final n:Lh3/m$a;

.field public o:Ljava/lang/Integer;

.field public p:Ljava/lang/Integer;

.field public q:Li3/h;

.field public r:Li3/f;

.field public s:Landroidx/lifecycle/k;

.field public t:Li3/h;

.field public u:Li3/f;

.field public v:I

.field public w:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/g$a;->a:Landroid/content/Context;

    sget-object p1, Lm3/h;->a:Lh3/b;

    iput-object p1, p0, Lh3/g$a;->b:Lh3/b;

    const/4 p1, 0x0

    iput-object p1, p0, Lh3/g$a;->c:Ljava/lang/Object;

    iput-object p1, p0, Lh3/g$a;->d:Lj3/b;

    iput-object p1, p0, Lh3/g$a;->e:Lh3/g$b;

    sget-object v0, Ldc/u;->a:Ldc/u;

    iput-object v0, p0, Lh3/g$a;->f:Ljava/util/List;

    iput-object p1, p0, Lh3/g$a;->g:Ll3/c$a;

    iput-object p1, p0, Lh3/g$a;->h:Lokhttp3/Headers$Builder;

    iput-object p1, p0, Lh3/g$a;->i:Ljava/util/LinkedHashMap;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lh3/g$a;->j:Z

    iput-object p1, p0, Lh3/g$a;->k:Ljava/lang/Boolean;

    iput-object p1, p0, Lh3/g$a;->l:Ljava/lang/Boolean;

    iput-boolean v0, p0, Lh3/g$a;->m:Z

    const/4 v0, 0x0

    iput v0, p0, Lh3/g$a;->v:I

    iput v0, p0, Lh3/g$a;->w:I

    iput-object p1, p0, Lh3/g$a;->n:Lh3/m$a;

    iput-object p1, p0, Lh3/g$a;->o:Ljava/lang/Integer;

    iput-object p1, p0, Lh3/g$a;->p:Ljava/lang/Integer;

    iput-object p1, p0, Lh3/g$a;->q:Li3/h;

    iput-object p1, p0, Lh3/g$a;->r:Li3/f;

    iput-object p1, p0, Lh3/g$a;->s:Landroidx/lifecycle/k;

    iput-object p1, p0, Lh3/g$a;->t:Li3/h;

    iput-object p1, p0, Lh3/g$a;->u:Li3/f;

    return-void
.end method

.method public constructor <init>(Lh3/g;Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lh3/g$a;->a:Landroid/content/Context;

    iget-object v0, p1, Lh3/g;->z:Lh3/b;

    iput-object v0, p0, Lh3/g$a;->b:Lh3/b;

    iget-object v0, p1, Lh3/g;->b:Ljava/lang/Object;

    iput-object v0, p0, Lh3/g$a;->c:Ljava/lang/Object;

    iget-object v0, p1, Lh3/g;->c:Lj3/b;

    iput-object v0, p0, Lh3/g$a;->d:Lj3/b;

    iget-object v0, p1, Lh3/g;->d:Lh3/g$b;

    iput-object v0, p0, Lh3/g$a;->e:Lh3/g$b;

    iget-object v0, p1, Lh3/g;->y:Lh3/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p1, Lh3/g;->g:Ljava/util/List;

    iput-object v1, p0, Lh3/g$a;->f:Ljava/util/List;

    iget-object v1, v0, Lh3/c;->c:Ll3/c$a;

    iput-object v1, p0, Lh3/g$a;->g:Ll3/c$a;

    iget-object v1, p1, Lh3/g;->i:Lokhttp3/Headers;

    invoke-virtual {v1}, Lokhttp3/Headers;->newBuilder()Lokhttp3/Headers$Builder;

    move-result-object v1

    iput-object v1, p0, Lh3/g$a;->h:Lokhttp3/Headers$Builder;

    iget-object v1, p1, Lh3/g;->j:Lh3/q;

    iget-object v1, v1, Lh3/q;->a:Ljava/util/Map;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    iput-object v2, p0, Lh3/g$a;->i:Ljava/util/LinkedHashMap;

    iget-boolean v1, p1, Lh3/g;->k:Z

    iput-boolean v1, p0, Lh3/g$a;->j:Z

    iget-object v1, v0, Lh3/c;->d:Ljava/lang/Boolean;

    iput-object v1, p0, Lh3/g$a;->k:Ljava/lang/Boolean;

    iget-object v1, v0, Lh3/c;->e:Ljava/lang/Boolean;

    iput-object v1, p0, Lh3/g$a;->l:Ljava/lang/Boolean;

    iget-boolean v1, p1, Lh3/g;->n:Z

    iput-boolean v1, p0, Lh3/g$a;->m:Z

    iget v1, v0, Lh3/c;->f:I

    iput v1, p0, Lh3/g$a;->v:I

    iget v1, v0, Lh3/c;->g:I

    iput v1, p0, Lh3/g$a;->w:I

    iget-object v1, p1, Lh3/g;->v:Lh3/m;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lh3/m$a;

    invoke-direct {v2, v1}, Lh3/m$a;-><init>(Lh3/m;)V

    iput-object v2, p0, Lh3/g$a;->n:Lh3/m$a;

    iget-object v1, p1, Lh3/g;->w:Ljava/lang/Integer;

    iput-object v1, p0, Lh3/g$a;->o:Ljava/lang/Integer;

    iget-object v1, p1, Lh3/g;->x:Ljava/lang/Integer;

    iput-object v1, p0, Lh3/g$a;->p:Ljava/lang/Integer;

    iget-object v1, v0, Lh3/c;->a:Li3/h;

    iput-object v1, p0, Lh3/g$a;->q:Li3/h;

    iget-object v0, v0, Lh3/c;->b:Li3/f;

    iput-object v0, p0, Lh3/g$a;->r:Li3/f;

    iget-object v0, p1, Lh3/g;->a:Landroid/content/Context;

    if-ne v0, p2, :cond_7a

    iget-object p2, p1, Lh3/g;->s:Landroidx/lifecycle/k;

    iput-object p2, p0, Lh3/g$a;->s:Landroidx/lifecycle/k;

    iget-object p2, p1, Lh3/g;->t:Li3/h;

    iput-object p2, p0, Lh3/g$a;->t:Li3/h;

    iget-object p1, p1, Lh3/g;->u:Li3/f;

    iput-object p1, p0, Lh3/g$a;->u:Li3/f;

    return-void

    :cond_7a
    const/4 p1, 0x0

    iput-object p1, p0, Lh3/g$a;->s:Landroidx/lifecycle/k;

    iput-object p1, p0, Lh3/g$a;->t:Li3/h;

    iput-object p1, p0, Lh3/g$a;->u:Li3/f;

    return-void
.end method


# virtual methods
.method public final a()Lh3/g;
    .registers 37

    move-object/from16 v0, p0

    iget-object v1, v0, Lh3/g$a;->c:Ljava/lang/Object;

    if-nez v1, :cond_8

    sget-object v1, Lh3/i;->a:Lh3/i;

    :cond_8
    move-object v4, v1

    iget-object v5, v0, Lh3/g$a;->d:Lj3/b;

    iget-object v6, v0, Lh3/g$a;->e:Lh3/g$b;

    iget-object v1, v0, Lh3/g$a;->b:Lh3/b;

    iget-object v7, v1, Lh3/b;->g:Landroid/graphics/Bitmap$Config;

    iget-object v8, v1, Lh3/b;->f:Li3/c;

    iget-object v9, v0, Lh3/g$a;->f:Ljava/util/List;

    iget-object v2, v0, Lh3/g$a;->g:Ll3/c$a;

    if-nez v2, :cond_1b

    iget-object v2, v1, Lh3/b;->e:Ll3/c$a;

    :cond_1b
    move-object v10, v2

    iget-object v2, v0, Lh3/g$a;->h:Lokhttp3/Headers$Builder;

    if-eqz v2, :cond_25

    invoke-virtual {v2}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v2

    goto :goto_26

    :cond_25
    const/4 v2, 0x0

    :goto_26
    if-nez v2, :cond_2c

    sget-object v2, Lm3/j;->c:Lokhttp3/Headers;

    :goto_2a
    move-object v11, v2

    goto :goto_2f

    :cond_2c
    sget-object v3, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    goto :goto_2a

    :goto_2f
    iget-object v2, v0, Lh3/g$a;->i:Ljava/util/LinkedHashMap;

    if-eqz v2, :cond_3d

    new-instance v3, Lh3/q;

    invoke-static {v2}, Lm3/b;->b(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    invoke-direct {v3, v2}, Lh3/q;-><init>(Ljava/util/Map;)V

    goto :goto_3e

    :cond_3d
    const/4 v3, 0x0

    :goto_3e
    if-nez v3, :cond_42

    sget-object v3, Lh3/q;->b:Lh3/q;

    :cond_42
    move-object v12, v3

    iget-object v2, v0, Lh3/g$a;->k:Ljava/lang/Boolean;

    if-eqz v2, :cond_4d

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    :goto_4b
    move v14, v2

    goto :goto_52

    :cond_4d
    iget-object v2, v0, Lh3/g$a;->b:Lh3/b;

    iget-boolean v2, v2, Lh3/b;->h:Z

    goto :goto_4b

    :goto_52
    iget-object v2, v0, Lh3/g$a;->l:Ljava/lang/Boolean;

    if-eqz v2, :cond_5c

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    move v15, v2

    goto :goto_63

    :cond_5c
    iget-object v2, v0, Lh3/g$a;->b:Lh3/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v15, 0x0

    :goto_63
    iget v2, v0, Lh3/g$a;->v:I

    if-nez v2, :cond_6b

    iget-object v2, v0, Lh3/g$a;->b:Lh3/b;

    iget v2, v2, Lh3/b;->i:I

    :cond_6b
    move/from16 v17, v2

    iget v2, v0, Lh3/g$a;->w:I

    if-nez v2, :cond_75

    iget-object v2, v0, Lh3/g$a;->b:Lh3/b;

    iget v2, v2, Lh3/b;->j:I

    :cond_75
    move/from16 v18, v2

    iget-object v2, v0, Lh3/g$a;->b:Lh3/b;

    iget v3, v2, Lh3/b;->k:I

    iget-object v13, v2, Lh3/b;->a:Lzc/y;

    iget-object v1, v2, Lh3/b;->b:Lzc/y;

    move-object/from16 v21, v1

    iget-object v1, v2, Lh3/b;->c:Lzc/y;

    iget-object v2, v2, Lh3/b;->d:Lzc/y;

    move-object/from16 v22, v1

    iget-object v1, v0, Lh3/g$a;->s:Landroidx/lifecycle/k;

    move/from16 v19, v3

    iget-object v3, v0, Lh3/g$a;->a:Landroid/content/Context;

    if-nez v1, :cond_c1

    iget-object v1, v0, Lh3/g$a;->d:Lj3/b;

    move-object/from16 v23, v2

    instance-of v2, v1, Lj3/c;

    if-eqz v2, :cond_a2

    check-cast v1, Lj3/c;

    invoke-interface {v1}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_a3

    :cond_a2
    move-object v1, v3

    :goto_a3
    instance-of v2, v1, Landroidx/lifecycle/r;

    if-eqz v2, :cond_ae

    check-cast v1, Landroidx/lifecycle/r;

    invoke-interface {v1}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v1

    goto :goto_b3

    :cond_ae
    instance-of v2, v1, Landroid/content/ContextWrapper;

    if-nez v2, :cond_ba

    const/4 v1, 0x0

    :goto_b3
    if-nez v1, :cond_b7

    sget-object v1, Lh3/f;->b:Lh3/f;

    :cond_b7
    :goto_b7
    move-object/from16 v24, v1

    goto :goto_c4

    :cond_ba
    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_a3

    :cond_c1
    move-object/from16 v23, v2

    goto :goto_b7

    :goto_c4
    iget-object v1, v0, Lh3/g$a;->q:Li3/h;

    if-nez v1, :cond_107

    iget-object v1, v0, Lh3/g$a;->t:Li3/h;

    if-nez v1, :cond_107

    iget-object v1, v0, Lh3/g$a;->d:Lj3/b;

    instance-of v2, v1, Lj3/c;

    if-eqz v2, :cond_fd

    check-cast v1, Lj3/c;

    invoke-interface {v1}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v1}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f5

    invoke-virtual {v1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v2

    move-object/from16 v20, v4

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    if-eq v2, v4, :cond_ec

    sget-object v4, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    if-ne v2, v4, :cond_f7

    :cond_ec
    sget-object v1, Li3/g;->c:Li3/g;

    new-instance v2, Li3/d;

    invoke-direct {v2, v1}, Li3/d;-><init>(Li3/g;)V

    :goto_f3
    move-object v1, v2

    goto :goto_104

    :cond_f5
    move-object/from16 v20, v4

    :cond_f7
    new-instance v2, Li3/e;

    invoke-direct {v2, v1}, Li3/e;-><init>(Landroid/view/View;)V

    goto :goto_f3

    :cond_fd
    move-object/from16 v20, v4

    new-instance v1, Li3/b;

    invoke-direct {v1, v3}, Li3/b;-><init>(Landroid/content/Context;)V

    :goto_104
    move-object/from16 v25, v1

    goto :goto_10a

    :cond_107
    move-object/from16 v20, v4

    goto :goto_104

    :goto_10a
    iget-object v1, v0, Lh3/g$a;->r:Li3/f;

    if-nez v1, :cond_160

    iget-object v1, v0, Lh3/g$a;->u:Li3/f;

    if-nez v1, :cond_160

    iget-object v1, v0, Lh3/g$a;->q:Li3/h;

    instance-of v2, v1, Li3/k;

    if-eqz v2, :cond_11b

    check-cast v1, Li3/k;

    goto :goto_11c

    :cond_11b
    const/4 v1, 0x0

    :goto_11c
    if-eqz v1, :cond_124

    invoke-interface {v1}, Li3/k;->getView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_136

    :cond_124
    iget-object v1, v0, Lh3/g$a;->d:Lj3/b;

    instance-of v2, v1, Lj3/c;

    if-eqz v2, :cond_12d

    check-cast v1, Lj3/c;

    goto :goto_12e

    :cond_12d
    const/4 v1, 0x0

    :goto_12e
    if-eqz v1, :cond_135

    invoke-interface {v1}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object v1

    goto :goto_136

    :cond_135
    const/4 v1, 0x0

    :cond_136
    :goto_136
    instance-of v2, v1, Landroid/widget/ImageView;

    sget-object v4, Li3/f;->b:Li3/f;

    if-eqz v2, :cond_15f

    check-cast v1, Landroid/widget/ImageView;

    sget-object v2, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v1

    if-nez v1, :cond_148

    const/4 v1, -0x1

    goto :goto_150

    :cond_148
    sget-object v2, Lm3/j$a;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    :goto_150
    const/4 v2, 0x1

    if-eq v1, v2, :cond_15f

    const/4 v2, 0x2

    if-eq v1, v2, :cond_15f

    const/4 v2, 0x3

    if-eq v1, v2, :cond_15f

    const/4 v2, 0x4

    if-eq v1, v2, :cond_15f

    sget-object v1, Li3/f;->a:Li3/f;

    goto :goto_160

    :cond_15f
    move-object v1, v4

    :cond_160
    :goto_160
    move-object/from16 v26, v1

    iget-object v1, v0, Lh3/g$a;->n:Lh3/m$a;

    if-eqz v1, :cond_173

    new-instance v2, Lh3/m;

    iget-object v1, v1, Lh3/m$a;->a:Ljava/util/LinkedHashMap;

    invoke-static {v1}, Lm3/b;->b(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    invoke-direct {v2, v1}, Lh3/m;-><init>(Ljava/util/Map;)V

    move-object v1, v2

    goto :goto_174

    :cond_173
    const/4 v1, 0x0

    :goto_174
    if-nez v1, :cond_178

    sget-object v1, Lh3/m;->b:Lh3/m;

    :cond_178
    move-object/from16 v27, v1

    iget-object v1, v0, Lh3/g$a;->o:Ljava/lang/Integer;

    iget-object v2, v0, Lh3/g$a;->p:Ljava/lang/Integer;

    new-instance v28, Lh3/c;

    iget-object v4, v0, Lh3/g$a;->q:Li3/h;

    move-object/from16 v16, v1

    iget-object v1, v0, Lh3/g$a;->r:Li3/f;

    move-object/from16 v30, v1

    iget-object v1, v0, Lh3/g$a;->g:Ll3/c$a;

    move-object/from16 v31, v1

    iget-object v1, v0, Lh3/g$a;->k:Ljava/lang/Boolean;

    move-object/from16 v32, v1

    iget-object v1, v0, Lh3/g$a;->l:Ljava/lang/Boolean;

    move-object/from16 v33, v1

    iget v1, v0, Lh3/g$a;->v:I

    move/from16 v34, v1

    iget v1, v0, Lh3/g$a;->w:I

    move/from16 v35, v1

    move-object/from16 v29, v4

    invoke-direct/range {v28 .. v35}, Lh3/c;-><init>(Li3/h;Li3/f;Ll3/c$a;Ljava/lang/Boolean;Ljava/lang/Boolean;II)V

    iget-object v1, v0, Lh3/g$a;->b:Lh3/b;

    move-object/from16 v29, v2

    new-instance v2, Lh3/g;

    move-object/from16 v4, v20

    move-object/from16 v20, v13

    iget-boolean v13, v0, Lh3/g$a;->j:Z

    move-object/from16 v31, v1

    iget-boolean v1, v0, Lh3/g$a;->m:Z

    move-object/from16 v30, v28

    move-object/from16 v28, v16

    move/from16 v16, v1

    invoke-direct/range {v2 .. v31}, Lh3/g;-><init>(Landroid/content/Context;Ljava/lang/Object;Lj3/b;Lh3/g$b;Landroid/graphics/Bitmap$Config;Li3/c;Ljava/util/List;Ll3/c$a;Lokhttp3/Headers;Lh3/q;ZZZZIIILzc/y;Lzc/y;Lzc/y;Lzc/y;Landroidx/lifecycle/k;Li3/h;Li3/f;Lh3/m;Ljava/lang/Integer;Ljava/lang/Integer;Lh3/c;Lh3/b;)V

    return-object v2
.end method

.method public final b(Z)V
    .registers 4

    if-eqz p1, :cond_5

    const/16 p1, 0x64

    goto :goto_6

    :cond_5
    const/4 p1, 0x0

    :goto_6
    if-lez p1, :cond_f

    new-instance v0, Ll3/a$a;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Ll3/a$a;-><init>(II)V

    goto :goto_11

    :cond_f
    sget-object v0, Ll3/c$a;->a:Ll3/b$a;

    :goto_11
    iput-object v0, p0, Lh3/g$a;->g:Ll3/c$a;

    return-void
.end method

.method public final c(II)V
    .registers 5

    new-instance v0, Li3/g;

    new-instance v1, Li3/a$a;

    invoke-direct {v1, p1}, Li3/a$a;-><init>(I)V

    new-instance p1, Li3/a$a;

    invoke-direct {p1, p2}, Li3/a$a;-><init>(I)V

    invoke-direct {v0, v1, p1}, Li3/g;-><init>(Li3/a;Li3/a;)V

    new-instance p1, Li3/d;

    invoke-direct {p1, v0}, Li3/d;-><init>(Li3/g;)V

    iput-object p1, p0, Lh3/g$a;->q:Li3/h;

    const/4 p1, 0x0

    iput-object p1, p0, Lh3/g$a;->s:Landroidx/lifecycle/k;

    iput-object p1, p0, Lh3/g$a;->t:Li3/h;

    iput-object p1, p0, Lh3/g$a;->u:Li3/f;

    return-void
.end method

.method public final d(Landroid/widget/ImageView;)V
    .registers 3

    new-instance v0, Lj3/a;

    invoke-direct {v0, p1}, Lj3/a;-><init>(Landroid/widget/ImageView;)V

    iput-object v0, p0, Lh3/g$a;->d:Lj3/b;

    const/4 p1, 0x0

    iput-object p1, p0, Lh3/g$a;->s:Landroidx/lifecycle/k;

    iput-object p1, p0, Lh3/g$a;->t:Li3/h;

    iput-object p1, p0, Lh3/g$a;->u:Li3/f;

    return-void
.end method

###### Class h3.g.b (h3.g$b)
.class public interface abstract Lh3/g$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract onSuccess()V
.end method
