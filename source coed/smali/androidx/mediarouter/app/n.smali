###### Class androidx.mediarouter.app.n (androidx.mediarouter.app.n)
.class public final Landroidx/mediarouter/app/n;
.super Landroidx/appcompat/app/w;


# static fields
.field public static final synthetic S:I


# instance fields
.field public A:Z

.field public B:Landroid/widget/ImageButton;

.field public C:Landroid/widget/Button;

.field public D:Landroid/widget/ImageView;

.field public E:Landroid/view/View;

.field public F:Landroid/widget/ImageView;

.field public G:Landroid/widget/TextView;

.field public H:Landroid/widget/TextView;

.field public I:Ljava/lang/String;

.field public J:Landroid/support/v4/media/session/MediaControllerCompat;

.field public final K:Landroidx/mediarouter/app/n$e;

.field public L:Landroid/support/v4/media/MediaDescriptionCompat;

.field public M:Landroidx/mediarouter/app/n$d;

.field public N:Landroid/graphics/Bitmap;

.field public O:Landroid/net/Uri;

.field public P:Z

.field public Q:Landroid/graphics/Bitmap;

.field public R:I

.field public final f:Landroidx/mediarouter/media/w;

.field public final g:Landroidx/mediarouter/app/n$g;

.field public h:Landroidx/mediarouter/media/v;

.field public i:Landroidx/mediarouter/media/w$g;

.field public final j:Ljava/util/ArrayList;

.field public final k:Ljava/util/ArrayList;

.field public final l:Ljava/util/ArrayList;

.field public final m:Ljava/util/ArrayList;

.field public final n:Landroid/content/Context;

.field public o:Z

.field public p:Z

.field public q:J

.field public final r:Landroidx/mediarouter/app/n$a;

.field public s:Landroidx/recyclerview/widget/RecyclerView;

.field public t:Landroidx/mediarouter/app/n$h;

.field public u:Landroidx/mediarouter/app/n$j;

.field public v:Ljava/util/HashMap;

.field public w:Landroidx/mediarouter/media/w$g;

.field public x:Ljava/util/HashMap;

.field public y:Z

