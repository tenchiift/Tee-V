###### Class com.google.android.gms.internal.cast.n (com.google.android.gms.internal.cast.n)
.class public final Lcom/google/android/gms/internal/cast/n;
.super Lm7/a;


# instance fields
.field public final b:Landroid/widget/ImageView;

.field public final c:Lcom/google/android/gms/cast/framework/media/ImageHints;

.field public final d:Landroid/graphics/Bitmap;

.field public final e:Landroid/view/View;

.field public final f:Lk7/a;

.field public final g:Ll7/b;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;Lcom/google/android/gms/cast/framework/media/ImageHints;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0}, Lm7/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/n;->b:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/n;->c:Lcom/google/android/gms/cast/framework/media/ImageHints;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/n;->d:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/google/android/gms/internal/cast/n;->e:Landroid/view/View;

    invoke-static {p2}, Lj7/b;->d(Landroid/content/Context;)Lj7/b;

    move-result-object p3

    if-eqz p3, :cond_24

    const-string p4, "Must be called from the main thread."

    invoke-static {p4}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object p3, p3, Lj7/b;->e:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-object p3, p3, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    if-eqz p3, :cond_21

    invoke-virtual {p3}, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->f()Lk7/a;

    move-result-object p1

    :cond_21
    iput-object p1, p0, Lcom/google/android/gms/internal/cast/n;->f:Lk7/a;

    goto :goto_26

    :cond_24
    iput-object p1, p0, Lcom/google/android/gms/internal/cast/n;->f:Lk7/a;

    :goto_26
    new-instance p1, Ll7/b;

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Ll7/b;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/n;->g:Ll7/b;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/n;->g()V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 3

    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    new-instance p1, Lcom/google/android/gms/internal/cast/m;

    invoke-direct {p1, p0}, Lcom/google/android/gms/internal/cast/m;-><init>(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/n;->g:Ll7/b;

    iput-object p1, v0, Ll7/b;->e:Ll7/a;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/n;->f()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/n;->g()V

    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/n;->g:Ll7/b;

    invoke-virtual {v0}, Ll7/b;->b()V

    const/4 v1, 0x0

    iput-object v1, v0, Ll7/b;->e:Ll7/a;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/n;->f()V

    iput-object v1, p0, Lm7/a;->a:Lk7/d;

    return-void
.end method

.method public final f()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/n;->b:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/n;->e:Landroid/view/View;

    if-eqz v1, :cond_e

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_e
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/n;->d:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_15

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_15
    return-void
.end method

.method public final g()V
    .registers 5

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_4c

    :cond_b
    invoke-virtual {v0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    goto :goto_40

    :cond_13
    iget-object v2, p0, Lcom/google/android/gms/internal/cast/n;->f:Lk7/a;

    if-eqz v2, :cond_29

    iget-object v2, v0, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    iget-object v3, p0, Lcom/google/android/gms/internal/cast/n;->c:Lcom/google/android/gms/cast/framework/media/ImageHints;

    iget v3, v3, Lcom/google/android/gms/cast/framework/media/ImageHints;->a:I

    invoke-static {v2}, Lk7/a;->a(Lcom/google/android/gms/cast/MediaMetadata;)Lcom/google/android/gms/common/images/WebImage;

    move-result-object v2

    if-eqz v2, :cond_29

    iget-object v2, v2, Lcom/google/android/gms/common/images/WebImage;->b:Landroid/net/Uri;

    if-eqz v2, :cond_29

    move-object v1, v2

    goto :goto_40

    :cond_29
    iget-object v0, v0, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    if-eqz v0, :cond_40

    iget-object v0, v0, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    if-eqz v0, :cond_40

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_40

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/images/WebImage;

    iget-object v1, v0, Lcom/google/android/gms/common/images/WebImage;->b:Landroid/net/Uri;

    :cond_40
    :goto_40
    if-nez v1, :cond_46

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/n;->f()V

    return-void

    :cond_46
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/n;->g:Ll7/b;

    invoke-virtual {v0, v1}, Ll7/b;->a(Landroid/net/Uri;)V

    return-void

    :cond_4c
    :goto_4c
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/n;->f()V

    return-void
.end method
