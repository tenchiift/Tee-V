###### Class n6.l (n6.l)
.class public final Ln6/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lq9/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/t<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lq9/l0;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:I

.field public final g:Landroid/net/Uri;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ln6/l$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Ln6/l$a;->a:Ljava/util/HashMap;

    invoke-static {v0}, Lq9/t;->a(Ljava/util/Map;)Lq9/t;

    move-result-object v0

    iput-object v0, p0, Ln6/l;->a:Lq9/t;

    iget-object v0, p1, Ln6/l$a;->b:Lq9/r$a;

    invoke-virtual {v0}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v0

    iput-object v0, p0, Ln6/l;->b:Lq9/l0;

    iget-object v0, p1, Ln6/l$a;->d:Ljava/lang/String;

    sget v1, Ld7/j0;->a:I

    iput-object v0, p0, Ln6/l;->c:Ljava/lang/String;

    iget-object v0, p1, Ln6/l$a;->e:Ljava/lang/String;

    iput-object v0, p0, Ln6/l;->d:Ljava/lang/String;

    iget-object v0, p1, Ln6/l$a;->f:Ljava/lang/String;

    iput-object v0, p0, Ln6/l;->e:Ljava/lang/String;

    iget-object v0, p1, Ln6/l$a;->g:Landroid/net/Uri;

    iput-object v0, p0, Ln6/l;->g:Landroid/net/Uri;

    iget-object v0, p1, Ln6/l$a;->h:Ljava/lang/String;

    iput-object v0, p0, Ln6/l;->h:Ljava/lang/String;

    iget v0, p1, Ln6/l$a;->c:I

    iput v0, p0, Ln6/l;->f:I

    iget-object v0, p1, Ln6/l$a;->i:Ljava/lang/String;

    iput-object v0, p0, Ln6/l;->i:Ljava/lang/String;

    iget-object v0, p1, Ln6/l$a;->k:Ljava/lang/String;

    iput-object v0, p0, Ln6/l;->j:Ljava/lang/String;

    iget-object v0, p1, Ln6/l$a;->l:Ljava/lang/String;

    iput-object v0, p0, Ln6/l;->k:Ljava/lang/String;

    iget-object p1, p1, Ln6/l$a;->j:Ljava/lang/String;

    iput-object p1, p0, Ln6/l;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    goto/16 :goto_86

    :cond_4
    if-eqz p1, :cond_88

    const-class v0, Ln6/l;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_10

    goto/16 :goto_88

    :cond_10
    check-cast p1, Ln6/l;

    iget v0, p0, Ln6/l;->f:I

    iget v1, p1, Ln6/l;->f:I

    if-ne v0, v1, :cond_88

    iget-object v0, p0, Ln6/l;->a:Lq9/t;

    iget-object v1, p1, Ln6/l;->a:Lq9/t;

    invoke-virtual {v0, v1}, Lq9/t;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->b:Lq9/l0;

    iget-object v1, p1, Ln6/l;->b:Lq9/l0;

    invoke-virtual {v0, v1}, Lq9/r;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->d:Ljava/lang/String;

    iget-object v1, p1, Ln6/l;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->c:Ljava/lang/String;

    iget-object v1, p1, Ln6/l;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->e:Ljava/lang/String;

    iget-object v1, p1, Ln6/l;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->l:Ljava/lang/String;

    iget-object v1, p1, Ln6/l;->l:Ljava/lang/String;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->g:Landroid/net/Uri;

    iget-object v1, p1, Ln6/l;->g:Landroid/net/Uri;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->j:Ljava/lang/String;

    iget-object v1, p1, Ln6/l;->j:Ljava/lang/String;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->k:Ljava/lang/String;

    iget-object v1, p1, Ln6/l;->k:Ljava/lang/String;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->h:Ljava/lang/String;

    iget-object v1, p1, Ln6/l;->h:Ljava/lang/String;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ln6/l;->i:Ljava/lang/String;

    iget-object p1, p1, Ln6/l;->i:Ljava/lang/String;

    invoke-static {v0, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_88

    :goto_86
    const/4 p1, 0x1

    return p1

    :cond_88
    :goto_88
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 5

    iget-object v0, p0, Ln6/l;->a:Lq9/t;

    invoke-virtual {v0}, Lq9/t;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0xd9

    const/16 v1, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Ln6/l;->b:Lq9/l0;

    invoke-virtual {v2}, Lq9/r;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Ln6/l;->d:Ljava/lang/String;

    invoke-static {v2, v1, v0}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v2, p0, Ln6/l;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v2, p0, Ln6/l;->e:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget v2, p0, Ln6/l;->f:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    const/4 v2, 0x0

    iget-object v3, p0, Ln6/l;->l:Ljava/lang/String;

    if-nez v3, :cond_33

    const/4 v3, 0x0

    goto :goto_37

    :cond_33
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_37
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Ln6/l;->g:Landroid/net/Uri;

    if-nez v3, :cond_40

    const/4 v3, 0x0

    goto :goto_44

    :cond_40
    invoke-virtual {v3}, Landroid/net/Uri;->hashCode()I

    move-result v3

    :goto_44
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Ln6/l;->j:Ljava/lang/String;

    if-nez v3, :cond_4d

    const/4 v3, 0x0

    goto :goto_51

    :cond_4d
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_51
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Ln6/l;->k:Ljava/lang/String;

    if-nez v3, :cond_5a

    const/4 v3, 0x0

    goto :goto_5e

    :cond_5a
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_5e
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Ln6/l;->h:Ljava/lang/String;

    if-nez v3, :cond_67

    const/4 v3, 0x0

    goto :goto_6b

    :cond_67
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_6b
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ln6/l;->i:Ljava/lang/String;

    if-nez v1, :cond_73

    goto :goto_77

    :cond_73
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_77
    add-int/2addr v0, v2

    return v0
.end method

###### Class n6.l.a (n6.l$a)
.class public final Ln6/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lq9/r$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/r$a<",
            "Ln6/a;",
            ">;"
        }
    .end annotation
.end field

.field public c:I

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Landroid/net/Uri;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ln6/l$a;->a:Ljava/util/HashMap;

    new-instance v0, Lq9/r$a;

    invoke-direct {v0}, Lq9/r$a;-><init>()V

    iput-object v0, p0, Ln6/l$a;->b:Lq9/r$a;

    const/4 v0, -0x1

    iput v0, p0, Ln6/l$a;->c:I

    return-void
.end method


# virtual methods
.method public final a()Ln6/l;
    .registers 3

    iget-object v0, p0, Ln6/l$a;->d:Ljava/lang/String;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ln6/l$a;->e:Ljava/lang/String;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ln6/l$a;->f:Ljava/lang/String;

    if-eqz v0, :cond_12

    new-instance v0, Ln6/l;

    invoke-direct {v0, p0}, Ln6/l;-><init>(Ln6/l$a;)V

    return-object v0

    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "One of more mandatory SDP fields are not set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