.field public z:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "MediaRouteCtrlDialog"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroidx/mediarouter/app/q;->a(Landroid/content/Context;Z)Landroid/view/ContextThemeWrapper;

    move-result-object p1

    const v0, 0x7f040442

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->g(ILandroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_12

    invoke-static {p1}, Landroidx/mediarouter/app/q;->e(Landroid/content/Context;)I

    move-result v0

    :cond_12
    invoke-direct {p0, p1, v0}, Landroidx/appcompat/app/w;-><init>(Landroid/content/Context;I)V

    sget-object p1, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iput-object p1, p0, Landroidx/mediarouter/app/n;->h:Landroidx/mediarouter/media/v;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->j:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->k:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->l:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->m:Ljava/util/ArrayList;

    new-instance p1, Landroidx/mediarouter/app/n$a;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/n$a;-><init>(Landroidx/mediarouter/app/n;)V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->r:Landroidx/mediarouter/app/n$a;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-static {p1}, Landroidx/mediarouter/media/w;->c(Landroid/content/Context;)Landroidx/mediarouter/media/w;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/n;->f:Landroidx/mediarouter/media/w;

    new-instance p1, Landroidx/mediarouter/app/n$g;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/n$g;-><init>(Landroidx/mediarouter/app/n;)V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->g:Landroidx/mediarouter/app/n$g;

    invoke-static {}, Landroidx/mediarouter/media/w;->e()Landroidx/mediarouter/media/w$g;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    new-instance p1, Landroidx/mediarouter/app/n$e;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/n$e;-><init>(Landroidx/mediarouter/app/n;)V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->K:Landroidx/mediarouter/app/n$e;

    invoke-static {}, Landroidx/mediarouter/media/w;->d()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/n;->g(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    return-void
.end method


# virtual methods
.method public final e(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/mediarouter/media/w$g;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_2b

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v2

    if-nez v2, :cond_25

    iget-boolean v2, v1, Landroidx/mediarouter/media/w$g;->g:Z

    if-eqz v2, :cond_25

    iget-object v2, p0, Landroidx/mediarouter/app/n;->h:Landroidx/mediarouter/media/v;

    invoke-virtual {v1, v2}, Landroidx/mediarouter/media/w$g;->g(Landroidx/mediarouter/media/v;)Z

    move-result v2

    if-eqz v2, :cond_25

    iget-object v2, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    if-eq v2, v1, :cond_25

    goto :goto_28

    :cond_25
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_28
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_2b
    return-void
.end method

.method public final f()V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/app/n;->L:Landroid/support/v4/media/MediaDescriptionCompat;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v2, v1

    goto :goto_9

    :cond_7
    iget-object v2, v0, Landroid/support/v4/media/MediaDescriptionCompat;->e:Landroid/graphics/Bitmap;

    :goto_9
    if-nez v0, :cond_c

    goto :goto_e

    :cond_c
    iget-object v1, v0, Landroid/support/v4/media/MediaDescriptionCompat;->f:Landroid/net/Uri;

    :goto_e
    iget-object v0, p0, Landroidx/mediarouter/app/n;->M:Landroidx/mediarouter/app/n$d;

    if-nez v0, :cond_15

    iget-object v3, p0, Landroidx/mediarouter/app/n;->N:Landroid/graphics/Bitmap;

    goto :goto_17

    :cond_15
    iget-object v3, v0, Landroidx/mediarouter/app/n$d;->a:Landroid/graphics/Bitmap;

    :goto_17
    if-nez v0, :cond_1c

    iget-object v0, p0, Landroidx/mediarouter/app/n;->O:Landroid/net/Uri;

    goto :goto_1e

    :cond_1c
    iget-object v0, v0, Landroidx/mediarouter/app/n$d;->b:Landroid/net/Uri;

    :goto_1e
    if-ne v3, v2, :cond_29

    if-nez v3, :cond_28

    invoke-static {v0, v1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    :cond_28
    return-void

    :cond_29
    iget-object v0, p0, Landroidx/mediarouter/app/n;->M:Landroidx/mediarouter/app/n$d;

    if-eqz v0, :cond_31

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_31
    new-instance v0, Landroidx/mediarouter/app/n$d;

    invoke-direct {v0, p0}, Landroidx/mediarouter/app/n$d;-><init>(Landroidx/mediarouter/app/n;)V

    iput-object v0, p0, Landroidx/mediarouter/app/n;->M:Landroidx/mediarouter/app/n$d;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public final g(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/app/n;->J:Landroid/support/v4/media/session/MediaControllerCompat;

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/mediarouter/app/n;->K:Landroidx/mediarouter/app/n$e;

    if-eqz v0, :cond_c

    invoke-virtual {v0, v2}, Landroid/support/v4/media/session/MediaControllerCompat;->c(Landroid/support/v4/media/session/MediaControllerCompat$a;)V

    iput-object v1, p0, Landroidx/mediarouter/app/n;->J:Landroid/support/v4/media/session/MediaControllerCompat;

    :cond_c
    if-nez p1, :cond_f

    goto :goto_13

    :cond_f
    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->p:Z

    if-nez v0, :cond_14

    :goto_13
    return-void

    :cond_14
    new-instance v0, Landroid/support/v4/media/session/MediaControllerCompat;

    iget-object v3, p0, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-direct {v0, v3, p1}, Landroid/support/v4/media/session/MediaControllerCompat;-><init>(Landroid/content/Context;Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    iput-object v0, p0, Landroidx/mediarouter/app/n;->J:Landroid/support/v4/media/session/MediaControllerCompat;

    invoke-virtual {v0, v2}, Landroid/support/v4/media/session/MediaControllerCompat;->b(Landroid/support/v4/media/session/MediaControllerCompat$a;)V

    iget-object p1, p0, Landroidx/mediarouter/app/n;->J:Landroid/support/v4/media/session/MediaControllerCompat;

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat;->a:Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;->a:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p1

    if-eqz p1, :cond_47

    sget-object v0, Landroid/support/v4/media/MediaMetadataCompat;->d:Lv/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/media/MediaMetadata;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    sget-object v2, Landroid/support/v4/media/MediaMetadataCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, v0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/v4/media/MediaMetadataCompat;

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    iput-object p1, v2, Landroid/support/v4/media/MediaMetadataCompat;->b:Landroid/media/MediaMetadata;

    goto :goto_48

    :cond_47
    move-object v2, v1

    :goto_48
    if-nez v2, :cond_4b

    goto :goto_4f

    :cond_4b
    invoke-virtual {v2}, Landroid/support/v4/media/MediaMetadataCompat;->a()Landroid/support/v4/media/MediaDescriptionCompat;

    move-result-object v1

    :goto_4f
    iput-object v1, p0, Landroidx/mediarouter/app/n;->L:Landroid/support/v4/media/MediaDescriptionCompat;

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->f()V

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->j()V

    return-void
.end method

.method public final h(Landroidx/mediarouter/media/v;)V
    .registers 5

    if-eqz p1, :cond_1f

    iget-object v0, p0, Landroidx/mediarouter/app/n;->h:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    iput-object p1, p0, Landroidx/mediarouter/app/n;->h:Landroidx/mediarouter/media/v;

    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->p:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Landroidx/mediarouter/app/n;->f:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/app/n;->g:Landroidx/mediarouter/app/n$g;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->k()V

    :cond_1e
    return-void

    :cond_1f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "selector must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final i()V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050006

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    const/4 v3, -0x1

    if-nez v1, :cond_12

    const/4 v1, -0x1

    goto :goto_16

    :cond_12
    invoke-static {v0}, Landroidx/mediarouter/app/k;->a(Landroid/content/Context;)I

    move-result v1

    :goto_16
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_22

    :cond_21
    const/4 v3, -0x2

    :goto_22
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1, v3}, Landroid/view/Window;->setLayout(II)V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/mediarouter/app/n;->N:Landroid/graphics/Bitmap;

    iput-object v0, p0, Landroidx/mediarouter/app/n;->O:Landroid/net/Uri;

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->f()V

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->j()V

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->l()V

    return-void
.end method

.method public final j()V
    .registers 11

    iget-object v0, p0, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    const/4 v1, 0x1

    if-nez v0, :cond_e

    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->y:Z

    if-eqz v0, :cond_a

    goto :goto_e

    :cond_a
    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->o:Z

    xor-int/2addr v0, v1

    goto :goto_f

    :cond_e
    :goto_e
    const/4 v0, 0x1

    :goto_f
    if-eqz v0, :cond_14

    iput-boolean v1, p0, Landroidx/mediarouter/app/n;->A:Z

    return-void

    :cond_14
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/n;->A:Z

    iget-object v2, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$g;->f()Z

    move-result v2

    if-eqz v2, :cond_27

    iget-object v2, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v2

    if-eqz v2, :cond_2a

    :cond_27
    invoke-virtual {p0}, Landroidx/appcompat/app/w;->dismiss()V

    :cond_2a
    iget-boolean v2, p0, Landroidx/mediarouter/app/n;->P:Z

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-eqz v2, :cond_a0

    iget-object v2, p0, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_3d

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_3d

    const/4 v2, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v2, 0x0

    :goto_3e
    if-nez v2, :cond_a0

    iget-object v2, p0, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_a0

    iget-object v2, p0, Landroidx/mediarouter/app/n;->F:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v2, p0, Landroidx/mediarouter/app/n;->F:Landroid/widget/ImageView;

    iget-object v5, p0, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v2, p0, Landroidx/mediarouter/app/n;->F:Landroid/widget/ImageView;

    iget v5, p0, Landroidx/mediarouter/app/n;->R:I

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v2, p0, Landroidx/mediarouter/app/n;->E:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    iget-object v5, p0, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-static {v5}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object v5

    invoke-static {v5, v2}, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;)Landroid/renderscript/Allocation;

    move-result-object v6

    invoke-virtual {v6}, Landroid/renderscript/Allocation;->getType()Landroid/renderscript/Type;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;)Landroid/renderscript/Allocation;

    move-result-object v7

    invoke-static {v5}, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;

    move-result-object v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-virtual {v8, v9}, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V

    invoke-virtual {v8, v6}, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V

    invoke-virtual {v8, v7}, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v9

    invoke-virtual {v2, v9, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V

    invoke-virtual {v6}, Landroid/renderscript/Allocation;->destroy()V

    invoke-virtual {v7}, Landroid/renderscript/Allocation;->destroy()V

    invoke-virtual {v8}, Landroid/renderscript/BaseObj;->destroy()V

    invoke-virtual {v5}, Landroid/renderscript/RenderScript;->destroy()V

    iget-object v2, p0, Landroidx/mediarouter/app/n;->D:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_d2

    :cond_a0
    iget-object v2, p0, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_ab

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_ab

    goto :goto_ac

    :cond_ab
    const/4 v1, 0x0

    :goto_ac
    if-eqz v1, :cond_c3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t set artwork image with recycled bitmap: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MediaRouteCtrlDialog"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c3
    iget-object v1, p0, Landroidx/mediarouter/app/n;->F:Landroid/widget/ImageView;

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Landroidx/mediarouter/app/n;->E:Landroid/view/View;

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Landroidx/mediarouter/app/n;->D:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_d2
    iput-boolean v0, p0, Landroidx/mediarouter/app/n;->P:Z

    iput-object v3, p0, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    iput v0, p0, Landroidx/mediarouter/app/n;->R:I

    iget-object v1, p0, Landroidx/mediarouter/app/n;->L:Landroid/support/v4/media/MediaDescriptionCompat;

    if-nez v1, :cond_de

    move-object v1, v3

    goto :goto_e0

    :cond_de
    iget-object v1, v1, Landroid/support/v4/media/MediaDescriptionCompat;->b:Ljava/lang/CharSequence;

    :goto_e0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    iget-object v5, p0, Landroidx/mediarouter/app/n;->L:Landroid/support/v4/media/MediaDescriptionCompat;

    if-nez v5, :cond_e9

    goto :goto_eb

    :cond_e9
    iget-object v3, v5, Landroid/support/v4/media/MediaDescriptionCompat;->c:Ljava/lang/CharSequence;

    :goto_eb
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v2, :cond_f7

    iget-object v2, p0, Landroidx/mediarouter/app/n;->G:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_fe

    :cond_f7
    iget-object v1, p0, Landroidx/mediarouter/app/n;->G:Landroid/widget/TextView;

    iget-object v2, p0, Landroidx/mediarouter/app/n;->I:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_fe
    if-nez v5, :cond_10b

    iget-object v1, p0, Landroidx/mediarouter/app/n;->H:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Landroidx/mediarouter/app/n;->H:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_10b
    iget-object v0, p0, Landroidx/mediarouter/app/n;->H:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final k()V
    .registers 8

    iget-object v0, p0, Landroidx/mediarouter/app/n;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Landroidx/mediarouter/app/n;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v2, p0, Landroidx/mediarouter/app/n;->l:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v3, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v3, v3, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v3, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v3, v3, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v3, v3, Landroidx/mediarouter/media/w$f;->b:Ljava/util/ArrayList;

    invoke-static {v3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2e
    :goto_2e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_58

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/mediarouter/media/w$g;

    iget-object v5, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v5, v4}, Landroidx/mediarouter/media/w$g;->a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;

    move-result-object v5

    if-nez v5, :cond_43

    goto :goto_2e

    :cond_43
    iget-object v5, v5, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    if-eqz v5, :cond_4e

    iget-boolean v6, v5, Landroidx/mediarouter/media/p$b$b;->d:Z

    if-eqz v6, :cond_4e

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4e
    if-eqz v5, :cond_2e

    iget-boolean v5, v5, Landroidx/mediarouter/media/p$b$b;->e:Z

    if-eqz v5, :cond_2e

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    :cond_58
    invoke-virtual {p0, v1}, Landroidx/mediarouter/app/n;->e(Ljava/util/List;)V

    invoke-virtual {p0, v2}, Landroidx/mediarouter/app/n;->e(Ljava/util/List;)V

    sget-object v3, Landroidx/mediarouter/app/n$i;->a:Landroidx/mediarouter/app/n$i;

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v0, p0, Landroidx/mediarouter/app/n;->t:Landroidx/mediarouter/app/n$h;

    invoke-virtual {v0}, Landroidx/mediarouter/app/n$h;->d()V

    return-void
.end method

.method public final l()V
    .registers 8

    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->p:Z

    if-eqz v0, :cond_52

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroidx/mediarouter/app/n;->q:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    const/4 v4, 0x1

    cmp-long v5, v0, v2

    if-ltz v5, :cond_47

    iget-object v0, p0, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->y:Z

    if-eqz v0, :cond_1b

    goto :goto_1f

    :cond_1b
    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->o:Z

    xor-int/2addr v0, v4

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 v0, 0x1

    :goto_20
    if-eqz v0, :cond_25

    iput-boolean v4, p0, Landroidx/mediarouter/app/n;->z:Z

    return-void

    :cond_25
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/n;->z:Z

    iget-object v0, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->f()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v0

    if-eqz v0, :cond_3b

    :cond_38
    invoke-virtual {p0}, Landroidx/appcompat/app/w;->dismiss()V

    :cond_3b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/mediarouter/app/n;->q:J

    iget-object v0, p0, Landroidx/mediarouter/app/n;->t:Landroidx/mediarouter/app/n$h;

    invoke-virtual {v0}, Landroidx/mediarouter/app/n$h;->c()V

    return-void

    :cond_47
    iget-object v0, p0, Landroidx/mediarouter/app/n;->r:Landroidx/mediarouter/app/n$a;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeMessages(I)V

    iget-wide v5, p0, Landroidx/mediarouter/app/n;->q:J

    add-long/2addr v5, v2

    invoke-virtual {v0, v4, v5, v6}, Landroid/os/Handler;->sendEmptyMessageAtTime(IJ)Z

    :cond_52
    return-void
.end method

.method public final m()V
    .registers 2

    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->z:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->l()V

    :cond_7
    iget-boolean v0, p0, Landroidx/mediarouter/app/n;->A:Z

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->j()V

    :cond_e
    return-void
.end method

.method public final onAttachedToWindow()V
    .registers 5

    invoke-super {p0}, Landroid/app/Dialog;->onAttachedToWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/app/n;->p:Z

    iget-object v1, p0, Landroidx/mediarouter/app/n;->h:Landroidx/mediarouter/media/v;

    iget-object v2, p0, Landroidx/mediarouter/app/n;->g:Landroidx/mediarouter/app/n$g;

    iget-object v3, p0, Landroidx/mediarouter/app/n;->f:Landroidx/mediarouter/media/w;

    invoke-virtual {v3, v1, v2, v0}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->k()V

    invoke-static {}, Landroidx/mediarouter/media/w;->d()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/mediarouter/app/n;->g(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-super {p0, p1}, Landroidx/appcompat/app/w;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0137

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->setContentView(I)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-static {v0}, Landroidx/mediarouter/app/q;->h(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1d

    const v1, 0x7f060444

    goto :goto_20

    :cond_1d
    const v1, 0x7f060443

    :goto_20
    invoke-static {v1, v0}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const p1, 0x7f0a0c99

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Landroidx/mediarouter/app/n;->B:Landroid/widget/ImageButton;

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    iget-object p1, p0, Landroidx/mediarouter/app/n;->B:Landroid/widget/ImageButton;

    new-instance v2, Landroidx/mediarouter/app/n$b;

    invoke-direct {v2, p0}, Landroidx/mediarouter/app/n$b;-><init>(Landroidx/mediarouter/app/n;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a0ca9

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Landroidx/mediarouter/app/n;->C:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Landroidx/mediarouter/app/n;->C:Landroid/widget/Button;

    new-instance v2, Landroidx/mediarouter/app/n$c;

    invoke-direct {v2, p0}, Landroidx/mediarouter/app/n$c;-><init>(Landroidx/mediarouter/app/n;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Landroidx/mediarouter/app/n$h;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/n$h;-><init>(Landroidx/mediarouter/app/n;)V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->t:Landroidx/mediarouter/app/n$h;

    const p1, 0x7f0a0c9f

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Landroidx/mediarouter/app/n;->s:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Landroidx/mediarouter/app/n;->t:Landroidx/mediarouter/app/n$h;

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V

    iget-object p1, p0, Landroidx/mediarouter/app/n;->s:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    new-instance p1, Landroidx/mediarouter/app/n$j;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/n$j;-><init>(Landroidx/mediarouter/app/n;)V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->u:Landroidx/mediarouter/app/n$j;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->v:Ljava/util/HashMap;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n;->x:Ljava/util/HashMap;

    const p1, 0x7f0a0ca1

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Landroidx/mediarouter/app/n;->D:Landroid/widget/ImageView;

    const p1, 0x7f0a0ca2

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/n;->E:Landroid/view/View;

    const p1, 0x7f0a0ca0

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Landroidx/mediarouter/app/n;->F:Landroid/widget/ImageView;

    const p1, 0x7f0a0ca4

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Landroidx/mediarouter/app/n;->G:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const p1, 0x7f0a0ca3

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Landroidx/mediarouter/app/n;->H:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f130342

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/n;->I:Ljava/lang/String;

    iput-boolean v3, p0, Landroidx/mediarouter/app/n;->o:Z

    invoke-virtual {p0}, Landroidx/mediarouter/app/n;->i()V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/app/Dialog;->onDetachedFromWindow()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/n;->p:Z

    iget-object v0, p0, Landroidx/mediarouter/app/n;->f:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/app/n;->g:Landroidx/mediarouter/app/n$g;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    iget-object v0, p0, Landroidx/mediarouter/app/n;->r:Landroidx/mediarouter/app/n$a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Landroidx/mediarouter/app/n;->g(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    return-void
.end method

###### Class androidx.mediarouter.app.n.a (androidx.mediarouter.app.n$a)
.class public final Landroidx/mediarouter/app/n$a;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/n$a;->a:Landroidx/mediarouter/app/n;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 4

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    iget-object v1, p0, Landroidx/mediarouter/app/n$a;->a:Landroidx/mediarouter/app/n;

    if-eq p1, v0, :cond_16

    const/4 v0, 0x2

    if-eq p1, v0, :cond_b

    goto :goto_15

    :cond_b
    iget-object p1, v1, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    if-eqz p1, :cond_15

    const/4 p1, 0x0

    iput-object p1, v1, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v1}, Landroidx/mediarouter/app/n;->m()V

    :cond_15
    :goto_15
    return-void

    :cond_16
    invoke-virtual {v1}, Landroidx/mediarouter/app/n;->l()V

    return-void
.end method

###### Class androidx.mediarouter.app.n.b (androidx.mediarouter.app.n$b)
.class public final Landroidx/mediarouter/app/n$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n$b;->a:Landroidx/mediarouter/app/n;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/n$b;->a:Landroidx/mediarouter/app/n;

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

###### Class androidx.mediarouter.app.n.c (androidx.mediarouter.app.n$c)
.class public final Landroidx/mediarouter/app/n$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n$c;->a:Landroidx/mediarouter/app/n;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/n$c;->a:Landroidx/mediarouter/app/n;

    iget-object v0, p1, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->f()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p1, Landroidx/mediarouter/app/n;->f:Landroidx/mediarouter/media/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/mediarouter/media/w;->h(I)V

    :cond_13
    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

###### Class androidx.mediarouter.app.n.d (androidx.mediarouter.app.n$d)
.class public final Landroidx/mediarouter/app/n$d;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Landroid/graphics/Bitmap;

.field public final b:Landroid/net/Uri;

.field public c:I

.field public final synthetic d:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;)V
    .registers 5

    iput-object p1, p0, Landroidx/mediarouter/app/n$d;->d:Landroidx/mediarouter/app/n;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iget-object v0, p1, Landroidx/mediarouter/app/n;->L:Landroid/support/v4/media/MediaDescriptionCompat;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    move-object v0, v1

    goto :goto_e

    :cond_c
    iget-object v0, v0, Landroid/support/v4/media/MediaDescriptionCompat;->e:Landroid/graphics/Bitmap;

    :goto_e
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_1e

    const-string v0, "MediaRouteCtrlDialog"

    const-string v2, "Can\'t fetch the given art bitmap because it\'s already recycled."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    :cond_1e
    iput-object v0, p0, Landroidx/mediarouter/app/n$d;->a:Landroid/graphics/Bitmap;

    iget-object p1, p1, Landroidx/mediarouter/app/n;->L:Landroid/support/v4/media/MediaDescriptionCompat;

    if-nez p1, :cond_25

    goto :goto_27

    :cond_25
    iget-object v1, p1, Landroid/support/v4/media/MediaDescriptionCompat;->f:Landroid/net/Uri;

    :goto_27
    iput-object v1, p0, Landroidx/mediarouter/app/n$d;->b:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;)Ljava/io/BufferedInputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.resource"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    const-string v1, "content"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    const-string v1, "file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_3b

    :cond_21
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    const/16 v0, 0x7530

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    goto :goto_47

    :cond_3b
    :goto_3b
    iget-object v0, p0, Landroidx/mediarouter/app/n$d;->d:Landroidx/mediarouter/app/n;

    iget-object v0, v0, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    :goto_47
    if-nez p1, :cond_4b

    const/4 p1, 0x0

    return-object p1

    :cond_4b
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    check-cast p1, [Ljava/lang/Void;

    const-string p1, "Unable to open: "

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "MediaRouteCtrlDialog"

    const/4 v3, 0x0

    iget-object v4, p0, Landroidx/mediarouter/app/n$d;->a:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_f

    goto/16 :goto_bc

    :cond_f
    iget-object v4, p0, Landroidx/mediarouter/app/n$d;->b:Landroid/net/Uri;

    if-eqz v4, :cond_bb

    :try_start_13
    invoke-virtual {p0, v4}, Landroidx/mediarouter/app/n$d;->a(Landroid/net/Uri;)Ljava/io/BufferedInputStream;

    move-result-object v5
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_17} :catch_9c
    .catchall {:try_start_13 .. :try_end_17} :catchall_9a

    if-nez v5, :cond_35

    :try_start_19
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_28} :catch_32
    .catchall {:try_start_19 .. :try_end_28} :catchall_2e

    if-eqz v5, :cond_2d

    :cond_2a
    :goto_2a
    :try_start_2a
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2d} :catch_109

    :cond_2d
    return-object v3

    :catchall_2e
    move-exception p1

    move-object v3, v5

    goto/16 :goto_b5

    :catch_32
    move-exception v6

    goto/16 :goto_9e

    :cond_35
    :try_start_35
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v1, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v5, v3, v6}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-eqz v7, :cond_2a

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_45} :catch_32
    .catchall {:try_start_35 .. :try_end_45} :catchall_2e

    if-nez v7, :cond_48

    goto :goto_2a

    :cond_48
    :try_start_48
    invoke-virtual {v5}, Ljava/io/InputStream;->reset()V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4b} :catch_4c
    .catchall {:try_start_48 .. :try_end_4b} :catchall_2e

    goto :goto_6b

    :catch_4c
    :try_start_4c
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {p0, v4}, Landroidx/mediarouter/app/n$d;->a(Landroid/net/Uri;)Ljava/io/BufferedInputStream;

    move-result-object v5

    if-nez v5, :cond_6b

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_64} :catch_32
    .catchall {:try_start_4c .. :try_end_64} :catchall_2e

    if-eqz v5, :cond_109

    :goto_66
    :try_start_66
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_66 .. :try_end_69} :catch_109

    goto/16 :goto_109

    :cond_6b
    :goto_6b
    :try_start_6b
    iput-boolean v0, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iget-object v7, p0, Landroidx/mediarouter/app/n$d;->d:Landroidx/mediarouter/app/n;

    iget-object v7, v7, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f070458

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    iget v8, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v7

    if-eqz v7, :cond_90

    goto :goto_66

    :cond_90
    invoke-static {v5, v3, v6}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_94} :catch_32
    .catchall {:try_start_6b .. :try_end_94} :catchall_2e

    :try_start_94
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_97
    .catch Ljava/io/IOException; {:try_start_94 .. :try_end_97} :catch_98

    goto :goto_bc

    :catch_98
    nop

    goto :goto_bc

    :catchall_9a
    move-exception p1

    goto :goto_b5

    :catch_9c
    move-exception v6

    move-object v5, v3

    :goto_9e
    :try_start_9e
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_ad
    .catchall {:try_start_9e .. :try_end_ad} :catchall_2e

    if-eqz v5, :cond_bb

    :try_start_af
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_af .. :try_end_b2} :catch_b3

    goto :goto_bb

    :catch_b3
    nop

    goto :goto_bb

    :goto_b5
    if-eqz v3, :cond_ba

    :try_start_b7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_ba
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_ba} :catch_ba

    :catch_ba
    :cond_ba
    throw p1

    :cond_bb
    :goto_bb
    move-object v4, v3

    :goto_bc
    if-eqz v4, :cond_d6

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_d6

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Can\'t use recycled bitmap: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_109

    :cond_d6
    if-eqz v4, :cond_108

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ge p1, v2, :cond_108

    new-instance p1, Lr1/b$b;

    invoke-direct {p1, v4}, Lr1/b$b;-><init>(Landroid/graphics/Bitmap;)V

    iput v1, p1, Lr1/b$b;->c:I

    invoke-virtual {p1}, Lr1/b$b;->a()Lr1/b;

    move-result-object p1

    iget-object p1, p1, Lr1/b;->a:Ljava/util/List;

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_fa

    goto :goto_106

    :cond_fa
    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr1/b$d;

    iget v0, p1, Lr1/b$d;->d:I

    :goto_106
    iput v0, p0, Landroidx/mediarouter/app/n$d;->c:I

    :cond_108
    move-object v3, v4

    :catch_109
    :cond_109
    :goto_109
    return-object v3
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    iget-object v1, p0, Landroidx/mediarouter/app/n$d;->d:Landroidx/mediarouter/app/n;

    iput-object v0, v1, Landroidx/mediarouter/app/n;->M:Landroidx/mediarouter/app/n$d;

    iget-object v0, v1, Landroidx/mediarouter/app/n;->N:Landroid/graphics/Bitmap;

    iget-object v2, p0, Landroidx/mediarouter/app/n$d;->a:Landroid/graphics/Bitmap;

    invoke-static {v0, v2}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v3, p0, Landroidx/mediarouter/app/n$d;->b:Landroid/net/Uri;

    if-eqz v0, :cond_1d

    iget-object v0, v1, Landroidx/mediarouter/app/n;->O:Landroid/net/Uri;

    invoke-static {v0, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_1d

    :cond_1c
    return-void

    :cond_1d
    :goto_1d
    iput-object v2, v1, Landroidx/mediarouter/app/n;->N:Landroid/graphics/Bitmap;

    iput-object p1, v1, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    iput-object v3, v1, Landroidx/mediarouter/app/n;->O:Landroid/net/Uri;

    iget p1, p0, Landroidx/mediarouter/app/n$d;->c:I

    iput p1, v1, Landroidx/mediarouter/app/n;->R:I

    const/4 p1, 0x1

    iput-boolean p1, v1, Landroidx/mediarouter/app/n;->P:Z

    invoke-virtual {v1}, Landroidx/mediarouter/app/n;->j()V

    return-void
.end method

.method public final onPreExecute()V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/app/n$d;->d:Landroidx/mediarouter/app/n;

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/mediarouter/app/n;->P:Z

    const/4 v2, 0x0

    iput-object v2, v0, Landroidx/mediarouter/app/n;->Q:Landroid/graphics/Bitmap;

    iput v1, v0, Landroidx/mediarouter/app/n;->R:I

    return-void
.end method

###### Class androidx.mediarouter.app.n.e (androidx.mediarouter.app.n$e)
.class public final Landroidx/mediarouter/app/n$e;
.super Landroid/support/v4/media/session/MediaControllerCompat$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation


# instance fields
.field public final synthetic d:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/n$e;->d:Landroidx/mediarouter/app/n;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaControllerCompat$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/support/v4/media/MediaMetadataCompat;)V
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Landroid/support/v4/media/MediaMetadataCompat;->a()Landroid/support/v4/media/MediaDescriptionCompat;

    move-result-object p1

    :goto_8
    iget-object v0, p0, Landroidx/mediarouter/app/n$e;->d:Landroidx/mediarouter/app/n;

    iput-object p1, v0, Landroidx/mediarouter/app/n;->L:Landroid/support/v4/media/MediaDescriptionCompat;

    invoke-virtual {v0}, Landroidx/mediarouter/app/n;->f()V

    invoke-virtual {v0}, Landroidx/mediarouter/app/n;->j()V

    return-void
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/app/n$e;->d:Landroidx/mediarouter/app/n;

    iget-object v1, v0, Landroidx/mediarouter/app/n;->J:Landroid/support/v4/media/session/MediaControllerCompat;

    if-eqz v1, :cond_e

    iget-object v2, v0, Landroidx/mediarouter/app/n;->K:Landroidx/mediarouter/app/n$e;

    invoke-virtual {v1, v2}, Landroid/support/v4/media/session/MediaControllerCompat;->c(Landroid/support/v4/media/session/MediaControllerCompat$a;)V

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/mediarouter/app/n;->J:Landroid/support/v4/media/session/MediaControllerCompat;

    :cond_e
    return-void
