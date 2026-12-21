Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867638;
	b=YxOUiSfqcAcQpKS6oWBZY1HUp0JhC1RGEDjWHjx4ktC+aZDGJP4La+mTN5GYwQ4xBmpU
	 FTdjNst7UZzfCaJzqv7NDNFPvXXZfnKYSGidO0zB4kDbyphfDo1Oi3vMXlKXh7Qn4MLeK
	 K62oOm2x2h4Jmd7pMAXBSvzoMd/OlT2wXK/6tbZn4gIXqDJNcJkid9aa/lGyztAtbWG0z
	 jAfQXCt5hs0SLp5CyCVKvZ2U+PIappL5fFhq6qXln9h+v+6MMVoALVIGfkJjt16fdZJMg
	 9HDlhR6X2pmFUff2cd2t7rv35UEqAH51Ya0Zcnar+gO/HY9OgEAkiEsgAe+LizcyLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
	b=nnxH9bg+JGZHOTEt0JP7fnGj90lNJTfgsspyQDVlTYRqvWH8jABle3eG2s+ry6qAdGsQ
	 qJfgpOkBA1KwZ4maQpCt27Mt4OjVMGZIvzgHEZvhgtEVk5HEtL+IMnleQhTJTlt/srEcp
	 w4j61EVkxNfGT0s3PM5O0c7JbB6pM9kYLEBEKtigpiWKgMEuTwVev1d9wihpICSVnlgV3
	 bFrP2jd5+oS2r59+su2a5hRtecQYlPasf3dW5ipBt+/in4dzSP5EJFm0LDXsEBvV2c6XB
	 7tijtE0Vls2VT1kU4xkmCqE/eavs+4xtnHpD0KGhajMU+7/GAnhODex4eg3ARL3L5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nV14rCjy;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7ED606A688
	for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7ED606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nV14rCjy
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso39666751fa.3
        for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 07:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797867636; x=1798472436; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
        b=nV14rCjykrnEGB4pFaR7o31gPdwtQT2hG1AziK29SasypB9pKtnheBLviKVxnvqayE
         llmf5b5xL0UdVUqbppXNn2X6dPXJS/GxFpRXWeFklgqFQujPMjtKB91HyHHqQPf05iZs
         KglLWTqViPPr9uivJ3XCDIus2yFEfHlbYOk/MbSr1b4PLaxKoD1IzWeADA2WDy0++nvW
         F8OXigIJ2RhrULpD9q9CrFLTQEeew2IAfieaQL4dJzmw6vAk02MCwvE0uJuq4qcM9kZT
         srNMpXLe5pmuYADRzdv+KBfvqTSOZMJn7SfGCOrlbCkf8qcG09H1awkASLLIVjbCmnRC
         GO3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867636; x=1798472436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
        b=x8ZXtB5BzoNgJAk1C31UcKPU/mopTDrZ8jUlDNwTFvEDhssIoYzWhYAzevpciGrVJL
         wusdVppV3W/hTfXgUQrNeQq3E4xNc/0JQl8M+pW+QZaRtsLzEGEHjZ+iMJC8Av7iTtO5
         4HXXmnGPOrbROt3/h+W3zALUNHLykfyRIX/h/j+hGDb/1kf0CF55fiNAHHIRjx1kNGWO
         TvBSBnoUNuBIesqZJ/ZbxYAsDDsKlvAH10cdPPWKVatOE6hN6MEQMjaip6idIkRIXgRH
         2yEvRMBmwqssTmPlxGoEOzQtniuCvoj88eq2Y9KTDWSxmC35N9tBS7X2rs4XllCM1+H5
         fMZg==
X-Gm-Message-State: AB4q+uF3CArY3bYC4+pt9psjr6EBnSIp5JAPVQP927R1XX6iyVsmjiKe
	4rTO8aaTpyQipMx4BaJa1XNAvM8o/rvY3/TwH7nknlNLPD/hwc8VKibw
X-Gm-Gg: AZFdTZcG26tLVOT5Ywk75hUWQum2fzrpNaISa59aOZIzlkylBupM/C3v/hoGT91Jk1D
	lTjMIZBigerZ7tYeOwJxHiam/CXZNFLK7qdLM+SAj/Gy7ITdzwhjYZpyDfzkT55q/+4DU366EjP
	qlxt84Y95U84gSu4iPbqmxKloCmMU71luk+qSG5OnC+DoVRu4m4SiWgMnkm2JJ1vcRzrR5NODlu
	9WHCKdmc3HtoXDwWgyyw1D/tQoSgLzAYKABVpN8n0gxiL8B10vVtuGTEIZdNdj3X5nYfTuHGu9o
	OrVurKBGoCjyzSKL6TPt6Fx9dbOmHqHLYhu+R8kekm5mAfO1JE/LsV+6Rrn3WpHWVJWisTVWclc
	5dGdIFC7KblhsnxF7Zrr4+bIBzbM4kXocjjBgaO0nyNtTUMBI77CuV3MzGqp6YfOy8lYWA/y792
	pl3DSq1Ybi2WCaUx9WOyOx92NyWYBkvoimV9dj4yvg5st1dEfV+FeIY2i15gmMgi7wXfrCNE6ah
	9tkBOWyujRmxwdS+W83d0jZP1M2k7Y/h+OE46BoK/9g0xo98JtnoDnyftyC6ZOD6ndNtQLP6RdV
	oiV9HzbNPz2p0PPDDIb3vFygL4uhVJl4CTLn4LtUFsZT/OeLX/NWJPm8jJh9WWGB+c3qXVhtM/7
	R/dURXl1WDJHgSfswjXQt8W0OBnH1Zp3ML+3EPEl9zheRE4J72ujr/9obZR2em0+5s8Iyto6GlU
	TickPgcqpXx2q6LZ+Hq+APUWbn3i5an+oD21ztXDuKspvedhANNhE06F0Pp1brsn0a9bVeI+4=
