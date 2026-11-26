###### Class ah.x3 (ah.x3)
.class public final Lah/x3;
.super Ljava/lang/Object;


# static fields
.field public static a:Lcc/n;

.field public static final b:Lcc/n;

.field public static c:Lcc/n;

.field public static final d:Lcc/n;

.field public static e:J

.field public static f:J

.field public static g:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lag/d0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lag/d0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/x3;->a:Lcc/n;

    new-instance v0, Lah/x1;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lah/x1;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/x3;->b:Lcc/n;

    new-instance v0, Lah/s3;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lah/s3;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/x3;->c:Lcc/n;

    new-instance v0, Lah/e;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lah/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/x3;->d:Lcc/n;

    return-void
.end method

.method public static a()Z
    .registers 2

    invoke-static {}, Lah/x3;->b()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    goto :goto_17

    :cond_8
    sget-boolean v0, Lah/x3;->g:Z

    if-eqz v0, :cond_d

    goto :goto_17

    :cond_d
    sget-object v0, Lkg/g3;->i3:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x0

    return v0

    :cond_17
    :goto_17
    return v1
.end method

.method public static b()Z
    .registers 1

    sget-object v0, Lkg/g3;->W:Lkg/g3;

    invoke-virtual {v0}, Lkg/g3;->r()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static c(I)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, v0, :cond_17

    sget-object v1, Lah/x3;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lah/x3;->d:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2a

    :cond_17
    sget-object v1, Lah/x3;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lah/x3;->b:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2a
    iget-object v1, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_64

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_64

    :cond_3f
    if-ne p0, v0, :cond_44

    sget-wide v1, Lah/x3;->f:J

    goto :goto_46

    :cond_44
    sget-wide v1, Lah/x3;->e:J

    :goto_46
    sget-object p0, Lag/g0;->c:Lcc/n;

    sget-object p0, Lkg/g3;->X:Lkg/g3;

    invoke-virtual {p0, v0}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    add-long/2addr v3, v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v1, v5

    cmp-long p0, v3, v1

    if-gez p0, :cond_64

    return v0

    :cond_64
    :goto_64
    const/4 p0, 0x0

    return p0
.end method

.method public static d(Landroid/app/Activity;IZLpc/a;)V
    .registers 8

    const/4 v0, 0x1

    if-ne p1, v0, :cond_c

    sget-object v0, Lah/x3;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_14

    :cond_c
    sget-object v0, Lah/x3;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_14
    new-instance v1, Lsh/e0;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13013d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lah/t3;

    invoke-direct {v3, v0, p2, p1, p3}, Lah/t3;-><init>(Ljava/lang/String;ZILpc/a;)V

    invoke-direct {v1, v2, v3}, Lsh/e0;-><init>(Ljava/lang/String;Lpc/l;)V

    invoke-virtual {v1, p0}, Lsh/e0;->m(Landroid/app/Activity;)V

    return-void
.end method