.end method

###### Class androidx.mediarouter.app.n.f (androidx.mediarouter.app.n$f)
.class public abstract Landroidx/mediarouter/app/n$f;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "f"
.end annotation


# instance fields
.field public b:Landroidx/mediarouter/media/w$g;

.field public final c:Landroid/widget/ImageButton;

.field public final d:Landroidx/mediarouter/app/MediaRouteVolumeSlider;

.field public final synthetic e:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;Landroid/view/View;Landroid/widget/ImageButton;Landroidx/mediarouter/app/MediaRouteVolumeSlider;)V
    .registers 6

    iput-object p1, p0, Landroidx/mediarouter/app/n$f;->e:Landroidx/mediarouter/app/n;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    iput-object p3, p0, Landroidx/mediarouter/app/n$f;->c:Landroid/widget/ImageButton;

    iput-object p4, p0, Landroidx/mediarouter/app/n$f;->d:Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    iget-object p1, p1, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    const p2, 0x7f080361

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-static {p2}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-static {p1}, Landroidx/mediarouter/app/q;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_26

    const v0, 0x7f060448

    invoke-static {v0, p1}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_26
    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Landroidx/mediarouter/app/q;->h(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_3e

    const p2, 0x7f060440

    invoke-static {p2, p1}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p2

    const p3, 0x7f06043e

    invoke-static {p3, p1}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p1

    goto :goto_4c

    :cond_3e
    const p2, 0x7f06043f

    invoke-static {p2, p1}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p2

    const p3, 0x7f06043d

    invoke-static {p3, p1}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p1

    :goto_4c
    invoke-virtual {p4, p2, p1}, Landroidx/mediarouter/app/MediaRouteVolumeSlider;->a(II)V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/w$g;)V
    .registers 5

    iput-object p1, p0, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iget v0, p1, Landroidx/mediarouter/media/w$g;->o:I

    if-nez v0, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    iget-object v2, p0, Landroidx/mediarouter/app/n$f;->c:Landroid/widget/ImageButton;

    invoke-virtual {v2, v1}, Landroid/view/View;->setActivated(Z)V

    new-instance v1, Landroidx/mediarouter/app/n$f$a;

    invoke-direct {v1, p0}, Landroidx/mediarouter/app/n$f$a;-><init>(Landroidx/mediarouter/app/n$f;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iget-object v2, p0, Landroidx/mediarouter/app/n$f;->d:Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    invoke-virtual {v2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget p1, p1, Landroidx/mediarouter/media/w$g;->p:I

    invoke-virtual {v2, p1}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-virtual {v2, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object p1, p0, Landroidx/mediarouter/app/n$f;->e:Landroidx/mediarouter/app/n;

    iget-object p1, p1, Landroidx/mediarouter/app/n;->u:Landroidx/mediarouter/app/n$j;

    invoke-virtual {v2, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public final b(Z)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/app/n$f;->c:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/view/View;->isActivated()Z

    move-result v1

    if-ne v1, p1, :cond_9

    return-void

    :cond_9
    invoke-virtual {v0, p1}, Landroid/view/View;->setActivated(Z)V

    iget-object v0, p0, Landroidx/mediarouter/app/n$f;->e:Landroidx/mediarouter/app/n;

    if-eqz p1, :cond_24

    iget-object p1, v0, Landroidx/mediarouter/app/n;->x:Ljava/util/HashMap;

    iget-object v0, p0, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iget-object v0, v0, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    iget-object v1, p0, Landroidx/mediarouter/app/n$f;->d:Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_24
    iget-object p1, v0, Landroidx/mediarouter/app/n;->x:Ljava/util/HashMap;

    iget-object v0, p0, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iget-object v0, v0, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class androidx.mediarouter.app.n.f.a (androidx.mediarouter.app.n$f$a)
.class public final Landroidx/mediarouter/app/n$f$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n$f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n$f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n$f$a;->a:Landroidx/mediarouter/app/n$f;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/app/n$f$a;->a:Landroidx/mediarouter/app/n$f;

    iget-object v1, v0, Landroidx/mediarouter/app/n$f;->e:Landroidx/mediarouter/app/n;

    iget-object v2, v1, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    const/4 v3, 0x2

    if-eqz v2, :cond_e

    iget-object v2, v1, Landroidx/mediarouter/app/n;->r:Landroidx/mediarouter/app/n$a;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    :cond_e
    iget-object v2, v0, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iput-object v2, v1, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result p1

    xor-int/lit8 v2, p1, 0x1

    if-nez p1, :cond_1c

    const/4 p1, 0x0

    goto :goto_35

    :cond_1c
    iget-object p1, v1, Landroidx/mediarouter/app/n;->x:Ljava/util/HashMap;

    iget-object v4, v0, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iget-object v4, v4, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    const/4 v4, 0x1

    if-nez p1, :cond_2d

    const/4 p1, 0x1

    goto :goto_35

    :cond_2d
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_35
    invoke-virtual {v0, v2}, Landroidx/mediarouter/app/n$f;->b(Z)V

    iget-object v2, v0, Landroidx/mediarouter/app/n$f;->d:Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    invoke-virtual {v2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, v0, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/w$g;->i(I)V

    iget-object p1, v1, Landroidx/mediarouter/app/n;->r:Landroidx/mediarouter/app/n$a;

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

###### Class androidx.mediarouter.app.n.g (androidx.mediarouter.app.n$g)
.class public final Landroidx/mediarouter/app/n$g;
.super Landroidx/mediarouter/media/w$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "g"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/n$g;->a:Landroidx/mediarouter/app/n;

    invoke-direct {p0}, Landroidx/mediarouter/media/w$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/n$g;->a:Landroidx/mediarouter/app/n;

    invoke-virtual {p1}, Landroidx/mediarouter/app/n;->l()V

    return-void
.end method

.method public final e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 5

    iget-object p1, p0, Landroidx/mediarouter/app/n$g;->a:Landroidx/mediarouter/app/n;

    iget-object v0, p1, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    if-ne p2, v0, :cond_60

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    instance-of v1, v0, Landroidx/mediarouter/media/p$b;

    if-eqz v1, :cond_11

    check-cast v0, Landroidx/mediarouter/media/p$b;

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    if-eqz v0, :cond_60

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object p2, p2, Landroidx/mediarouter/media/w$f;->b:Ljava/util/ArrayList;

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_26
    :goto_26
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/w$g;

    iget-object v1, p1, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v1, v1, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    goto :goto_26

    :cond_41
    iget-object v1, p1, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/w$g;->a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;

    move-result-object v1

    if-eqz v1, :cond_26

    iget-object v1, v1, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    if-eqz v1, :cond_26

    iget-boolean v1, v1, Landroidx/mediarouter/media/p$b$b;->d:Z

    if-eqz v1, :cond_26

    iget-object v1, p1, Landroidx/mediarouter/app/n;->k:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p1}, Landroidx/mediarouter/app/n;->m()V

    invoke-virtual {p1}, Landroidx/mediarouter/app/n;->k()V

    return-void

    :cond_60
    invoke-virtual {p1}, Landroidx/mediarouter/app/n;->l()V

    return-void
.end method

.method public final f(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/n$g;->a:Landroidx/mediarouter/app/n;

    invoke-virtual {p1}, Landroidx/mediarouter/app/n;->l()V

    return-void
.end method

.method public final g(Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/n$g;->a:Landroidx/mediarouter/app/n;

    iput-object p1, v0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0}, Landroidx/mediarouter/app/n;->m()V

    invoke-virtual {v0}, Landroidx/mediarouter/app/n;->k()V

    return-void
.end method

.method public final i()V
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/app/n$g;->a:Landroidx/mediarouter/app/n;

    invoke-virtual {v0}, Landroidx/mediarouter/app/n;->l()V

    return-void
.end method

.method public final k(Landroidx/mediarouter/media/w$g;)V
    .registers 4

    sget v0, Landroidx/mediarouter/app/n;->S:I

    iget-object v0, p0, Landroidx/mediarouter/app/n$g;->a:Landroidx/mediarouter/app/n;

    iget-object v1, v0, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    if-eq v1, p1, :cond_25

    iget-object v0, v0, Landroidx/mediarouter/app/n;->v:Ljava/util/HashMap;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/app/n$f;

    if-eqz p1, :cond_25

    iget-object v0, p1, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iget v0, v0, Landroidx/mediarouter/media/w$g;->o:I

    if-nez v0, :cond_1c

    const/4 v1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    :goto_1d
    invoke-virtual {p1, v1}, Landroidx/mediarouter/app/n$f;->b(Z)V

    iget-object p1, p1, Landroidx/mediarouter/app/n$f;->d:Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_25
    return-void
.end method

###### Class androidx.mediarouter.app.n.h (androidx.mediarouter.app.n$h)
.class public final Landroidx/mediarouter/app/n$h;
.super Landroidx/recyclerview/widget/RecyclerView$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "h"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/app/n$h$c;,
        Landroidx/mediarouter/app/n$h$g;,
        Landroidx/mediarouter/app/n$h$e;,
        Landroidx/mediarouter/app/n$h$d;,
        Landroidx/mediarouter/app/n$h$f;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$f<",
        "Landroidx/recyclerview/widget/RecyclerView$d0;",
        ">;"
    }
.end annotation


# instance fields
.field public final i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/app/n$h$f;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Landroid/view/LayoutInflater;

.field public final k:Landroid/graphics/drawable/Drawable;

.field public final l:Landroid/graphics/drawable/Drawable;

.field public final m:Landroid/graphics/drawable/Drawable;

.field public final n:Landroid/graphics/drawable/Drawable;

.field public o:Landroidx/mediarouter/app/n$h$f;

.field public final p:I

.field public final q:Landroid/view/animation/AccelerateDecelerateInterpolator;

.field public final synthetic r:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;)V
    .registers 3

    iput-object p1, p0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$f;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/app/n$h;->i:Ljava/util/ArrayList;

    iget-object p1, p1, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/n$h;->j:Landroid/view/LayoutInflater;

    const v0, 0x7f04043a

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/n$h;->k:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f040443

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/n$h;->l:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f040440

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/n$h;->m:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f04043f

    invoke-static {v0, p1}, Landroidx/mediarouter/app/q;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/n$h;->n:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0b0036

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Landroidx/mediarouter/app/n$h;->p:I

    new-instance p1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n$h;->q:Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-virtual {p0}, Landroidx/mediarouter/app/n$h;->d()V

    return-void
.end method


# virtual methods
.method public final a(ILandroid/view/View;)V
    .registers 7

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    new-instance v1, Landroidx/mediarouter/app/n$h$a;

    invoke-direct {v1, p2, p1, v0}, Landroidx/mediarouter/app/n$h$a;-><init>(Landroid/view/View;II)V

    new-instance p1, Landroidx/mediarouter/app/n$h$b;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/n$h$b;-><init>(Landroidx/mediarouter/app/n$h;)V

    invoke-virtual {v1, p1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget p1, p0, Landroidx/mediarouter/app/n$h;->p:I

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object p1, p0, Landroidx/mediarouter/app/n$h;->q:Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-virtual {v1, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public final b(Landroidx/mediarouter/media/w$g;)Landroid/graphics/drawable/Drawable;
    .registers 6

    iget-object v0, p1, Landroidx/mediarouter/media/w$g;->f:Landroid/net/Uri;

    if-eqz v0, :cond_2c

    :try_start_4
    iget-object v1, p0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v1, v1, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_15} :catch_18

    if-eqz v0, :cond_2c

    return-object v0

    :catch_18
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to load "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MediaRouteCtrlDialog"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2c
    iget v0, p1, Landroidx/mediarouter/media/w$g;->m:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_43

    const/4 v1, 0x2

    if-eq v0, v1, :cond_40

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result p1

    if-eqz p1, :cond_3d

    iget-object p1, p0, Landroidx/mediarouter/app/n$h;->n:Landroid/graphics/drawable/Drawable;

    goto :goto_45

    :cond_3d
    iget-object p1, p0, Landroidx/mediarouter/app/n$h;->k:Landroid/graphics/drawable/Drawable;

    goto :goto_45

    :cond_40
    iget-object p1, p0, Landroidx/mediarouter/app/n$h;->m:Landroid/graphics/drawable/Drawable;

    goto :goto_45

    :cond_43
    iget-object p1, p0, Landroidx/mediarouter/app/n$h;->l:Landroid/graphics/drawable/Drawable;

    :goto_45
    return-object p1
.end method

.method public final c()V
    .registers 8

    iget-object v0, p0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v1, v0, Landroidx/mediarouter/app/n;->m:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v0, Landroidx/mediarouter/app/n;->k:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v4, v4, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v4, v4, Landroidx/mediarouter/media/w$f;->b:Ljava/util/ArrayList;

    invoke-static {v4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_22
    :goto_22
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_42

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/w$g;

    iget-object v6, v0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v6, v5}, Landroidx/mediarouter/media/w$g;->a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;

    move-result-object v6

    if-eqz v6, :cond_22

    iget-object v6, v6, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    if-eqz v6, :cond_22

    iget-boolean v6, v6, Landroidx/mediarouter/media/p$b$b;->d:Z

    if-eqz v6, :cond_22

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v3}, Ljava/util/AbstractCollection;->removeAll(Ljava/util/Collection;)Z

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V

    return-void
.end method

.method public final d()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/mediarouter/app/n$h;->i:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    new-instance v2, Landroidx/mediarouter/app/n$h$f;

    iget-object v3, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v4, v3, Landroidx/mediarouter/app/n;->l:Ljava/util/ArrayList;

    iget-object v5, v3, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    iget-object v6, v3, Landroidx/mediarouter/app/n;->k:Ljava/util/ArrayList;

    iget-object v7, v3, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    const/4 v8, 0x1

    invoke-direct {v2, v7, v8}, Landroidx/mediarouter/app/n$h$f;-><init>(Ljava/lang/Object;I)V

    iput-object v2, v0, Landroidx/mediarouter/app/n$h;->o:Landroidx/mediarouter/app/n$h$f;

    iget-object v2, v3, Landroidx/mediarouter/app/n;->j:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x3

    if-nez v7, :cond_3b

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v11, 0x0

    :goto_28
    if-ge v11, v7, :cond_45

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    check-cast v12, Landroidx/mediarouter/media/w$g;

    new-instance v13, Landroidx/mediarouter/app/n$h$f;

    invoke-direct {v13, v12, v10}, Landroidx/mediarouter/app/n$h$f;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_3b
    new-instance v7, Landroidx/mediarouter/app/n$h$f;

    iget-object v11, v3, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-direct {v7, v11, v10}, Landroidx/mediarouter/app/n$h$f;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_45
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    const/4 v11, 0x2

    const/4 v12, 0x0

    if-nez v7, :cond_9e

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_53
    if-ge v14, v7, :cond_9e

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_9c

    if-nez v13, :cond_94

    iget-object v13, v3, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v13, v13, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    instance-of v8, v13, Landroidx/mediarouter/media/p$b;

    if-eqz v8, :cond_75

    check-cast v13, Landroidx/mediarouter/media/p$b;

    goto :goto_76

    :cond_75
    move-object v13, v12

    :goto_76
    if-eqz v13, :cond_7d

    invoke-virtual {v13}, Landroidx/mediarouter/media/p$b;->k()Ljava/lang/String;

    move-result-object v8

    goto :goto_7e

    :cond_7d
    move-object v8, v12

    :goto_7e
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_8b

    const v8, 0x7f130353

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    :cond_8b
    new-instance v13, Landroidx/mediarouter/app/n$h$f;

    invoke-direct {v13, v8, v11}, Landroidx/mediarouter/app/n$h$f;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v13, 0x1

    :cond_94
    new-instance v8, Landroidx/mediarouter/app/n$h$f;

    invoke-direct {v8, v15, v10}, Landroidx/mediarouter/app/n$h$f;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9c
    const/4 v8, 0x1

    goto :goto_53

    :cond_9e
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f0

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x0

    :cond_a9
    :goto_a9
    if-ge v6, v2, :cond_f0

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Landroidx/mediarouter/media/w$g;

    iget-object v8, v3, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    if-eq v8, v7, :cond_a9

    if-nez v9, :cond_e6

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v8, v8, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    instance-of v9, v8, Landroidx/mediarouter/media/p$b;

    if-eqz v9, :cond_c7

    check-cast v8, Landroidx/mediarouter/media/p$b;

    goto :goto_c8

    :cond_c7
    move-object v8, v12

    :goto_c8
    if-eqz v8, :cond_cf

    invoke-virtual {v8}, Landroidx/mediarouter/media/p$b;->l()Ljava/lang/String;

    move-result-object v8

    goto :goto_d0

    :cond_cf
    move-object v8, v12

    :goto_d0
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_dd

    const v8, 0x7f130354

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    :cond_dd
    new-instance v9, Landroidx/mediarouter/app/n$h$f;

    invoke-direct {v9, v8, v11}, Landroidx/mediarouter/app/n$h$f;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x1

    :cond_e6
    new-instance v8, Landroidx/mediarouter/app/n$h$f;

    const/4 v10, 0x4

    invoke-direct {v8, v7, v10}, Landroidx/mediarouter/app/n$h$f;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a9

    :cond_f0
    invoke-virtual {v0}, Landroidx/mediarouter/app/n$h;->c()V

    return-void
.end method

.method public final getItemCount()I
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/app/n$h;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final getItemViewType(I)I
    .registers 3

    if-nez p1, :cond_5

    iget-object p1, p0, Landroidx/mediarouter/app/n$h;->o:Landroidx/mediarouter/app/n$h$f;

    goto :goto_f

    :cond_5
    add-int/lit8 p1, p1, -0x1

    iget-object v0, p0, Landroidx/mediarouter/app/n$h;->i:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/app/n$h$f;

    :goto_f
    iget p1, p1, Landroidx/mediarouter/app/n$h$f;->b:I

    return p1
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$d0;I)V
    .registers 20

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/mediarouter/app/n$h;->i:Ljava/util/ArrayList;

    if-nez p2, :cond_9

    iget-object v2, v0, Landroidx/mediarouter/app/n$h;->o:Landroidx/mediarouter/app/n$h$f;

    goto :goto_11

    :cond_9
    add-int/lit8 v2, p2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/app/n$h$f;

    :goto_11
    iget v2, v2, Landroidx/mediarouter/app/n$h$f;->b:I

    const/4 v3, 0x1

    if-nez p2, :cond_19

    iget-object v1, v0, Landroidx/mediarouter/app/n$h;->o:Landroidx/mediarouter/app/n$h$f;

    goto :goto_21

    :cond_19
    add-int/lit8 v4, p2, -0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/app/n$h$f;

    :goto_21
    iget-object v4, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    const/4 v5, 0x0

    if-eq v2, v3, :cond_19f

    const/4 v6, 0x2

    if-eq v2, v6, :cond_18c

    const/4 v7, 0x3

    const/4 v9, 0x4

    if-eq v2, v7, :cond_84

    if-eq v2, v9, :cond_37

    const-string v1, "MediaRouteCtrlDialog"

    const-string v2, "Cannot bind item to ViewHolder because of wrong view type"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_37
    move-object/from16 v2, p1

    check-cast v2, Landroidx/mediarouter/app/n$h$c;

    iget-object v4, v2, Landroidx/mediarouter/app/n$h$c;->b:Landroid/view/View;

    iget-object v1, v1, Landroidx/mediarouter/app/n$h$f;->a:Ljava/lang/Object;

    check-cast v1, Landroidx/mediarouter/media/w$g;

    iput-object v1, v2, Landroidx/mediarouter/app/n$h$c;->g:Landroidx/mediarouter/media/w$g;

    iget-object v6, v2, Landroidx/mediarouter/app/n$h$c;->c:Landroid/widget/ImageView;

    invoke-virtual {v6, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v7, v2, Landroidx/mediarouter/app/n$h$c;->d:Landroid/widget/ProgressBar;

    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    iget-object v7, v2, Landroidx/mediarouter/app/n$h$c;->h:Landroidx/mediarouter/app/n$h;

    iget-object v9, v7, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v9, v9, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v9, v9, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v9}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    if-ne v10, v3, :cond_68

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_68

    iget v8, v2, Landroidx/mediarouter/app/n$h$c;->f:F

    goto :goto_6a

    :cond_68
    const/high16 v8, 0x3f800000    # 1.0f

    :goto_6a
    invoke-virtual {v4, v8}, Landroid/view/View;->setAlpha(F)V

    new-instance v3, Landroidx/mediarouter/app/o;

    invoke-direct {v3, v2}, Landroidx/mediarouter/app/o;-><init>(Landroidx/mediarouter/app/n$h$c;)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v1}, Landroidx/mediarouter/app/n$h;->b(Landroidx/mediarouter/media/w$g;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, v2, Landroidx/mediarouter/app/n$h$c;->e:Landroid/widget/TextView;

    iget-object v1, v1, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_84
    iget-object v2, v1, Landroidx/mediarouter/app/n$h$f;->a:Ljava/lang/Object;

    check-cast v2, Landroidx/mediarouter/media/w$g;

    iget-object v4, v4, Landroidx/mediarouter/app/n;->v:Ljava/util/HashMap;

    iget-object v2, v2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    move-object/from16 v7, p1

    check-cast v7, Landroidx/mediarouter/app/n$f;

    invoke-virtual {v4, v2, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    check-cast v2, Landroidx/mediarouter/app/n$h$g;

    iget v4, v2, Landroidx/mediarouter/app/n$h$g;->l:F

    iget-object v7, v2, Landroidx/mediarouter/app/n$h$g;->n:Landroidx/mediarouter/app/n$h$g$a;

    iget-object v10, v2, Landroidx/mediarouter/app/n$h$g;->g:Landroid/widget/ImageView;

    iget-object v11, v2, Landroidx/mediarouter/app/n$h$g;->f:Landroid/view/View;

    iget-object v12, v2, Landroidx/mediarouter/app/n$h$g;->k:Landroid/widget/CheckBox;

    iget-object v1, v1, Landroidx/mediarouter/app/n$h$f;->a:Ljava/lang/Object;

    check-cast v1, Landroidx/mediarouter/media/w$g;

    iget-object v13, v2, Landroidx/mediarouter/app/n$h$g;->o:Landroidx/mediarouter/app/n$h;

    iget-object v14, v13, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v15, v14, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    if-ne v1, v15, :cond_dd

    iget-object v15, v1, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v15}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    if-lez v15, :cond_dd

    iget-object v15, v1, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v15}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_c3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_dd

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v8, v16

    check-cast v8, Landroidx/mediarouter/media/w$g;

    iget-object v3, v14, Landroidx/mediarouter/app/n;->k:Ljava/util/ArrayList;

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_db

    move-object v1, v8

    goto :goto_dd

    :cond_db
    const/4 v3, 0x1

    goto :goto_c3

    :cond_dd
    :goto_dd
    invoke-virtual {v2, v1}, Landroidx/mediarouter/app/n$f;->a(Landroidx/mediarouter/media/w$g;)V

    invoke-virtual {v13, v1}, Landroidx/mediarouter/app/n$h;->b(Landroidx/mediarouter/media/w$g;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v10, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v3, v2, Landroidx/mediarouter/app/n$h$g;->i:Landroid/widget/TextView;

    iget-object v8, v1, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v12, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v1}, Landroidx/mediarouter/app/n$h$g;->c(Landroidx/mediarouter/media/w$g;)Z

    move-result v3

    iget-object v8, v14, Landroidx/mediarouter/app/n;->m:Ljava/util/ArrayList;

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_ff

    :cond_fd
    :goto_fd
    const/4 v1, 0x0

    goto :goto_12b

    :cond_ff
    invoke-virtual {v2, v1}, Landroidx/mediarouter/app/n$h$g;->c(Landroidx/mediarouter/media/w$g;)Z

    move-result v8

    if-eqz v8, :cond_114

    iget-object v8, v14, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v8, v8, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v8}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v8, v6, :cond_114

    goto :goto_fd

    :cond_114
    invoke-virtual {v2, v1}, Landroidx/mediarouter/app/n$h$g;->c(Landroidx/mediarouter/media/w$g;)Z

    move-result v6

    if-eqz v6, :cond_12a

    iget-object v6, v14, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v6, v1}, Landroidx/mediarouter/media/w$g;->a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;

    move-result-object v1

    if-eqz v1, :cond_fd

    iget-object v1, v1, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    if-eqz v1, :cond_12a

    iget-boolean v1, v1, Landroidx/mediarouter/media/p$b$b;->c:Z

    if-eqz v1, :cond_fd

    :cond_12a
    const/4 v1, 0x1

    :goto_12b
    invoke-virtual {v12, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object v6, v2, Landroidx/mediarouter/app/n$h$g;->h:Landroid/widget/ProgressBar;

    invoke-virtual {v6, v9}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v10, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v11, v1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v12, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v6, v2, Landroidx/mediarouter/app/n$f;->c:Landroid/widget/ImageButton;

    if-nez v1, :cond_145

    if-eqz v3, :cond_143

    goto :goto_145

    :cond_143
    const/4 v8, 0x0

    goto :goto_146

    :cond_145
    :goto_145
    const/4 v8, 0x1

    :goto_146
    invoke-virtual {v6, v8}, Landroid/view/View;->setEnabled(Z)V

    iget-object v6, v2, Landroidx/mediarouter/app/n$f;->d:Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    if-nez v1, :cond_152

    if-eqz v3, :cond_150

    goto :goto_152

    :cond_150
    const/4 v8, 0x0

    goto :goto_153

    :cond_152
    :goto_152
    const/4 v8, 0x1

    :goto_153
    invoke-virtual {v6, v8}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v11, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v12, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v6, v2, Landroidx/mediarouter/app/n$h$g;->j:Landroid/widget/RelativeLayout;

    if-eqz v3, :cond_16a

    iget-object v7, v2, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v7}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result v7

    if-nez v7, :cond_16a

    iget v5, v2, Landroidx/mediarouter/app/n$h$g;->m:I

    :cond_16a
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v5, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v6, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v1, :cond_17a

    if-eqz v3, :cond_178

    goto :goto_17a

    :cond_178
    move v2, v4

    goto :goto_17c

    :cond_17a
    :goto_17a
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_17c
    invoke-virtual {v11, v2}, Landroid/view/View;->setAlpha(F)V

    if-nez v1, :cond_186

    if-nez v3, :cond_184

    goto :goto_186

    :cond_184
    move v8, v4

    goto :goto_188

    :cond_186
    :goto_186
    const/high16 v8, 0x3f800000    # 1.0f

    :goto_188
    invoke-virtual {v12, v8}, Landroid/view/View;->setAlpha(F)V

    return-void

    :cond_18c
    move-object/from16 v2, p1

    check-cast v2, Landroidx/mediarouter/app/n$h$e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Landroidx/mediarouter/app/n$h$f;->a:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v2, Landroidx/mediarouter/app/n$h$e;->b:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_19f
    iget-object v2, v1, Landroidx/mediarouter/app/n$h$f;->a:Ljava/lang/Object;

    check-cast v2, Landroidx/mediarouter/media/w$g;

    iget-object v3, v4, Landroidx/mediarouter/app/n;->v:Ljava/util/HashMap;

    iget-object v2, v2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    move-object/from16 v4, p1

    check-cast v4, Landroidx/mediarouter/app/n$f;

    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    check-cast v2, Landroidx/mediarouter/app/n$h$d;

    iget-object v3, v2, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v4, v2, Landroidx/mediarouter/app/n$h$d;->h:Landroidx/mediarouter/app/n$h;

    iget-object v4, v4, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v4, v4, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v4, v4, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_1c9

    iget v5, v2, Landroidx/mediarouter/app/n$h$d;->g:I

    :cond_1c9
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v1, Landroidx/mediarouter/app/n$h$f;->a:Ljava/lang/Object;

    check-cast v1, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v2, v1}, Landroidx/mediarouter/app/n$f;->a(Landroidx/mediarouter/media/w$g;)V

    iget-object v2, v2, Landroidx/mediarouter/app/n$h$d;->f:Landroid/widget/TextView;

    iget-object v1, v1, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/mediarouter/app/n$h;->j:Landroid/view/LayoutInflater;

    if-eq p2, v0, :cond_3f

    const/4 v0, 0x2

    if-eq p2, v0, :cond_32

    const/4 v0, 0x3

    if-eq p2, v0, :cond_25

    const/4 v0, 0x4

    if-eq p2, v0, :cond_18

    const-string p1, "MediaRouteCtrlDialog"

    const-string p2, "Cannot create ViewHolder because of wrong view type"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    :cond_18
    const p2, 0x7f0d0138

    invoke-virtual {v2, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    new-instance p2, Landroidx/mediarouter/app/n$h$c;

    invoke-direct {p2, p0, p1}, Landroidx/mediarouter/app/n$h$c;-><init>(Landroidx/mediarouter/app/n$h;Landroid/view/View;)V

    return-object p2

    :cond_25
    const p2, 0x7f0d013c

    invoke-virtual {v2, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    new-instance p2, Landroidx/mediarouter/app/n$h$g;

    invoke-direct {p2, p0, p1}, Landroidx/mediarouter/app/n$h$g;-><init>(Landroidx/mediarouter/app/n$h;Landroid/view/View;)V

    return-object p2

    :cond_32
    const p2, 0x7f0d013a

    invoke-virtual {v2, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    new-instance p2, Landroidx/mediarouter/app/n$h$e;

    invoke-direct {p2, p1}, Landroidx/mediarouter/app/n$h$e;-><init>(Landroid/view/View;)V

    return-object p2

    :cond_3f
    const p2, 0x7f0d0139

    invoke-virtual {v2, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    new-instance p2, Landroidx/mediarouter/app/n$h$d;

    invoke-direct {p2, p0, p1}, Landroidx/mediarouter/app/n$h$d;-><init>(Landroidx/mediarouter/app/n$h;Landroid/view/View;)V

    return-object p2
.end method

.method public final onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 3

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$f;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$d0;)V

    iget-object v0, p0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v0, v0, Landroidx/mediarouter/app/n;->v:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    return-void
.end method

###### Class androidx.mediarouter.app.n.h.a (androidx.mediarouter.app.n$h$a)
.class public final Landroidx/mediarouter/app/n$h$a;
.super Landroid/view/animation/Animation;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;II)V
    .registers 4

    iput p2, p0, Landroidx/mediarouter/app/n$h$a;->a:I

    iput p3, p0, Landroidx/mediarouter/app/n$h$a;->b:I

    iput-object p1, p0, Landroidx/mediarouter/app/n$h$a;->c:Landroid/view/View;

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyTransformation(FLandroid/view/animation/Transformation;)V
    .registers 4

    iget p2, p0, Landroidx/mediarouter/app/n$h$a;->a:I

    iget v0, p0, Landroidx/mediarouter/app/n$h$a;->b:I

    sub-int/2addr p2, v0

    int-to-float p2, p2

    mul-float p2, p2, p1

    float-to-int p1, p2

    add-int/2addr v0, p1

    sget p1, Landroidx/mediarouter/app/n;->S:I

    iget-object p1, p0, Landroidx/mediarouter/app/n$h$a;->c:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

###### Class androidx.mediarouter.app.n.h.b (androidx.mediarouter.app.n$h$b)
.class public final Landroidx/mediarouter/app/n$h$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n$h;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n$h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n$h$b;->a:Landroidx/mediarouter/app/n$h;

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/n$h$b;->a:Landroidx/mediarouter/app/n$h;

    iget-object p1, p1, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    const/4 v0, 0x0

    iput-boolean v0, p1, Landroidx/mediarouter/app/n;->y:Z

    invoke-virtual {p1}, Landroidx/mediarouter/app/n;->m()V

    return-void
.end method

.method public final onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public final onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/n$h$b;->a:Landroidx/mediarouter/app/n$h;

    iget-object p1, p1, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    const/4 v0, 0x1

    iput-boolean v0, p1, Landroidx/mediarouter/app/n;->y:Z

    return-void
.end method

###### Class androidx.mediarouter.app.n.h.c (androidx.mediarouter.app.n$h$c)
.class public final Landroidx/mediarouter/app/n$h$c;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final b:Landroid/view/View;

.field public final c:Landroid/widget/ImageView;

.field public final d:Landroid/widget/ProgressBar;

.field public final e:Landroid/widget/TextView;

.field public final f:F

.field public g:Landroidx/mediarouter/media/w$g;

.field public final synthetic h:Landroidx/mediarouter/app/n$h;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n$h;Landroid/view/View;)V
    .registers 5

    iput-object p1, p0, Landroidx/mediarouter/app/n$h$c;->h:Landroidx/mediarouter/app/n$h;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Landroidx/mediarouter/app/n$h$c;->b:Landroid/view/View;

    const v0, 0x7f0a0c9b

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Landroidx/mediarouter/app/n$h$c;->c:Landroid/widget/ImageView;

    const v0, 0x7f0a0c9d

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Landroidx/mediarouter/app/n$h$c;->d:Landroid/widget/ProgressBar;

    const v1, 0x7f0a0c9c

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Landroidx/mediarouter/app/n$h$c;->e:Landroid/widget/TextView;

    iget-object p1, p1, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object p2, p1, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-static {p2}, Landroidx/mediarouter/app/q;->c(Landroid/content/Context;)F

    move-result p2

    iput p2, p0, Landroidx/mediarouter/app/n$h$c;->f:F

    iget-object p1, p1, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-static {p1, v0}, Landroidx/mediarouter/app/q;->i(Landroid/content/Context;Landroid/widget/ProgressBar;)V

    return-void
.end method

###### Class androidx.mediarouter.app.n.h.d (androidx.mediarouter.app.n$h$d)
.class public final Landroidx/mediarouter/app/n$h$d;
.super Landroidx/mediarouter/app/n$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final f:Landroid/widget/TextView;

.field public final g:I

.field public final synthetic h:Landroidx/mediarouter/app/n$h;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n$h;Landroid/view/View;)V
    .registers 6

    iput-object p1, p0, Landroidx/mediarouter/app/n$h$d;->h:Landroidx/mediarouter/app/n$h;

    iget-object p1, p1, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    const v0, 0x7f0a0ca5

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    const v1, 0x7f0a0cab

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    invoke-direct {p0, p1, p2, v0, v1}, Landroidx/mediarouter/app/n$f;-><init>(Landroidx/mediarouter/app/n;Landroid/view/View;Landroid/widget/ImageButton;Landroidx/mediarouter/app/MediaRouteVolumeSlider;)V

    const v0, 0x7f0a0cbd

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Landroidx/mediarouter/app/n$h$d;->f:Landroid/widget/TextView;

    iget-object p1, p1, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    const v1, 0x7f070465

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v0, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {v0, p2}, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Landroidx/mediarouter/app/n$h$d;->g:I

    return-void
