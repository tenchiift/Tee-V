###### Class com.google.android.exoplayer2.ext.cast.DefaultCastOptionsProvider (com.google.android.exoplayer2.ext.cast.DefaultCastOptionsProvider)
.class public final Lcom/google/android/exoplayer2/ext/cast/DefaultCastOptionsProvider;
.super Ljava/lang/Object;

# interfaces
.implements Lj7/d;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAdditionalSessionProviders(Landroid/content/Context;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lj7/i;",
            ">;"
        }
    .end annotation

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1
.end method

.method public getCastOptions(Landroid/content/Context;)Lcom/google/android/gms/cast/framework/CastOptions;
    .registers 3

    new-instance p1, Lcom/google/android/gms/cast/framework/CastOptions$a;

    invoke-direct {p1}, Lcom/google/android/gms/cast/framework/CastOptions$a;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/google/android/gms/cast/framework/CastOptions$a;->e:Z

    iput-boolean v0, p1, Lcom/google/android/gms/cast/framework/CastOptions$a;->g:Z

    const-string v0, "A12D4273"

    iput-object v0, p1, Lcom/google/android/gms/cast/framework/CastOptions$a;->a:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/google/android/gms/cast/framework/CastOptions$a;->c:Z

    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/CastOptions$a;->a()Lcom/google/android/gms/cast/framework/CastOptions;

    move-result-object p1

    return-object p1
.end method