.method public static e(ILandroid/app/Activity;Lpc/a;)V
    .registers 5

    invoke-static {p0}, Lah/x3;->c(I)Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v0, Lah/u3;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    const/4 p2, 0x1

    invoke-static {p1, p0, p2, v0}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_11
    invoke-interface {p2}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static f(Landroid/app/Activity;Lpc/a;)V
    .registers 6

    const/4 v0, 0x2

    invoke-static {v0}, Lah/x3;->c(I)Z

    move-result v1

    if-eqz v1, :cond_26

    sget-object v1, Lkg/g3;->j3:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_26

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_26

    new-instance v1, Lah/v3;

    const/4 v3, 0x0

    invoke-direct {v1, p1, v3}, Lah/v3;-><init>(Lpc/a;I)V

    invoke-static {p0, v0, v2, v1}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_26
    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static g(ILandroid/app/Activity;Lpc/a;)V
    .registers 8

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130120

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    sget-object v1, Lah/x3;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v1, Lah/q3;

    invoke-direct {v1, p0, p1, p2}, Lah/q3;-><init>(ILandroid/app/Activity;Lpc/a;)V

    invoke-virtual {v0, p1, v4, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    return-void
.end method

.method public static h(ILandroid/app/Activity;Lpc/a;)V
    .registers 8

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13011f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    sget-object v1, Lah/x3;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v1, Lah/r3;

    invoke-direct {v1, p0, p1, p2}, Lah/r3;-><init>(ILandroid/app/Activity;Lpc/a;)V

    invoke-virtual {v0, p1, v4, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    return-void
.end method

###### Class ah.x3.a (ah.x3$a)
.class public final Lah/x3$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpc/a;


# direct methods
.method public constructor <init>(Lpc/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/x3$a;->a:Lpc/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lah/x3$a;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class ah.x3.b (ah.x3$b)
.class public final Lah/x3$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Lpc/a;


# direct methods
.method public constructor <init>(ILandroid/app/Activity;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/x3$b;->a:Landroid/app/Activity;

    iput p1, p0, Lah/x3$b;->b:I

    iput-object p3, p0, Lah/x3$b;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    sget-object v0, Lah/x3;->a:Lcc/n;

    iget-object v0, p0, Lah/x3$b;->a:Landroid/app/Activity;

    iget v1, p0, Lah/x3$b;->b:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lah/x3$b;->c:Lpc/a;

    invoke-static {v1, v0, v2}, Lah/x3;->g(ILandroid/app/Activity;Lpc/a;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class ah.x3.c (ah.x3$c)
.class public final Lah/x3$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Lpc/a;


# direct methods
.method public constructor <init>(ILandroid/app/Activity;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/x3$c;->a:Landroid/app/Activity;

    iput p1, p0, Lah/x3$c;->b:I

    iput-object p3, p0, Lah/x3$c;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    sget-object v0, Lah/x3;->a:Lcc/n;

    iget-object v0, p0, Lah/x3$c;->a:Landroid/app/Activity;

    iget v1, p0, Lah/x3$c;->b:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lah/x3$c;->c:Lpc/a;

    invoke-static {v1, v0, v2}, Lah/x3;->h(ILandroid/app/Activity;Lpc/a;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class ah.q3 (ah.q3)
.class public final synthetic Lah/q3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Lpc/a;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/q3;->a:Landroid/app/Activity;

    iput p1, p0, Lah/q3;->b:I

    iput-object p3, p0, Lah/q3;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    const-wide/16 v2, 0x0

    iget-object v4, p0, Lah/q3;->c:Lpc/a;

    if-ne v0, v1, :cond_36

    invoke-static {p1}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    goto :goto_36

    :cond_14
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->W:Lkg/g3;

    invoke-static {v0, v1, p1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    new-instance v0, Lah/m2;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance p1, Lcc/n;

    invoke-direct {p1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object p1, Lah/x3;->a:Lcc/n;

    sget-object p1, Lah/x3;->a:Lcc/n;

    sput-wide v2, Lah/x3;->e:J

    sput-wide v2, Lah/x3;->f:J

    if-eqz v4, :cond_33

    invoke-interface {v4}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_33
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_36
    :goto_36
    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130120

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f130195

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, ": "

    invoke-static {v0, v5, p1, v5, v1}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    iget-object v1, p0, Lah/q3;->a:Landroid/app/Activity;

    invoke-static {v1, p1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    const/4 p1, 0x1

    iget v0, p0, Lah/q3;->b:I

    if-gt p1, v0, :cond_8e

    const/4 p1, 0x3

    if-ge v0, p1, :cond_8e

    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide/16 v5, 0x3e8

    long-to-double v5, v5

    const-wide/high16 v7, 0x3ff8000000000000L    # 1.5

    mul-double v7, v7, v5

    double-to-long v5, v7

    new-instance p1, Lah/x3$b;

    invoke-direct {p1, v0, v1, v4}, Lah/x3$b;-><init>(ILandroid/app/Activity;Lpc/a;)V

    cmp-long v0, v5, v2

    if-gtz v0, :cond_83

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_8e

    :cond_83
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_8e
    :goto_8e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class ah.r3 (ah.r3)
.class public final synthetic Lah/r3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Lpc/a;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/r3;->a:Landroid/app/Activity;

    iput p1, p0, Lah/r3;->b:I

    iput-object p3, p0, Lah/r3;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    iget-object v2, p0, Lah/r3;->c:Lpc/a;

    const-wide/16 v3, 0x0

    if-ne v0, v1, :cond_32

    invoke-static {p1}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    goto :goto_32

    :cond_14
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->Z:Lkg/g3;

    invoke-static {v0, v1, p1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    new-instance v0, Lah/m2;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance p1, Lcc/n;

    invoke-direct {p1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object p1, Lah/x3;->c:Lcc/n;

    sput-wide v3, Lah/x3;->f:J

    if-eqz v2, :cond_2f

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_2f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_32
    :goto_32
    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f13011f

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f130195

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, ": "

    invoke-static {v0, v5, p1, v5, v1}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    iget-object v1, p0, Lah/r3;->a:Landroid/app/Activity;

    invoke-static {v1, p1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    const/4 p1, 0x1

    iget v0, p0, Lah/r3;->b:I

    if-gt p1, v0, :cond_8a

    const/4 p1, 0x3

    if-ge v0, p1, :cond_8a

    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide/16 v5, 0x3e8

    long-to-double v5, v5

    const-wide/high16 v7, 0x3ff8000000000000L    # 1.5

    mul-double v7, v7, v5

    double-to-long v5, v7

    new-instance p1, Lah/x3$c;

    invoke-direct {p1, v0, v1, v2}, Lah/x3$c;-><init>(ILandroid/app/Activity;Lpc/a;)V

    cmp-long v0, v5, v3

    if-gtz v0, :cond_7f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_8a

    :cond_7f
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_8a
    :goto_8a
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class ah.t3 (ah.t3)
.class public final synthetic Lah/t3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Z

.field public final synthetic c:I

.field public final synthetic d:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZILpc/a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/t3;->a:Ljava/lang/String;

    iput-boolean p2, p0, Lah/t3;->b:Z

    iput p3, p0, Lah/t3;->c:I

    iput-object p4, p0, Lah/t3;->d:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lah/t3;->a:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_5d

    :cond_c
    iget-boolean p1, p0, Lah/t3;->b:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_2c

    iget p1, p0, Lah/t3;->c:I

    if-ne p1, v0, :cond_21

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    sput-wide v1, Lah/x3;->f:J

    goto :goto_2c

    :cond_21
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    sput-wide v1, Lah/x3;->e:J

    :cond_2c
    :goto_2c
    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance p1, Lah/x3$a;

    iget-object v3, p0, Lah/t3;->d:Lpc/a;

    invoke-direct {p1, v3}, Lah/x3$a;-><init>(Lpc/a;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_51

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_4f
    const/4 p1, 0x1

    goto :goto_5d

    :cond_51
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4f

    :goto_5d
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