.end method

###### Class androidx.mediarouter.app.n.h.e (androidx.mediarouter.app.n$h$e)
.class public final Landroidx/mediarouter/app/n$h$e;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public final b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0c9e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Landroidx/mediarouter/app/n$h$e;->b:Landroid/widget/TextView;

    return-void
.end method

###### Class androidx.mediarouter.app.n.h.f (androidx.mediarouter.app.n$h$f)
.class public final Landroidx/mediarouter/app/n$h$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n$h$f;->a:Ljava/lang/Object;

    iput p2, p0, Landroidx/mediarouter/app/n$h$f;->b:I

    return-void
.end method

###### Class androidx.mediarouter.app.n.h.g (androidx.mediarouter.app.n$h$g)
.class public final Landroidx/mediarouter/app/n$h$g;
.super Landroidx/mediarouter/app/n$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "g"
.end annotation


# instance fields
.field public final f:Landroid/view/View;

.field public final g:Landroid/widget/ImageView;

.field public final h:Landroid/widget/ProgressBar;

.field public final i:Landroid/widget/TextView;

.field public final j:Landroid/widget/RelativeLayout;

.field public final k:Landroid/widget/CheckBox;

.field public final l:F

.field public final m:I

.field public final n:Landroidx/mediarouter/app/n$h$g$a;

