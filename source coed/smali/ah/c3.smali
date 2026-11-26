###### Class ah.c3 (ah.c3)
.class public final Lah/c3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ldg/a;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/c3;->a:Ldg/a;

    iput-object p1, p0, Lah/c3;->b:Landroid/app/Activity;

    iput-object p3, p0, Lah/c3;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lah/c3;->a:Ldg/a;

    if-eqz p1, :cond_19

    iget-object v1, v0, Ldg/a;->b:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    iput-object p1, v0, Ldg/a;->b:Ljava/lang/String;

    sget-object p1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Lah/b3;->e(Ldg/a;)V

    :cond_19
    sget-object p1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object p1, p0, Lah/c3;->b:Landroid/app/Activity;

    iget-object v1, p0, Lah/c3;->c:Lpc/a;

    invoke-static {p1, v0, v1}, Lah/b3;->f(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
