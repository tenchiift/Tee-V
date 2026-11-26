###### Class androidx.mediarouter.media.n0 (androidx.mediarouter.media.n0)
.class public final Landroidx/mediarouter/media/n0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/n0$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-boolean v0, p1, Landroidx/mediarouter/media/n0$a;->a:Z

    iput-boolean v0, p0, Landroidx/mediarouter/media/n0;->a:Z

    iget-boolean p1, p1, Landroidx/mediarouter/media/n0$a;->b:Z

    iput-boolean p1, p0, Landroidx/mediarouter/media/n0;->b:Z

    sget-object p1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    iput-object p1, p0, Landroidx/mediarouter/media/n0;->c:Landroid/os/Bundle;

    return-void
.end method

###### Class androidx.mediarouter.media.n0.a (androidx.mediarouter.media.n0$a)
.class public final Landroidx/mediarouter/media/n0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:Z
