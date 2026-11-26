###### Class com.google.android.gms.cast.framework.media.internal.ResourceProvider (com.google.android.gms.cast.framework.media.internal.ResourceProvider)
.class public final Lcom/google/android/gms/cast/framework/media/internal/ResourceProvider;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "stopLiveStreamDrawableResId"

    const v2, 0x7f0800f5

    const v3, 0x7f0800f4

    const-string v4, "smallIconDrawableResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "playDrawableResId"

    const v2, 0x7f0800ee

    const v3, 0x7f0800ed

    const-string v4, "pauseDrawableResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "skipPrevDrawableResId"

    const v2, 0x7f0800f3

    const v3, 0x7f0800f2

    const-string v4, "skipNextDrawableResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "forward10DrawableResId"

    const v2, 0x7f0800ea

    const v3, 0x7f0800e9

    const-string v4, "forwardDrawableResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "rewindDrawableResId"

    const v2, 0x7f0800ef

    const v3, 0x7f0800eb

    const-string v4, "forward30DrawableResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "rewind30DrawableResId"

    const v2, 0x7f0800f1

    const v3, 0x7f0800f0

    const-string v4, "rewind10DrawableResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "notificationImageSizeDimenResId"

    const v2, 0x7f07007b

    const v3, 0x7f0800e8

    const-string v4, "disconnectDrawableResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "stopLiveStreamStringResId"

    const v2, 0x7f1300a2

    const v3, 0x7f13007f

    const-string v4, "castingToDeviceStringResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "playStringResId"

    const v2, 0x7f13009a

    const v3, 0x7f130099

    const-string v4, "pauseStringResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "skipPrevStringResId"

    const v2, 0x7f1300a0

    const v3, 0x7f13009f

    const-string v4, "skipNextStringResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "forward10StringResId"

    const v2, 0x7f13008e

    const v3, 0x7f13008d

    const-string v4, "forwardStringResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "rewindStringResId"

    const v2, 0x7f13009b

    const v3, 0x7f13008f

    const-string v4, "forward30StringResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "rewind30StringResId"

    const v2, 0x7f13009d

    const v3, 0x7f13009c

    const-string v4, "rewind10StringResId"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const v1, 0x7f130083

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "disconnectStringResId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/cast/framework/media/internal/ResourceProvider;->a:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findResourceByName(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    sget-object v0, Lcom/google/android/gms/cast/framework/media/internal/ResourceProvider;->a:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method