X-Received: by 2002:ac2:4e05:0:b0:5c3:a802:4056 with SMTP id 2adb3069b0e04-5c580a38a0cmr1569419e87.35.1797867635339;
        Mon, 21 Dec 2026 07:40:35 -0800 (PST)
Received: from localhost.localdomain ([181.116.91.254])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1489110e87.72.2026.12.21.07.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:40:34 -0800 (PST)
From: Taras Yanchuk <fotofiles@gmail.com>
To: dhowells@redhat.com,
	pc@manguebit.org
Cc: netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH] netfs: Retry a buffered write if the source page was unmapped
Date: Mon, 21 Dec 2026 12:39:47 -0300
Message-ID: <20261221153947.57381-1-fotofiles@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

netfs_perform_write() faults in the source buffer, then gets and locks the
target folio, possibly waiting for writeback, and only then copies the data
with copy_folio_from_iter_atomic().  Page faults are disabled during the
copy, so if the source page was unmapped in the meantime (by reclaim, page
migration or automatic NUMA balancing), nothing is copied and the write
fails with -EFAULT although the user address is valid.

generic_perform_write() handles the same case by faulting the page in again
and retrying.

This was hit by QEMU using disk images on a CIFS mount with cache=writeback
on a 7.0.14 based distribution kernel.  Under heavy page cache load, a
pwritev() from guest memory returned -EFAULT out of netfs_perform_write(),
with no SMB error, and the guest was paused with an I/O error.

Unlock the folio and go round the loop again instead.  The fault-in at the
top of the loop still returns -EFAULT if the address is really bad, and the
signal check in the loop keeps the write interruptible.

Automatic NUMA balancing alone is enough to trigger this on mainline with
plain anonymous memory.  With the patch the error is gone, file contents
are correct, a write from an unmapped address still fails with -EFAULT, and
one from a half valid buffer is still a short write.

The cause was found, and the patch, its description and the tests were
written and run, with an AI coding assistant (Claude Opus 5.5), starting
from the QEMU failures above.

Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
Cc: stable@vger.kernel.org
Signed-off-by: Taras Yanchuk <fotofiles@gmail.com>
---
Test programs: repro.c drops the page table entries of a valid MAP_SHARED
buffer with MADV_DONTNEED while writing from it; numa.c uses plain anonymous
memory and threads that hop between CPUs; verify.c compares the file with a
model in memory and checks bad addresses. I can post them on request.

Mainline 64d0b2eb8742 with PROVE_LOCKING, CIFS mount of a local Samba share,
VM with 8 CPUs and 2 NUMA nodes:

                                          writes    EFAULT
 repro.c, 10 s, unpatched                 646692     52711
 repro.c, 30 s, patched                  2088491         0
 numa.c, 60 s, unpatched, balancing on   8903460         6
 numa.c, 60 s, unpatched, balancing off  9978744         0
 numa.c, 60 s, patched, balancing on     8650522         0

The NUMA scan period was shortened to 100-200 ms through debugfs.

 fs/netfs/buffered_write.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
index 42ca521..f3a6bab 100644
--- a/fs/netfs/buffered_write.c
+++ b/fs/netfs/buffered_write.c
@@ -358,6 +358,14 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 		written += copied;
 
 		folio_mark_dirty(folio);
+
+		/* If nothing could be copied, the source page got unmapped
+		 * after we faulted it in (e.g. by reclaim, migration or NUMA
+		 * balancing).  Drop the folio and go round again: the fault-in
+		 * at the top of the loop returns -EFAULT if the address is
+		 * really bad.
+		 */
+	copy_failed:
 		folio_unlock(folio);
 	retry:
 		folio_put(folio);
@@ -384,8 +392,6 @@ out:
 	_leave(" = %zd [%zd]", written, ret);
 	return written ? written : ret;
 
-copy_failed:
-	ret = -EFAULT;
 error_folio_unlock:
 	folio_unlock(folio);
 	folio_put(folio);
