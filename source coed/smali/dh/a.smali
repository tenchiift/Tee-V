###### Class dh.a (dh.a)
.class public final synthetic Ldh/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Ldh/j;


# direct methods
.method public synthetic constructor <init>(ZLdh/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Ldh/a;->a:Z

    iput-object p2, p0, Ldh/a;->b:Ldh/j;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-boolean v0, p0, Ldh/a;->a:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, Ldh/a;->b:Ldh/j;

    iget-boolean v1, v0, Ldh/j;->d:Z

    if-nez v1, :cond_1d

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-static {v1}, Lah/p2;->m(Z)V

    iput-boolean v1, v0, Ldh/j;->d:Z

    invoke-virtual {v0}, Ldh/j;->g()V

    :cond_1d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
