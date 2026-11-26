package com.ctc.wstx.shaded.msv.org_isorelax.dispatcher;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public interface SchemaProvider {
    IslandVerifier createTopLevelVerifier();

    IslandSchema getSchemaByNamespace(String str);

    IslandSchema[] getSchemata();

    Iterator iterateNamespace();
}
