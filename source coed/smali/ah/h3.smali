###### Class ah.h3 (ah.h3)
.class public final Lah/h3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Ldg/a;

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
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ldg/a;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/h3;->a:Landroid/app/Activity;

    iput-object p2, p0, Lah/h3;->b:Ldg/a;

    iput-object p3, p0, Lah/h3;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lah/h3;->b:Ldg/a;

    iget-object v1, p0, Lah/h3;->c:Lpc/a;

    iget-object v2, p0, Lah/h3;->a:Landroid/app/Activity;

    invoke-static {v2, v0, v1}, Lah/b3;->f(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
