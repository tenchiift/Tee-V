###### Class kg.z2 (kg.z2)
.class public final Lkg/z2;
.super Lkg/z0;


# direct methods
.method public static final b(Landroid/app/Activity;)V
    .registers 6

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13052e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f13044a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " ("

    const-string v4, ")"

    invoke-static {v1, v3, v2, v4}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    sget-object v1, Lkg/f3;->D:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v1, Ljg/w;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Ljg/w;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, p0, v4, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    return-void
.end method

###### Class kg.z2.a (kg.z2$a)
.class public final Lkg/z2$a;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lh3/h;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "studio.scillarium.ottnavigator.config.ConfigWallpaper$17$openInput$1$1$result$1"
    f = "ConfigWallpaper.kt"
    l = {
        0x4e
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lh3/g;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lh3/g;Lgc/d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lh3/g;",
            "Lgc/d<",
            "-",
            "Lkg/z2$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lkg/z2$a;->b:Landroid/app/Activity;

    iput-object p2, p0, Lkg/z2$a;->c:Lh3/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, Lkg/z2$a;

    iget-object v0, p0, Lkg/z2$a;->b:Landroid/app/Activity;

    iget-object v1, p0, Lkg/z2$a;->c:Lh3/g;

    invoke-direct {p1, v0, v1, p2}, Lkg/z2$a;-><init>(Landroid/app/Activity;Lh3/g;Lgc/d;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lkg/z2$a;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lkg/z2$a;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lkg/z2$a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lkg/z2$a;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    if-ne v0, v1, :cond_b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lkg/z2$a;->b:Landroid/app/Activity;

    invoke-static {p1}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object p1

    iput v1, p0, Lkg/z2$a;->a:I

    iget-object v0, p0, Lkg/z2$a;->c:Lh3/g;

    invoke-interface {p1, v0, p0}, Ly2/d;->c(Lh3/g;Lic/i;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_29

    return-object v0

    :cond_29
    return-object p1
.end method

###### Class kg.z2.b (kg.z2$b)
.class public final Lkg/z2$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Lh3/h;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lsh/x;Lh3/h;Landroid/app/Activity;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/z2$b;->a:Lsh/x;

    iput-object p2, p0, Lkg/z2$b;->b:Lh3/h;

    iput-object p3, p0, Lkg/z2$b;->c:Landroid/app/Activity;

    iput-object p4, p0, Lkg/z2$b;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lkg/z2$b;->a:Lsh/x;

    invoke-virtual {v1}, Lsh/x;->b()V

    iget-object v1, p0, Lkg/z2$b;->b:Lh3/h;

    instance-of v1, v1, Lh3/e;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a} :catch_24

    iget-object v2, p0, Lkg/z2$b;->c:Landroid/app/Activity;

    if-eqz v1, :cond_26

    :try_start_e
    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f130195

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-static {v2}, Lkg/z2;->b(Landroid/app/Activity;)V

    return-void

    :catch_24
    move-exception v1

    goto :goto_39

    :cond_26
    sget-object v1, Lkg/f3;->D:Lcg/z;

    iget-object v3, p0, Lkg/z2$b;->d:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {v2}, Lvh/m1;->o(Landroid/app/Activity;)Lstudio/scillarium/ottnavigator/c;

    move-result-object v1

    if-eqz v1, :cond_38

    invoke-static {v1}, Lstudio/scillarium/ottnavigator/c;->V(Lstudio/scillarium/ottnavigator/c;)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_38} :catch_24

    :cond_38
    return-void

    :goto_39
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
