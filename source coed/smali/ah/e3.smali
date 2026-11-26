###### Class ah.e3 (ah.e3)
.class public final Lah/e3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ldg/a;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldg/a;Ljava/lang/String;Landroid/app/Activity;Lpc/a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldg/a;",
            "Ljava/lang/String;",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/e3;->a:Ldg/a;

    iput-object p2, p0, Lah/e3;->b:Ljava/lang/String;

    iput-object p3, p0, Lah/e3;->c:Landroid/app/Activity;

    iput-object p4, p0, Lah/e3;->d:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lah/e3;->b:Ljava/lang/String;

    iget-object v1, p0, Lah/e3;->a:Ldg/a;

    iput-object v0, v1, Ldg/a;->d:Ljava/lang/String;

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v1}, Lah/b3;->e(Ldg/a;)V

    iget-object v0, p0, Lah/e3;->c:Landroid/app/Activity;

    iget-object v2, p0, Lah/e3;->d:Lpc/a;

    invoke-static {v0, v1, v2}, Lah/b3;->f(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
