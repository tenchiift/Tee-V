###### Class k7.r0 (k7.r0)
.class public final Lk7/r0;
.super Lk7/m0;


# instance fields
.field public final synthetic a:Lk7/a;


# direct methods
.method public constructor <init>(Lk7/a;)V
    .registers 2

    iput-object p1, p0, Lk7/r0;->a:Lk7/a;

    const-string p1, "com.google.android.gms.cast.framework.media.IImagePicker"

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/cast/o;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final g()Lz7/a;
    .registers 3

    new-instance v0, Lz7/b;

    iget-object v1, p0, Lk7/r0;->a:Lk7/a;

    invoke-direct {v0, v1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
