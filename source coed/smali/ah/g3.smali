###### Class ah.g3 (ah.g3)
.class public final Lah/g3;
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

    iput-object p2, p0, Lah/g3;->a:Ldg/a;

    iput-object p1, p0, Lah/g3;->b:Landroid/app/Activity;

    iput-object p3, p0, Lah/g3;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lah/g3;->a:Ldg/a;

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1b

    invoke-static {p1}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_1b

    :cond_18
    iput-object p1, v0, Ldg/a;->e:Ljava/lang/String;

    goto :goto_1e

    :cond_1b
    :goto_1b
    const/4 p1, 0x0

    iput-object p1, v0, Ldg/a;->e:Ljava/lang/String;

    :goto_1e
    sget-object p1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Lah/b3;->e(Ldg/a;)V

    iget-object p1, p0, Lah/g3;->b:Landroid/app/Activity;

    iget-object v1, p0, Lah/g3;->c:Lpc/a;

    invoke-static {p1, v0, v1}, Lah/b3;->f(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
