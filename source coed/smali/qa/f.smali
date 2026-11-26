###### Class qa.f (qa.f)
.class public final Lqa/f;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lqa/f;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field


# instance fields
.field public a:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lqa/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lqa/f;->b:Lqa/f;

    return-void
.end method
