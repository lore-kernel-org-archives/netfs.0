Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916476;
	b=y6tXHcUgICRRYnQpabsu8dQYeUfwHS6cOVoa5bwsyrdSwfzk7CT+k2KKt2heQcjhSEzg
	 /+0d+MMqRWxNOcBKwnsQEof9p3RefBQ5cQ3jnLZl0ApdGmSKCnpr0ReKQgqx6REHHgewW
	 OTCphb1kTywIAoLjm8J0SuRorO80oi7r3swYvCk/PPM28TIvQGgZIGB+bW/sKqaK2X1Bi
	 LtTDGISUNZ4QvoSsWekAoYDOHfXkAFMV7YGBqJMTMQCW2IB2ViQkTNrL4I06NBLKqahY8
	 ltaw+xjnzerRQYRti2KXoxmSkc6hURU0F5o8Ms5qntq/TDVVhaQVg9gLsKJVKDxS5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
	b=Vq4YW7aBHce8KY2lT0aPcUpcI1BMqIvQ/j7gYKvGmmON12dz+dHATFjluRi1WTA4Tidi
	 Ieb2ouvIafdNToygQfYopPdGJguvR2n7JE5xoqM9yH7gUdpr8J58N1aU7/pGt/RHrBcmH
	 yGgdTzLwbWfBl+3YDktjp8xq+8jRQTQ8yVSk0dmHJ3QLwNViEu/9v11qlV5trko5xb9ns
	 aCug4QsHQ3ZCKatb3ZGHnOjomkt0xihpJZUTVqFPQW0xldwkfurfZy45gdNPgE+OgAjKu
	 8zZxRtkAtHDQhFTLDnAEzpxTvGcp5NVgvab7eIyp+TqGDTjReUEu9pMzqIQMvdOM1VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0t0XXK5A;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D47606A688
	for <netfs@lists.linux.dev>; Sun, 29 Nov 2026 01:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D47606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0t0XXK5A
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5495d549924so97302131cf.1
        for <netfs@lists.linux.dev>; Sat, 28 Nov 2026 17:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916475; x=1796521275; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
        b=0t0XXK5AquSi0O1aPnyzPHgGB+AjWeCJ5Ue7collm9s6yBnesfjMOKsHC3rlJcoNeL
         UIGo0Rg20qafdm5nlhjhizxsfo5yaOtPkXp+4fYtlEBg2TMzT0OaDDQXAU+hB3xHtpXP
         qmqwI/5D5JGLQH4xPQKz6ew7pgu4luvIAEPsFNT3Ll1Ju7XI8e4gCf+gPbbq7jbVGnIo
         3loVp2DVArRagTzTD1v9NAiNL0P8VwzA7T450zYh3gxm3FhpiiqHwukCsVj9Yccd3UUa
         Xj0RbuVOkSYrUsnBX3co4Gc8f0KdFY71qkK21VR+Oq3d++yErpIAexRM34xL7dnMZCkD
         f3xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916475; x=1796521275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
        b=QyYJc9MG75/EISdMFXDme2MaRcDB6AO5rInuSUad0QzLqFume7ao54wAfJxOXHIoTs
         IH6dBUzcVHX0TZS9fuvrYNSa+kS+S6VI28LzxF5LQevTsprSLxB80SgVkB2q6aGC3vdl
         qTH7P2bEqvXgdZ/yAA104FW3AcG89cZ6uhrP6le9CpOO0HyKcCozLhXYtdiYSBv5TBz6
         YhGGsorsmxvXdg5GLR15F0Lx2HHRia2/5RqAibbNAn+mfv/Udg3oTaNPZkandpycRQSJ
         c/l02SKZYypmUY282AG/0+IlphhDBFvHavGtq7MQDoTmyQkk5V2t/d7b7aWAeg1/fI4b
         SOHg==
X-Forwarded-Encrypted: i=1; AL+hErGWT2clGVL+zW7GG+t5y3FS6oY1HxzxEGc1OZYJkK8t+v9zwS8HAelzPW/gajdN69S38wfnwA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+U+MbeZF2bswV5Y0ojM1CV5mVhIu4cEBh0uktP2taGy5mCeMC6
	vvGh5zYQt0vRtltxRr7wp7DGuysScUF7Umf4CPVypBaBVxgWbsZI4K6k
