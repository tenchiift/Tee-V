###### Class k2.r (k2.r)
.class public abstract Lk2/r;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/util/UUID;

.field public b:Lt2/p;

.field public c:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

###### Class k2.r.a (k2.r$a)
.class public abstract Lk2/r$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<B:",
        "Lk2/r$a<",
        "**>;W:",
        "Lk2/r;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public a:Ljava/util/UUID;

.field public b:Lt2/p;

.field public c:Ljava/util/HashSet;


# virtual methods
.method public final a()Lk2/m;
    .registers 9

    move-object v0, p0

    check-cast v0, Lk2/m$a;

    new-instance v1, Lk2/m;

    iget-object v2, v0, Lk2/r$a;->a:Ljava/util/UUID;

    iget-object v3, v0, Lk2/r$a;->b:Lt2/p;

    iget-object v0, v0, Lk2/r$a;->c:Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lk2/r;->a:Ljava/util/UUID;

    iput-object v3, v1, Lk2/r;->b:Lt2/p;

    iput-object v0, v1, Lk2/r;->c:Ljava/util/Set;

    iget-object v0, p0, Lk2/r$a;->b:Lt2/p;

    iget-object v0, v0, Lt2/p;->j:Lk2/c;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_29

    iget-object v3, v0, Lk2/c;->h:Lk2/d;

    iget-object v3, v3, Lk2/d;->a:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v3

    if-lez v3, :cond_29

    goto :goto_3c

    :cond_29
    iget-boolean v3, v0, Lk2/c;->d:Z

    if-nez v3, :cond_3c

    iget-boolean v3, v0, Lk2/c;->b:Z

    if-nez v3, :cond_3c

    const/16 v3, 0x17

    if-lt v2, v3, :cond_3a

    iget-boolean v0, v0, Lk2/c;->c:Z

    if-eqz v0, :cond_3a

    goto :goto_3c

    :cond_3a
    const/4 v0, 0x0

    goto :goto_3d

    :cond_3c
    :goto_3c
    const/4 v0, 0x1

    :goto_3d
    iget-object v2, p0, Lk2/r$a;->b:Lt2/p;

    iget-boolean v3, v2, Lt2/p;->q:Z

    if-eqz v3, :cond_5e

    if-nez v0, :cond_56

    iget-wide v2, v2, Lt2/p;->g:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_4e

    goto :goto_5e

    :cond_4e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Expedited jobs cannot be delayed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_56
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Expedited jobs only support network and storage constraints"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5e
    :goto_5e
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    iput-object v0, p0, Lk2/r$a;->a:Ljava/util/UUID;

    new-instance v0, Lt2/p;

    iget-object v2, p0, Lk2/r$a;->b:Lt2/p;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v3, Lk2/p;->a:Lk2/p;

    iput-object v3, v0, Lt2/p;->b:Lk2/p;

    sget-object v3, Landroidx/work/b;->c:Landroidx/work/b;

    iput-object v3, v0, Lt2/p;->e:Landroidx/work/b;

    iput-object v3, v0, Lt2/p;->f:Landroidx/work/b;

    sget-object v3, Lk2/c;->i:Lk2/c;

    iput-object v3, v0, Lt2/p;->j:Lk2/c;

    sget-object v3, Lk2/a;->a:Lk2/a;

    iput-object v3, v0, Lt2/p;->l:Lk2/a;

    const-wide/16 v3, 0x7530

    iput-wide v3, v0, Lt2/p;->m:J

    const-wide/16 v3, -0x1

    iput-wide v3, v0, Lt2/p;->p:J

    sget-object v5, Lk2/o;->a:Lk2/o;

    iput-object v5, v0, Lt2/p;->r:Lk2/o;

    iget-object v5, v2, Lt2/p;->a:Ljava/lang/String;

    iput-object v5, v0, Lt2/p;->a:Ljava/lang/String;

    iget-object v5, v2, Lt2/p;->c:Ljava/lang/String;

    iput-object v5, v0, Lt2/p;->c:Ljava/lang/String;

    iget-object v5, v2, Lt2/p;->b:Lk2/p;

    iput-object v5, v0, Lt2/p;->b:Lk2/p;

    iget-object v5, v2, Lt2/p;->d:Ljava/lang/String;

    iput-object v5, v0, Lt2/p;->d:Ljava/lang/String;

    new-instance v5, Landroidx/work/b;

    iget-object v6, v2, Lt2/p;->e:Landroidx/work/b;

    invoke-direct {v5, v6}, Landroidx/work/b;-><init>(Landroidx/work/b;)V

    iput-object v5, v0, Lt2/p;->e:Landroidx/work/b;

    new-instance v5, Landroidx/work/b;

    iget-object v6, v2, Lt2/p;->f:Landroidx/work/b;

    invoke-direct {v5, v6}, Landroidx/work/b;-><init>(Landroidx/work/b;)V

    iput-object v5, v0, Lt2/p;->f:Landroidx/work/b;

    iget-wide v5, v2, Lt2/p;->g:J

    iput-wide v5, v0, Lt2/p;->g:J

    iget-wide v5, v2, Lt2/p;->h:J

    iput-wide v5, v0, Lt2/p;->h:J

    iget-wide v5, v2, Lt2/p;->i:J

    iput-wide v5, v0, Lt2/p;->i:J

    new-instance v5, Lk2/c;

    iget-object v6, v2, Lt2/p;->j:Lk2/c;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    sget-object v7, Lk2/l;->a:Lk2/l;

    iput-object v7, v5, Lk2/c;->a:Lk2/l;

    iput-wide v3, v5, Lk2/c;->f:J

    iput-wide v3, v5, Lk2/c;->g:J

    new-instance v3, Lk2/d;

    invoke-direct {v3}, Lk2/d;-><init>()V

    iput-object v3, v5, Lk2/c;->h:Lk2/d;

    iget-boolean v3, v6, Lk2/c;->b:Z

    iput-boolean v3, v5, Lk2/c;->b:Z

    iget-boolean v3, v6, Lk2/c;->c:Z

    iput-boolean v3, v5, Lk2/c;->c:Z

    iget-object v3, v6, Lk2/c;->a:Lk2/l;

    iput-object v3, v5, Lk2/c;->a:Lk2/l;

    iget-boolean v3, v6, Lk2/c;->d:Z

    iput-boolean v3, v5, Lk2/c;->d:Z

    iget-boolean v3, v6, Lk2/c;->e:Z

    iput-boolean v3, v5, Lk2/c;->e:Z

    iget-object v3, v6, Lk2/c;->h:Lk2/d;

    iput-object v3, v5, Lk2/c;->h:Lk2/d;

    iput-object v5, v0, Lt2/p;->j:Lk2/c;

    iget v3, v2, Lt2/p;->k:I

    iput v3, v0, Lt2/p;->k:I

    iget-object v3, v2, Lt2/p;->l:Lk2/a;

    iput-object v3, v0, Lt2/p;->l:Lk2/a;

    iget-wide v3, v2, Lt2/p;->m:J

    iput-wide v3, v0, Lt2/p;->m:J

    iget-wide v3, v2, Lt2/p;->n:J

    iput-wide v3, v0, Lt2/p;->n:J

    iget-wide v3, v2, Lt2/p;->o:J

    iput-wide v3, v0, Lt2/p;->o:J

    iget-wide v3, v2, Lt2/p;->p:J

    iput-wide v3, v0, Lt2/p;->p:J

    iget-boolean v3, v2, Lt2/p;->q:Z

    iput-boolean v3, v0, Lt2/p;->q:Z

    iget-object v2, v2, Lt2/p;->r:Lk2/o;

    iput-object v2, v0, Lt2/p;->r:Lk2/o;

    iput-object v0, p0, Lk2/r$a;->b:Lt2/p;

    iget-object v2, p0, Lk2/r$a;->a:Ljava/util/UUID;

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lt2/p;->a:Ljava/lang/String;

    return-object v1
.end method
