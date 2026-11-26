###### Class com.google.android.material.datepicker.z (com.google.android.material.datepicker.z)
.class public abstract Lcom/google/android/material/datepicker/z;
.super Landroidx/fragment/app/c;


# instance fields
.field public final V:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Lcom/google/android/material/datepicker/y<",
            "TS;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroidx/fragment/app/c;-><init>()V

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/material/datepicker/z;->V:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public P(Lcom/google/android/material/datepicker/s$a;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/datepicker/z;->V:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    return-void
.end method