.field public final synthetic o:Landroidx/mediarouter/app/n$h;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n$h;Landroid/view/View;)V
    .registers 6

    iput-object p1, p0, Landroidx/mediarouter/app/n$h$g;->o:Landroidx/mediarouter/app/n$h;

    iget-object p1, p1, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    const v0, 0x7f0a0ca5

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    const v1, 0x7f0a0cab

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    invoke-direct {p0, p1, p2, v0, v1}, Landroidx/mediarouter/app/n$f;-><init>(Landroidx/mediarouter/app/n;Landroid/view/View;Landroid/widget/ImageButton;Landroidx/mediarouter/app/MediaRouteVolumeSlider;)V

    new-instance v0, Landroidx/mediarouter/app/n$h$g$a;

    invoke-direct {v0, p0}, Landroidx/mediarouter/app/n$h$g$a;-><init>(Landroidx/mediarouter/app/n$h$g;)V

    iput-object v0, p0, Landroidx/mediarouter/app/n$h$g;->n:Landroidx/mediarouter/app/n$h$g$a;

    iput-object p2, p0, Landroidx/mediarouter/app/n$h$g;->f:Landroid/view/View;

    const v0, 0x7f0a0ca6

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Landroidx/mediarouter/app/n$h$g;->g:Landroid/widget/ImageView;

    const v0, 0x7f0a0ca8

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Landroidx/mediarouter/app/n$h$g;->h:Landroid/widget/ProgressBar;

    const v1, 0x7f0a0ca7

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Landroidx/mediarouter/app/n$h$g;->i:Landroid/widget/TextView;

    const v1, 0x7f0a0caa

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Landroidx/mediarouter/app/n$h$g;->j:Landroid/widget/RelativeLayout;

    const v1, 0x7f0a0c98

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Landroidx/mediarouter/app/n$h$g;->k:Landroid/widget/CheckBox;

    iget-object p1, p1, Landroidx/mediarouter/app/n;->n:Landroid/content/Context;

    const v1, 0x7f08035f

    invoke-virtual {p1, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v1}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {p1}, Landroidx/mediarouter/app/q;->h(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_76

    const v2, 0x7f060448

    invoke-static {v2, p1}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_76
    invoke-virtual {p2, v1}, Landroid/widget/CompoundButton;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1, v0}, Landroidx/mediarouter/app/q;->i(Landroid/content/Context;Landroid/widget/ProgressBar;)V

    invoke-static {p1}, Landroidx/mediarouter/app/q;->c(Landroid/content/Context;)F

    move-result p2

    iput p2, p0, Landroidx/mediarouter/app/n$h$g;->l:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    const v1, 0x7f070464

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v0, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {v0, p2}, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Landroidx/mediarouter/app/n$h$g;->m:I

    return-void
