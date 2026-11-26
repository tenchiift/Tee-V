###### Class s3.m (s3.m)
.class public final Ls3/m;
.super Ljava/lang/Object;

# interfaces
.implements Lu3/b;


# instance fields
.field public final a:Lw3/c;

.field public final b:Lx3/k;

.field public final c:Lqd/d;


# direct methods
.method public constructor <init>(Lw3/c;Lx3/k;Lqd/d;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls3/m;->a:Lw3/c;

    iput-object p2, p0, Ls3/m;->b:Lx3/k;

    iput-object p3, p0, Ls3/m;->c:Lqd/d;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 7

    new-instance v1, La4/c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, La4/b;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iget-object v0, p0, Ls3/m;->a:Lw3/c;

    invoke-virtual {v0}, Lw3/c;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lw3/d;

    iget-object v0, p0, Ls3/m;->b:Lx3/k;

    invoke-virtual {v0}, Lx3/k;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lx3/j;

    iget-object v0, p0, Ls3/m;->c:Lqd/d;

    invoke-virtual {v0}, Lqd/d;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lx3/l;

    new-instance v0, Ls3/k;

    invoke-direct/range {v0 .. v5}, Ls3/k;-><init>(La4/a;La4/a;Lw3/d;Lx3/j;Lx3/l;)V

    return-object v0
.end method
