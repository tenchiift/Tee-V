###### Class x3.j (x3.j)
.class public final Lx3/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lt3/e;

.field public final c:Ly3/c;

.field public final d:Lx3/m;

.field public final e:Ljava/util/concurrent/Executor;

.field public final f:Lz3/b;

.field public final g:La4/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lt3/e;Ly3/c;Lx3/m;Ljava/util/concurrent/Executor;Lz3/b;La4/a;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx3/j;->a:Landroid/content/Context;

    iput-object p2, p0, Lx3/j;->b:Lt3/e;

    iput-object p3, p0, Lx3/j;->c:Ly3/c;

    iput-object p4, p0, Lx3/j;->d:Lx3/m;

    iput-object p5, p0, Lx3/j;->e:Ljava/util/concurrent/Executor;

    iput-object p6, p0, Lx3/j;->f:Lz3/b;

    iput-object p7, p0, Lx3/j;->g:La4/a;

    return-void
.end method


# virtual methods
.method public final a(Ls3/c;I)V
    .registers 12

    iget-object v0, p0, Lx3/j;->b:Lt3/e;

    iget-object v1, p1, Ls3/c;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Lt3/e;->get(Ljava/lang/String;)Lt3/k;

    move-result-object v0

    new-instance v1, Lw4/b;

    invoke-direct {v1, p0, p1}, Lw4/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v2, p0, Lx3/j;->f:Lz3/b;

    invoke-interface {v2, v1}, Lz3/b;->a(Lz3/b$a;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_21

    return-void

    :cond_21
    if-nez v0, :cond_3d

    const-string v0, "Uploader"

    invoke-static {v0}, Lh3/k;->b(Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown backend for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    new-instance v0, Lt3/b;

    sget-object v1, Lt3/f$a;->c:Lt3/f$a;

    const-wide/16 v3, -0x1

    invoke-direct {v0, v1, v3, v4}, Lt3/b;-><init>(Lt3/f$a;J)V

    :goto_3b
    move-object v5, v0

    goto :goto_66

    :cond_3d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_46
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ly3/d;

    invoke-virtual {v4}, Ly3/d;->a()Ls3/f;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :cond_5a
    iget-object v3, p1, Ls3/c;->b:[B

    new-instance v4, Lt3/a;

    invoke-direct {v4, v1, v3}, Lt3/a;-><init>(Ljava/util/ArrayList;[B)V

    invoke-interface {v0, v4}, Lt3/k;->a(Lt3/a;)Lt3/b;

    move-result-object v0

    goto :goto_3b

    :goto_66
    new-instance v3, Lx3/h;

    move-object v4, p0

    move-object v7, p1

    move v8, p2

    invoke-direct/range {v3 .. v8}, Lx3/h;-><init>(Lx3/j;Lt3/f;Ljava/lang/Iterable;Ls3/c;I)V

    invoke-interface {v2, v3}, Lz3/b;->a(Lz3/b$a;)Ljava/lang/Object;

    return-void
.end method

###### Class x3.h (x3.h)
.class public final synthetic Lx3/h;
.super Ljava/lang/Object;

# interfaces
.implements Lz3/b$a;


# instance fields
.field public final a:Lx3/j;

.field public final b:Lt3/f;

.field public final c:Ljava/lang/Iterable;

.field public final d:Ls3/c;

.field public final e:I


# direct methods
.method public constructor <init>(Lx3/j;Lt3/f;Ljava/lang/Iterable;Ls3/c;I)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx3/h;->a:Lx3/j;

    iput-object p2, p0, Lx3/h;->b:Lt3/f;

    iput-object p3, p0, Lx3/h;->c:Ljava/lang/Iterable;

    iput-object p4, p0, Lx3/h;->d:Ls3/c;

    iput p5, p0, Lx3/h;->e:I

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/Object;
    .registers 12

    iget-object v0, p0, Lx3/h;->a:Lx3/j;

    iget-object v1, v0, Lx3/j;->d:Lx3/m;

    iget-object v2, v0, Lx3/j;->c:Ly3/c;

    iget-object v3, p0, Lx3/h;->b:Lt3/f;

    invoke-virtual {v3}, Lt3/f;->b()Lt3/f$a;

    move-result-object v4

    sget-object v5, Lt3/f$a;->b:Lt3/f$a;

    iget-object v6, p0, Lx3/h;->c:Ljava/lang/Iterable;

    iget-object v7, p0, Lx3/h;->d:Ls3/c;

    const/4 v8, 0x1

    if-ne v4, v5, :cond_1f

    invoke-interface {v2, v6}, Ly3/c;->y(Ljava/lang/Iterable;)V

    iget v0, p0, Lx3/h;->e:I

    add-int/2addr v0, v8

    invoke-interface {v1, v7, v0}, Lx3/m;->a(Ls3/i;I)V

    goto :goto_41

    :cond_1f
    invoke-interface {v2, v6}, Ly3/c;->f(Ljava/lang/Iterable;)V

    invoke-virtual {v3}, Lt3/f;->b()Lt3/f$a;

    move-result-object v4

    sget-object v5, Lt3/f$a;->a:Lt3/f$a;

    if-ne v4, v5, :cond_38

    iget-object v0, v0, Lx3/j;->g:La4/a;

    invoke-interface {v0}, La4/a;->a()J

    move-result-wide v4

    invoke-virtual {v3}, Lt3/f;->a()J

    move-result-wide v9

    add-long/2addr v9, v4

    invoke-interface {v2, v9, v10, v7}, Ly3/c;->t(JLs3/c;)V

    :cond_38
    invoke-interface {v2, v7}, Ly3/c;->B(Ls3/c;)Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-interface {v1, v7, v8}, Lx3/m;->a(Ls3/i;I)V

    :cond_41
    :goto_41
    const/4 v0, 0x0

    return-object v0
.end method
