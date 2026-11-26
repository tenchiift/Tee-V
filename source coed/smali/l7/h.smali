###### Class l7.h (l7.h)
.class public final Ll7/h;
.super Landroid/support/v4/media/session/MediaSessionCompat$a;


# instance fields
.field public final synthetic f:Ll7/i;


# direct methods
.method public constructor <init>(Ll7/i;)V
    .registers 2

    iput-object p1, p0, Ll7/h;->f:Ll7/i;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaSessionCompat$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final B()V
    .registers 2

    iget-object v0, p0, Ll7/h;->f:Ll7/i;

    iget-object v0, v0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v0}, Lk7/d;->t()V

    return-void
.end method

.method public final X(J)V
    .registers 5

    new-instance v0, Li7/e;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Li7/e;-><init>(JZ)V

    iget-object p1, p0, Ll7/h;->f:Ll7/i;

    iget-object p1, p1, Ll7/i;->i:Lk7/d;

    invoke-virtual {p1, v0}, Lk7/d;->s(Li7/e;)Lcom/google/android/gms/common/api/internal/BasePendingResult;

    return-void
.end method

.method public final y(Landroid/content/Intent;)Z
    .registers 4

    const-string v0, "android.intent.extra.KEY_EVENT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/view/KeyEvent;

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x7f

    if-eq v0, v1, :cond_1a

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 v0, 0x7e

    if-ne p1, v0, :cond_21

    :cond_1a
    iget-object p1, p0, Ll7/h;->f:Ll7/i;

    iget-object p1, p1, Ll7/i;->i:Lk7/d;

    invoke-virtual {p1}, Lk7/d;->t()V

    :cond_21
    const/4 p1, 0x1

    return p1
.end method

.method public final z()V
    .registers 2

    iget-object v0, p0, Ll7/h;->f:Ll7/i;

    iget-object v0, v0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v0}, Lk7/d;->t()V

    return-void
.end method
