###### Class rh.w (rh.w)
.class public final Lrh/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

.field public final synthetic c:Z

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lfg/c;

.field public final synthetic f:Lng/e;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;ZLpc/a;Lfg/c;Lng/e;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/w;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lrh/w;->b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    iput-boolean p3, p0, Lrh/w;->c:Z

    iput-object p4, p0, Lrh/w;->d:Lpc/a;

    iput-object p5, p0, Lrh/w;->e:Lfg/c;

    iput-object p6, p0, Lrh/w;->f:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lrh/w;->b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    :try_start_2
    iget-object v1, p0, Lrh/w;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_d

    goto :goto_53

    :cond_d
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_53

    :cond_14
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v1

    invoke-virtual {v1}, Ltg/h;->a()V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v1

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->a:Landroid/view/SurfaceView;

    iput-object v2, v1, Ltg/h;->c:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v1

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->b:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    iput-object v2, v1, Ltg/h;->d:Landroid/widget/VideoView;

    iget-boolean v1, p0, Lrh/w;->c:Z

    if-eqz v1, :cond_39

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v1

    invoke-virtual {v1}, Ltg/h;->j()V

    goto :goto_39

    :catch_37
    move-exception v0

    goto :goto_54

    :cond_39
    :goto_39
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v0

    new-instance v1, Lrh/x;

    iget-object v2, p0, Lrh/w;->e:Lfg/c;

    iget-object v3, p0, Lrh/w;->f:Lng/e;

    invoke-direct {v1, v2, v3}, Lrh/x;-><init>(Lfg/c;Lng/e;)V

    iput-object v1, v0, Ltg/h;->f:Lpc/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ltg/h;->h(Z)V

    iget-object v0, p0, Lrh/w;->d:Lpc/a;

    if-eqz v0, :cond_53

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_53} :catch_37

    :cond_53
    :goto_53
    return-void

    :goto_54
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
