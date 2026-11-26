###### Class sb.b (sb.b)
.class public final Lsb/b;
.super Lah/a;


# instance fields
.field public final a:Lsb/b$a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lsb/b$a;

    invoke-direct {v0}, Lsb/b$a;-><init>()V

    iput-object v0, p0, Lsb/b;->a:Lsb/b$a;

    return-void
.end method

###### Class sb.b.a (sb.b$a)
.class public final Lsb/b$a;
.super Lcom/google/android/gms/ads/AdListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/google/android/gms/ads/AdListener;-><init>()V

    return-void
.end method
