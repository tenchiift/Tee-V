###### Class oa.d (oa.d)
.class public final Loa/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Loa/j;

.field public final b:Landroid/webkit/WebView;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/HashMap;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Loa/e;


# direct methods
.method public constructor <init>(Loa/j;Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Loa/e;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Loa/d;->c:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Loa/d;->d:Ljava/util/HashMap;

    iput-object p1, p0, Loa/d;->a:Loa/j;

    iput-object p2, p0, Loa/d;->b:Landroid/webkit/WebView;

    iput-object p5, p0, Loa/d;->g:Loa/e;

    iput-object p3, p0, Loa/d;->f:Ljava/lang/String;

    iput-object p4, p0, Loa/d;->e:Ljava/lang/String;

    return-void
.end method
