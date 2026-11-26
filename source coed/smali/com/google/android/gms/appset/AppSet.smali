###### Class com.google.android.gms.appset.AppSet (com.google.android.gms.appset.AppSet)
.class public final Lcom/google/android/gms/appset/AppSet;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getClient(Landroid/content/Context;)Lcom/google/android/gms/appset/AppSetIdClient;
    .registers 2

    new-instance v0, Le8/n;

    invoke-direct {v0, p0}, Le8/n;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
