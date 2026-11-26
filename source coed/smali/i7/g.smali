###### Class i7.g (i7.g)
.class public final Li7/g;
.super Landroidx/mediarouter/media/w$a;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;)V
    .registers 2

    iput-object p1, p0, Li7/g;->a:Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;

    invoke-direct {p0}, Landroidx/mediarouter/media/w$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final i()V
    .registers 3

    sget-object v0, Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;->d:Lo7/b;

    iget-object v0, p0, Li7/g;->a:Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;

    const-string v1, "onRouteUnselected"

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;->a(Ljava/lang/String;)V

    const-string v1, "onRouteUnselected, no device was selected"

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;->a(Ljava/lang/String;)V

    return-void
.end method
