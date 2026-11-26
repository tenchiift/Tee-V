###### Class kg.k (kg.k)
.class public final Lkg/k;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Ljava/util/ArrayList;

.field public c:Z

.field public d:Z

.field public e:Z

.field public final f:Z

.field public final g:Z

.field public final h:Z

.field public final i:Z

.field public j:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public k:Lkg/z0;

.field public final l:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/k;->a:Landroid/app/Activity;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lkg/k;->b:Ljava/util/ArrayList;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p1

    iput-boolean p1, p0, Lkg/k;->c:Z

    sget-object p1, Lkg/g3;->y0:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    const/4 v1, 0x0

    if-gez v2, :cond_25

    const/4 v2, 0x1

    goto :goto_26

    :cond_25
    const/4 v2, 0x0

    :goto_26
    iput-boolean v2, p0, Lkg/k;->d:Z

    invoke-virtual {p1, v0}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int p1, v2

    if-lez p1, :cond_30

    const/4 v1, 0x1

    :cond_30
    iput-boolean v1, p0, Lkg/k;->e:Z

    const/4 p1, 0x0

    invoke-static {p1}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result p1

    iput-boolean p1, p0, Lkg/k;->f:Z

    sget-object p1, Lkg/g3;->s0:Lkg/g3;

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    iput-boolean p1, p0, Lkg/k;->g:Z

    sget-boolean p1, Lstudio/scillarium/ottnavigator/a;->f:Z

    iput-boolean p1, p0, Lkg/k;->h:Z

    sget-object p1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result p1

    iput-boolean p1, p0, Lkg/k;->i:Z

    new-instance p1, Lag/z;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lag/z;-><init>(I)V

    iput-object p1, p0, Lkg/k;->l:Lag/z;

    return-void
.end method