.end method


# virtual methods
.method public final c(Landroidx/mediarouter/media/w$g;)Z
    .registers 4

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->f()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Landroidx/mediarouter/app/n$h$g;->o:Landroidx/mediarouter/app/n$h;

    iget-object v0, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v0, v0, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/w$g;->a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;

    move-result-object p1

    if-eqz p1, :cond_20

    iget-object p1, p1, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    if-eqz p1, :cond_1b

    iget p1, p1, Landroidx/mediarouter/media/p$b$b;->b:I

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x1

    :goto_1c
    const/4 v0, 0x3

    if-ne p1, v0, :cond_20

    return v1

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

.method public final d(ZZ)V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/app/n$h$g;->k:Landroid/widget/CheckBox;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v2, p0, Landroidx/mediarouter/app/n$h$g;->f:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    if-eqz p1, :cond_1b

    iget-object v0, p0, Landroidx/mediarouter/app/n$h$g;->g:Landroid/widget/ImageView;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Landroidx/mediarouter/app/n$h$g;->h:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1b
    if-eqz p2, :cond_28

    if-eqz p1, :cond_21

    iget v1, p0, Landroidx/mediarouter/app/n$h$g;->m:I

    :cond_21
    iget-object p1, p0, Landroidx/mediarouter/app/n$h$g;->o:Landroidx/mediarouter/app/n$h;

    iget-object p2, p0, Landroidx/mediarouter/app/n$h$g;->j:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1, p2}, Landroidx/mediarouter/app/n$h;->a(ILandroid/view/View;)V

    :cond_28
    return-void