X-Gm-Gg: AZFdTZcMKBMpep6YKXCCplM5b2JRTgXJ+HZ5jTqS5ee4/To9+vijf67cd0k/UbxeBtH
	ej3mxQacb7jCu9sqRsUWYroGbW3kOap1fB2erq0zGYk5IJisaUJy31j1WDyi7pp2NxGSjI1sl1N
	WTXBWKa1tgmIm3RLfv3UoHng1gU3KJD1GLDZIYfVq0xKSqPWN/KDippqoriQi8MKAAEXCEb+R8e
	PvhUgw41KEG+OvJPMHGj8uhwnuoq4RfBaCXdkUm+NCoCk6koOw/x12cmrBSRJrD5CA2TbJzv9cN
	4E72HCrFcsW+lBPX+OYrzp6atk+B2W7BjLzTDqWG9ViByfEZMLRjngzmAzIdvP813K1my1dA+iS
	lcwgSMeGMTAdtWMRu8v0RsaIwNPsvBr57XGRahyE6rHsyjMb6oVCtDs/+M6KO8C6mBVH34o8YDe
	4uVXK7+z79A8bgM7HiZury7ZxaolRaTsIeBL2tI0jUbgwE5zlxl9qS+RZqatkj2RTu7A4HLBBC5
	9YE2Wo4MD/Ap2wX0kfaaOem2bvQFr6Zi3VCTbnbwlbFmS3jX9mpp4w1K2ihQtlgzjEXTX27dxNX
	nB60AJHxpJAG7gsolud1Zn25rBgKkWS1lhpuvZyf9j+gkqUARn8WvV3nAzDAS2SIHyeuHgX9gyV
	y/Gch
X-Received: by 2002:a05:620a:17a2:b0:949:6170:b78c with SMTP id af79cd13be357-949ba9addbbmr5236024885a.39.1795916475510;
        Sat, 28 Nov 2026 17:41:15 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca846322sm2016757685a.34.2026.11.28.17.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:15 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] cachefiles: drop the remaining histogram documentation
Date: Sun, 29 Nov 2026 04:41:13 +0300
Message-ID: <20261129014113.57320-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

CONFIG_CACHEFILES_HISTOGRAM and /proc/fs/cachefiles/histogram were
removed together with the histogram code, but the document still
describes both in a "Statistical Information" section and lists that
section in its contents.

Fixes: 6ae9bd8bb037 ("fscache, cachefiles: Remove the histogram stuff")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 .../filesystems/caching/cachefiles.rst        | 36 -------------------
 1 file changed, 36 deletions(-)

diff --git a/Documentation/filesystems/caching/cachefiles.rst b/Documentation/filesystems/caching/cachefiles.rst
index adfb7d079027..8c3c84350a16 100644
--- a/Documentation/filesystems/caching/cachefiles.rst
+++ b/Documentation/filesystems/caching/cachefiles.rst
@@ -24,8 +24,6 @@ Cache on Already Mounted Filesystem
 
  (*) A note on security.
 
- (*) Statistical information.
-
  (*) Debugging.
 
 
@@ -423,40 +421,6 @@ for CacheFiles to run in a context of a specific security label, or to create
 files and directories with another security label.
 
 
-Statistical Information
-=======================
-
-If FS-Cache is compiled with the following option enabled::
-
-	CONFIG_CACHEFILES_HISTOGRAM=y
-
-then it will gather certain statistics and display them through a proc file.
-
- /proc/fs/cachefiles/histogram
-
-     ::
-
-	cat /proc/fs/cachefiles/histogram
-	JIFS  SECS  LOOKUPS   MKDIRS    CREATES
-	===== ===== ========= ========= =========
-
-     This shows the breakdown of the number of times each amount of time
-     between 0 jiffies and HZ-1 jiffies a variety of tasks took to run.  The
-     columns are as follows:
-
-	=======		=======================================================
-	COLUMN		TIME MEASUREMENT
-	=======		=======================================================
-	LOOKUPS		Length of time to perform a lookup on the backing fs
-	MKDIRS		Length of time to perform a mkdir on the backing fs
-	CREATES		Length of time to perform a create on the backing fs
-	=======		=======================================================
-
-     Each row shows the number of events that took a particular range of times.
-     Each step is 1 jiffy in size.  The JIFS column indicates the particular
-     jiffy range covered, and the SECS field the equivalent number of seconds.
-
-
 Debugging
 =========
 
-- 
2.43.0

