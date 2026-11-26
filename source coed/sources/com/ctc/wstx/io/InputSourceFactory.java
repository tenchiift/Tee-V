package com.ctc.wstx.io;

import com.ctc.wstx.api.ReaderConfig;
import java.io.Reader;
import java.net.URL;
import javax.xml.stream.Location;

/* JADX INFO: loaded from: classes.dex */
public final class InputSourceFactory {
    public static WstxInputSource constructCharArraySource(WstxInputSource wstxInputSource, String str, char[] cArr, int i10, int i11, Location location, URL url) {
        return new CharArraySource(wstxInputSource, str, cArr, i10, i11, location, SystemId.construct(location.getSystemId(), url));
    }

    public static BranchingReaderSource constructDocumentSource(ReaderConfig readerConfig, InputBootstrapper inputBootstrapper, String str, SystemId systemId, Reader reader, boolean z10) {
        URL baseURL = readerConfig.getBaseURL();
        if (baseURL != null) {
            systemId = SystemId.construct(baseURL);
        }
        BranchingReaderSource branchingReaderSource = new BranchingReaderSource(readerConfig, str, systemId, reader, z10);
        if (inputBootstrapper != null) {
            branchingReaderSource.setInputOffsets(inputBootstrapper.getInputTotal(), inputBootstrapper.getInputRow(), -inputBootstrapper.getInputColumn());
        }
        return branchingReaderSource;
    }

    public static ReaderSource constructEntitySource(ReaderConfig readerConfig, WstxInputSource wstxInputSource, String str, InputBootstrapper inputBootstrapper, String str2, SystemId systemId, int i10, Reader reader) {
        ReaderSource readerSource = new ReaderSource(readerConfig, wstxInputSource, str, str2, systemId, reader, true);
        if (inputBootstrapper != null) {
            readerSource.setInputOffsets(inputBootstrapper.getInputTotal(), inputBootstrapper.getInputRow(), -inputBootstrapper.getInputColumn());
        }
        return readerSource;
    }
}
