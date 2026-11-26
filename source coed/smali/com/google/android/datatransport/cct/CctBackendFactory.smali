###### Class com.google.android.datatransport.cct.CctBackendFactory (com.google.android.datatransport.cct.CctBackendFactory)
.class public Lcom/google/android/datatransport/cct/CctBackendFactory;
.super Ljava/lang/Object;

# interfaces
.implements Lt3/d;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Lt3/g;)Lt3/k;
    .registers 5

    new-instance v0, Lq3/b;

    invoke-virtual {p1}, Lt3/g;->a()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lt3/g;->d()La4/a;

    move-result-object v2

    invoke-virtual {p1}, Lt3/g;->c()La4/a;

    move-result-object p1

    invoke-direct {v0, v1, v2, p1}, Lq3/b;-><init>(Landroid/content/Context;La4/a;La4/a;)V

    return-object v0
.end method
