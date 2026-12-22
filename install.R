local({
    if (.Platform$OS.type != "windows" || R.version$arch != "x86_64" ||
        .Machine$sizeof.pointer != 8L || getRversion() < "4.2.3" || getRversion() >= "4.7.0")
        stop("INTEGRA PBPK Engine 0.8.0 requires Windows x64 and R 4.2.3 through 4.6.x.")
    if ("IntegraPBPKengine" %in% loadedNamespaces()) stop("Restart R before installing or updating INTEGRA.")
    url <- "https://github.com/auth-envelab/INTEGRA-PBPK-Engine/releases/download/v0.8.0-r1/IntegraPBPKengine_0.8.0.zip"
    expected <- "0167C2969FA13BDADDD3D853E8BEF890C08ACB913220AF605E1F15F1C23E1CBF"
    bytes <- 13620912
    download_dir <- tempfile("integra-pfbs-")
    stopifnot(dir.create(download_dir))
    zip <- file.path(download_dir, "IntegraPBPKengine_0.8.0.zip")
    tryCatch({
        status <- utils::download.file(url, zip, mode="wb")
        if (!identical(as.integer(status),0L) || !file.exists(zip) || file.info(zip)$size != bytes)
            stop("Version-pinned INTEGRA binary download failed.")
        certutil <- unname(Sys.which("certutil.exe"))
        if (!nzchar(certutil)) stop("Windows certutil is required for SHA256 verification.")
        h <- system2(certutil,c("-hashfile",shQuote(zip,type="cmd"),"SHA256"),stdout=TRUE,stderr=TRUE)
        if (!is.null(attr(h,"status")) || !any(toupper(gsub("[[:space:]]","",h))==expected))
            stop("INTEGRA binary SHA256 verification failed.")
        message("Qualified binary SHA256: PASS")
        user_library <- Sys.getenv("R_LIBS_USER")
        if (!nzchar(user_library)) stop("R_LIBS_USER must identify your personal R library.")
        lib <- path.expand(strsplit(user_library,.Platform$path.sep,fixed=TRUE)[[1L]][1L])
        stopifnot(length(lib)==1L,!is.na(lib),nzchar(lib))
        dir.create(lib,recursive=TRUE,showWarnings=FALSE)
        lib <- normalizePath(lib,mustWork=TRUE)
        .libPaths(c(lib,.libPaths()))
        deps <- c("deSolve","jsonlite","png","tibble")
        missing <- deps[!vapply(deps,requireNamespace,logical(1),quietly=TRUE)]
        if (length(missing)) utils::install.packages(missing,lib=lib,repos="https://cran.r-project.org",type="win.binary",dependencies=NA)
        stopifnot(all(vapply(deps,requireNamespace,logical(1),quietly=TRUE)))
        utils::install.packages(zip,lib=lib,repos=NULL,type="win.binary")
        stopifnot(as.character(utils::packageVersion("IntegraPBPKengine",lib.loc=lib))=="0.8.0")
        message("INTEGRA PBPK Engine 0.8.0 installed. Run library(IntegraPBPKengine).")
    },finally=unlink(download_dir,recursive=TRUE))
})