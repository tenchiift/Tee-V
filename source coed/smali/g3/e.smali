###### Class g3.e (g3.e)
.class public final Lg3/e;
.super Landroid/net/ConnectivityManager$NetworkCallback;


# instance fields
.field public final synthetic a:Lg3/f;


# direct methods
.method public constructor <init>(Lg3/f;)V
    .registers 2

    iput-object p1, p0, Lg3/e;->a:Lg3/f;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAvailable(Landroid/net/Network;)V
    .registers 4

    iget-object v0, p0, Lg3/e;->a:Lg3/f;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lg3/f;->b(Lg3/f;Landroid/net/Network;Z)V

    return-void
.end method

.method public final onLost(Landroid/net/Network;)V
    .registers 4

    iget-object v0, p0, Lg3/e;->a:Lg3/f;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lg3/f;->b(Lg3/f;Landroid/net/Network;Z)V

    return-void
.end method
