Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847619;
	b=kmILf1jExD7BaD/lOwIzmKF5TQmeg0EdKJ8GKXNnqc0Uo3fhg63jJvGLKC+TOdT4pLYH
	 2JNvKB+tIoUfiz/yMz3w6ds46E8kaHWX0dihc8x5nvJlD3BlDfoMOm7lw1LhtiA5fLByk
	 BtmTNK/mglusS4rOEtdTGeL1/RSDHZWHb/ZQh6kOo3vYOKlQxP9f7rXfh6ofmZPtIcRVC
	 /9+04xWQu0r2pKoy7WeibmXf5FF+5nSAZ18uAzdDADjz3GALdU8N8O6wEekfbqDJMqgaM
	 ZQ6mC2bjRyY/zkoE815p6XPvWf/j+Nf0v4/E64cb86Bx0lEtgppV8mL4dALDQuVaAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=cGLxHYFrzHhbY15c01da7G7FElrt67gEOpvOoADLsAM=;
	b=MdK8PAU1T8kAiFrVQZ3luILnOQtrDIhUKSca17uxiFBSGFkxnwR9L1Pe099aibji6+Lw
	 b2dC2+GN6hwU/bPe9l2Xfu7UHiptJ7ycqvOK4UZCM6cZbi4qo9TKeqZhuH0qRumd4D1K6
	 rV4TTfuxwygi9LuP1RAKvuwOsUIYqSVKxnwSt4H7O21gJlfAQ648ku2F45VIen0cZWI6B
	 Zb3vePygDoeRrIeS4eLXiuJgaWpI7DKDbp78srCQpad8VEI/HPS96GL0pusq8hztIKuzz
	 dDiJ+YIrki7yCmA24ZrUwxQglqAZYT3r5zLYCjC5/c3meFAfO5yDcXfSE/5uYV1hc5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rw6Ratos;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C718F606A332
	for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 10:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C718F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rw6Ratos
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5824dae3648so3151274b6e.0
        for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797847618; x=1798452418; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cGLxHYFrzHhbY15c01da7G7FElrt67gEOpvOoADLsAM=;
        b=Rw6RatosOCP/kXHb1ApPEC/5DC6u/v9IY8e6tCei0/sPzGDzDXcrofnjmkgvA/cohB
         xLYeeIxAXEsuUZst+YnW1WqlquUXL5H2WVgOqs/DUCghTpEIUUvZV/hYDwQPEnut3yOG
         k9l2IeAtQEHDROB+9wf2MoBhzzVdpV8HqYY4obOGAQBXrW2uUCv3M/gkL6QmWV/0N2nA
         cnf6Acgc5sPV7gGQZeAHKVPtgkGyXDCtkqlE+Q3SCDMOPgSCAl72a0XjY47+Xa1esVJh
         nk38VnyO/sWOjEhxmD0gwuo1ze0nxRieWv9FW4bKd1sH4PIypedmB+YNPwYy/4/ZO+6I
         Vk9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847618; x=1798452418;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGLxHYFrzHhbY15c01da7G7FElrt67gEOpvOoADLsAM=;
        b=e2ZW5zG0SwwQ2TwUqwO2tcVaJvSYjdtt2cbGYpAY7KNcgU1ub37bqSnRZwHVjha10A
         415Xuh98j1Y2/2hhSBxNOsxWu+J2iBaUE2kr36FNeeDaD94N2VYV0JapixdfI9UqzPxQ
         PTipjib6FgzYbYvo4TKAHr/0PlcqAXsiHyPNyfjTUIya1y8c+bSZXBiCzWvHxKjO8JQD
         Fbedc2deWz5GUlJ+KZCcZ+OsSqKyj5FHLaZ7tPSRePpltXES+FSOtDf62+IGgbBhIuIw
         OEO87M8/FaIpQSomaazilqeUGKen3hCfz+00A4jLbi477TvSevw5MYBUCHcdAiQiVUQG
         8Smw==
X-Gm-Message-State: AB4q+uHFwoB9ONXlMyeL+PA/4Shs1572B/IJ4Yz9Bwct6UR9XokGrxjM
	QyKFFJqZjBlnLJIkIbDTY6P48hNiYuQ5oio8E3CQw/1FpgsiinRTsin39lePMZJBg1jgLyp4Wx3
	uRiVQSeFXqYXSNX6fid9ehJdS+ikZbdHrfz8hesO21ANbU5U2dyyMM/km3jPrbM+4vGymPI8JRP
	3cEUMDct/Q6thoxqe59IaRk+E0sTfw7wvz4HjN/QC4dDnyevv8K5DiNwNeDA46KP8xA+s=
X-Received: from iosd19.prod.google.com ([2002:a5d:9653:0:b0:9eb:3fa6:6257])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1904:b0:4fb:b543:dc3c with SMTP id 5614622812f47-584ca097ec9mr4853131b6e.5.1797847617457;
 Mon, 21 Dec 2026 02:06:57 -0800 (PST)
Date: Mon, 21 Dec 2026 10:06:56 +0000
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221100656.2133307-1-zhenwenliang@google.com>
Subject: [PATCH] netfs: initialise cookie list heads before the allocation
 error path
From: Zhenwen Liang <zhenwenliang@google.com>
To: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>
Content-Type: text/plain; charset="UTF-8"

fscache_alloc_cookie() jumps to nomem if the key or aux allocation fails,
and fscache_free_cookie() then runs list_empty()/list_del_init() on
commit_link and list_del() on proc_link. Both are still zeroed at that
point, so freeing warns and then dereferences NULL in list_del().
Initialise both heads right after the cookie is allocated.

Reproduced on next-20261218 in an x86_64 VM: an NFSv3 mount with -o fsc,
failslab set to fail the aux kmemdup() once during a lookup; stat() of a
new file gave the WARNING at fscache_cookie.c:58, then "list_del
corruption, ->next is NULL" and an oops. With this patch the lookup fails
cleanly. The failure needs the small key/aux allocation to fail.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 7f3283aba39a ("fscache: Implement cookie registration")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 fs/netfs/fscache_cookie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/fscache_cookie.c b/fs/netfs/fscache_cookie.c
index 5a226f9cbdea..4e82d6cbde26 100644
--- a/fs/netfs/fscache_cookie.c
+++ b/fs/netfs/fscache_cookie.c
@@ -336,6 +336,8 @@ static struct fscache_cookie *fscache_alloc_cookie(
 	if (!cookie)
 		return NULL;
 	fscache_stat(&fscache_n_cookies);
+	INIT_LIST_HEAD(&cookie->commit_link);
+	INIT_LIST_HEAD(&cookie->proc_link);
 
 	cookie->volume		= volume;
 	cookie->advice		= advice;
@@ -359,7 +361,6 @@ static struct fscache_cookie *fscache_alloc_cookie(
 	refcount_set(&cookie->ref, 1);
 	cookie->debug_id = atomic_inc_return(&fscache_cookie_debug_id);
 	spin_lock_init(&cookie->lock);
-	INIT_LIST_HEAD(&cookie->commit_link);
 	INIT_WORK(&cookie->work, fscache_cookie_worker);
 	__fscache_set_cookie_state(cookie, FSCACHE_COOKIE_STATE_QUIESCENT);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

