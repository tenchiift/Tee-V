###### Class androidx.appcompat.app.b0 (androidx.appcompat.app.b0)
.class public final Landroidx/appcompat/app/b0;
.super Ljava/lang/Object;


# static fields
.field public static d:Landroidx/appcompat/app/b0;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/location/LocationManager;

.field public final c:Landroidx/appcompat/app/b0$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/location/LocationManager;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/appcompat/app/b0$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/app/b0;->c:Landroidx/appcompat/app/b0$a;

    iput-object p1, p0, Landroidx/appcompat/app/b0;->a:Landroid/content/Context;

    iput-object p2, p0, Landroidx/appcompat/app/b0;->b:Landroid/location/LocationManager;

    return-void
.end method

###### Class androidx.appcompat.app.b0.a (androidx.appcompat.app.b0$a)
.class public final Landroidx/appcompat/app/b0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:J