.end method

###### Class androidx.mediarouter.app.n.h.g.a (androidx.mediarouter.app.n$h$g$a)
.class public final Landroidx/mediarouter/app/n$h$g$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n$h$g;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n$h$g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n$h$g$a;->a:Landroidx/mediarouter/app/n$h$g;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 12

    iget-object p1, p0, Landroidx/mediarouter/app/n$h$g$a;->a:Landroidx/mediarouter/app/n$h$g;

    iget-object v0, p1, Landroidx/mediarouter/app/n$h$g;->o:Landroidx/mediarouter/app/n$h;

    iget-object v1, p1, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    invoke-virtual {p1, v1}, Landroidx/mediarouter/app/n$h$g;->c(Landroidx/mediarouter/media/w$g;)Z

    move-result v1

    xor-int/lit8 v2, v1, 0x1

    iget-object v3, p1, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v3}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result v3

    const-string v4, "There is no currently selected dynamic group route."

    const-string v5, "MediaRouter"

    const/4 v6, 0x1

    if-nez v1, :cond_6e

    iget-object v7, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v7, v7, Landroidx/mediarouter/app/n;->f:Landroidx/mediarouter/media/w;

    iget-object v8, p1, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v7, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v9, v7, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    instance-of v9, v9, Landroidx/mediarouter/media/p$b;

    if-eqz v9, :cond_68

    iget-object v4, v7, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v4, v8}, Landroidx/mediarouter/media/w$g;->a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;

    move-result-object v4

    iget-object v9, v7, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iget-object v9, v9, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v9}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_56

    if-eqz v4, :cond_56

    iget-object v4, v4, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    if-eqz v4, :cond_56

    iget-boolean v4, v4, Landroidx/mediarouter/media/p$b$b;->d:Z

    if-eqz v4, :cond_56

    iget-object v4, v7, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    check-cast v4, Landroidx/mediarouter/media/p$b;

    iget-object v5, v8, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroidx/mediarouter/media/p$b;->n(Ljava/lang/String;)V

    goto/16 :goto_cf

    :cond_56
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring attempt to add a non-groupable route to dynamic group : "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cf

    :cond_68
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6e
    iget-object v7, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v7, v7, Landroidx/mediarouter/app/n;->f:Landroidx/mediarouter/media/w;

    iget-object v8, p1, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v7, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v9, v7, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    instance-of v9, v9, Landroidx/mediarouter/media/p$b;

    if-eqz v9, :cond_185

    iget-object v4, v7, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v4, v8}, Landroidx/mediarouter/media/w$g;->a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;

    move-result-object v4

    iget-object v9, v7, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iget-object v9, v9, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v9}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_be

    if-eqz v4, :cond_be

    iget-object v4, v4, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    if-eqz v4, :cond_a0

    iget-boolean v4, v4, Landroidx/mediarouter/media/p$b$b;->c:Z

    if-eqz v4, :cond_be

    :cond_a0
    iget-object v4, v7, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iget-object v4, v4, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-gt v4, v6, :cond_b4

    const-string v4, "Ignoring attempt to remove the last member route."

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cf

    :cond_b4
    iget-object v4, v7, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    check-cast v4, Landroidx/mediarouter/media/p$b;

    iget-object v5, v8, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroidx/mediarouter/media/p$b;->o(Ljava/lang/String;)V

    goto :goto_cf

    :cond_be
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring attempt to remove a non-unselectable member route : "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_cf
    xor-int/lit8 v4, v3, 0x1

    invoke-virtual {p1, v2, v4}, Landroidx/mediarouter/app/n$h$g;->d(ZZ)V

    if-eqz v3, :cond_114

    iget-object v3, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v3, v3, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v3, v3, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p1, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iget-object v4, v4, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_ec
    :goto_ec
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_114

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/w$g;

    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eq v7, v2, :cond_ec

    iget-object v7, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object v7, v7, Landroidx/mediarouter/app/n;->v:Ljava/util/HashMap;

    iget-object v5, v5, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/app/n$f;

    instance-of v7, v5, Landroidx/mediarouter/app/n$h$g;

    if-eqz v7, :cond_ec

    check-cast v5, Landroidx/mediarouter/app/n$h$g;

    invoke-virtual {v5, v2, v6}, Landroidx/mediarouter/app/n$h$g;->d(ZZ)V

    goto :goto_ec

    :cond_114
    iget-object v3, v0, Landroidx/mediarouter/app/n$h;->r:Landroidx/mediarouter/app/n;

    iget-object p1, p1, Landroidx/mediarouter/app/n$f;->b:Landroidx/mediarouter/media/w$g;

    iget-object v4, v3, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object v4, v4, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result v7

    const/4 v8, -0x1

    if-eqz v7, :cond_152

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_139
    :goto_139
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_156

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/mediarouter/media/w$g;

    invoke-interface {v4, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eq v7, v2, :cond_139

    if-nez v1, :cond_14f

    const/4 v7, 0x1

    goto :goto_150

    :cond_14f
    const/4 v7, -0x1

    :goto_150
    add-int/2addr v5, v7

    goto :goto_139

    :cond_152
    if-nez v1, :cond_155

    const/4 v8, 0x1

    :cond_155
    add-int/2addr v5, v8

    :cond_156
    iget-object p1, v3, Landroidx/mediarouter/app/n;->i:Landroidx/mediarouter/media/w$g;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x0

    if-le p1, v6, :cond_167

    const/4 p1, 0x1

    goto :goto_168

    :cond_167
    const/4 p1, 0x0

    :goto_168
    const/4 v2, 0x2

    if-lt v5, v2, :cond_16c

    goto :goto_16d

    :cond_16c
    const/4 v6, 0x0

    :goto_16d
    if-eq p1, v6, :cond_184

    iget-object p1, v3, Landroidx/mediarouter/app/n;->s:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->I(I)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object p1

    instance-of v2, p1, Landroidx/mediarouter/app/n$h$d;

    if-eqz v2, :cond_184

    check-cast p1, Landroidx/mediarouter/app/n$h$d;

    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    if-eqz v6, :cond_181

    iget v1, p1, Landroidx/mediarouter/app/n$h$d;->g:I

    :cond_181
    invoke-virtual {v0, v1, v2}, Landroidx/mediarouter/app/n$h;->a(ILandroid/view/View;)V

    :cond_184
    return-void

    :cond_185
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class androidx.mediarouter.app.n.i (androidx.mediarouter.app.n$i)
.class public final Landroidx/mediarouter/app/n$i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "i"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroidx/mediarouter/media/w$g;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Landroidx/mediarouter/app/n$i;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/mediarouter/app/n$i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/mediarouter/app/n$i;->a:Landroidx/mediarouter/app/n$i;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Landroidx/mediarouter/media/w$g;

    check-cast p2, Landroidx/mediarouter/media/w$g;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

###### Class androidx.mediarouter.app.n.j (androidx.mediarouter.app.n$j)
.class public final Landroidx/mediarouter/app/n$j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "j"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/n;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/n;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/n$j;->a:Landroidx/mediarouter/app/n;

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    if-eqz p3, :cond_21

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    iget-object p3, p0, Landroidx/mediarouter/app/n$j;->a:Landroidx/mediarouter/app/n;

    iget-object p3, p3, Landroidx/mediarouter/app/n;->v:Ljava/util/HashMap;

    iget-object v0, p1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroidx/mediarouter/app/n$f;

    if-eqz p3, :cond_1e

    if-nez p2, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    invoke-virtual {p3, v0}, Landroidx/mediarouter/app/n$f;->b(Z)V

    :cond_1e
    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/w$g;->i(I)V

    :cond_21
    return-void
.end method

.method public final onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/app/n$j;->a:Landroidx/mediarouter/app/n;

    iget-object v1, v0, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    if-eqz v1, :cond_c

    iget-object v1, v0, Landroidx/mediarouter/app/n;->r:Landroidx/mediarouter/app/n$a;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    :cond_c
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    iput-object p1, v0, Landroidx/mediarouter/app/n;->w:Landroidx/mediarouter/media/w$g;

    return-void
.end method

.method public final onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 5

    iget-object p1, p0, Landroidx/mediarouter/app/n$j;->a:Landroidx/mediarouter/app/n;

    iget-object p1, p1, Landroidx/mediarouter/app/n;->r:Landroidx/mediarouter/app/n$a;

    const/4 v0, 0x2

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method
