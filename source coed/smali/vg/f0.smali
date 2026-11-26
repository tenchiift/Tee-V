###### Class vg.f0 (vg.f0)
.class public final synthetic Lvg/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Ljava/util/LinkedHashMap;

.field public final synthetic c:Lvg/g0;

.field public final synthetic d:Z

.field public final synthetic e:Z

.field public final synthetic f:Z

.field public final synthetic g:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/LinkedHashMap;Lvg/g0;ZZZLpc/l;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/f0;->a:Ljava/lang/String;

    iput-object p2, p0, Lvg/f0;->b:Ljava/util/LinkedHashMap;

    iput-object p3, p0, Lvg/f0;->c:Lvg/g0;

    iput-boolean p4, p0, Lvg/f0;->d:Z

    iput-boolean p5, p0, Lvg/f0;->e:Z

    iput-boolean p6, p0, Lvg/f0;->f:Z

    iput-object p7, p0, Lvg/f0;->g:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    const-wide v0, 0x3cd000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x3cd400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lvg/f0;->a:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v1, v0, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_71

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_71

    const-wide v0, 0x3cd800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v5, p0, Lvg/f0;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-wide v6, 0x3cdf00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v4, p0, Lvg/f0;->c:Lvg/g0;

    iget-object v0, v4, Lvg/g0;->b:Ljava/lang/String;

    invoke-static {v0, p1, p2, v3}, Lxc/l;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x3ce900000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    iput-object p1, v4, Lvg/g0;->b:Ljava/lang/String;

    iget-boolean v6, p0, Lvg/f0;->d:Z

    iget-boolean v7, p0, Lvg/f0;->e:Z

    iget-boolean v8, p0, Lvg/f0;->f:Z

    iget-object v9, p0, Lvg/f0;->g:Lpc/l;

    invoke-virtual/range {v4 .. v9}, Lvg/g0;->d(Ljava/util/LinkedHashMap;ZZZLpc/l;)V

    const/4 v3, 0x1

    :cond_71
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
