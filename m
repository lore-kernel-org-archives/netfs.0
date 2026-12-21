Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886320;
	b=t+4RdI6JHbQWG/FglfPEQFBdbwfFxAAgjMiouCossIDFnFKJcOUHmhG62LJoKNkKKHxq
	 U8sSJIVhA/7yfrn0+IOlq9FnGW4TUBMIhrSYdRLzZojPSgPn2WKA9QwwmVIfvqSK47xFT
	 ItNt8EVPYgnoOSjV9xxzhICY6j6aviYRy3JUYNYtwRxgMzCf4OETunCvk8fPMgoTzeYMz
	 v0G21DVtRLLzO2F7sT3c+67rF1l1XGHWDeI8206HFYpnNaSyxAnBlZkkshEloM6SlrhZv
	 zbkjljU3jOggA5fiwrqz1+48M0dPrSteF+i15Hago1Md8m3ZWiUJCvfAfYjoZ7gF6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
	b=3AjiAGXAh7k3AqDoftbHrdr8OUY7VRPXFE/m6lkvd4KFGIEAilRfl2M858ybPd9e206v
	 ckTUkS3Qj3gESmfO/m4NTRUxvecDAWdUKWfWdMeCQ4Fmzrgyr+uFLijqeLCESItzA+ne2
	 chY04sA+4HrICtCKV5FgyOuwDAa/PMtT5yZr+V38PNlHlpIEkttuMGp1q9/eLSTCH+Lvv
	 0TkMFCF3jIpB+my2fRiB5zFYFxQ4fTlLCuj5239fZvxBE0sX65MKjCHt0jBT8sJbRqAZY
	 L6idtBhd0yZSzZ5vnKW/7URzD4tyxfSfskZjGFcJO37QWwwQYJabevIKGag6ceaxPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZdLw29Oh;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3F3606A330
	for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZdLw29Oh
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so911945e9.2
        for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 12:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797886318; x=1798491118; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
        b=ZdLw29OhZha4dWEIeHunsK5Prj40sTV713f6HJVFAZ8PaY90KY4VYiMiuGZwCfrbZz
         l11zLr6cG+cyYmdV6tLtJaiWd17yjZi1SaKF4pu6tkoEoFV/qkajyW7VU0pAy11QcZ0U
         vrW200nUQSFHI/P7Y32el2KC9wuHwCjJ2X8nyzGiarmsAuufvXULOidhKDax3EyCNEBh
         p7WoR1DfCz/VG+6XEVx1yLuHednFhlmpP/73d442zEfIyRd1zV8JxDyFRyMTGsJ29WgZ
         zh/IaQR365Jp3kYL9Fg6PNlTiZOz5vgIoKI1lGixlYQBUq1l0CC4d6niN4hMw7ZfoJRI
         wMzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886318; x=1798491118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
        b=hWKvqLScZA5ya6fyLLpGWm2gioT0GzwcTI2Rs5JF3qDjDrmsEOc/pS6QyeSxOTJeF2
         mSncL7NcRRW5hPY2Tms0s1oo7jmEv+P813rc8TJKRtqAqHAf56oPxaRoytOYlyqxyKi1
         /CfTZ/qyG4uX+gtkvm6095XaR5IVMabeb/1Gxt43FHQuhvSHJJO4MhL7yL/nZ2LTLEwX
         IxGUUPvFnvGpIUN47UGDb4fw10NTOdj/M44FhuKjx2kXiCNBf7b+RGG3esMjo5KsNUWc
         GvQj60wZFv+f072o+4Aecs7pQCfgErprwr073fwxmnqxEfQReaL4rR5jeMc63oQcadTV
         iYiQ==
X-Forwarded-Encrypted: i=1; AL+hErGsraQGNOkPSIs6fbQlSEmpTrrmmca3ilzA2yVcjTQ6ZQUhHDSphujb7W0BOgRhhCUtOgzRxw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMuohpLFd1zruNo2JewBdAOY/G+aVsHYMHvtIjV24U150Wuqmw
	xUG5CV/hzITY6vdqr2sNy+TNHTIG+hUK5g8V5vugPZVayQP1nqI6qbxae2wiHQfM0LI=
X-Gm-Gg: AZFdTZdY2Y153BMX+gtX2J4mRveRLuaTGqAp++/O+XUWsNd1RT2EAwEd0920/eqH71Y
	uftTJDqMlPM++CyRoKpgvWxTaIRGoUO4Zfif71CKo0h4Y6/5njQxMGCKKqCO8tfDaJsur5CP1kn
	POjm0oGwWihotOV4w+1Ot7dA4W9XiaV0Teix787ssRKP80GMZy4AiD6woJ+SsRFGtYTVUPxNGI0
	QqdOSniGbwitN/rPz3SSGDZvutx3oL//Ud+XgDZLW3CSgJgxNWH7XDI3xNon0OpZyDy9AJuJCW/
	iVgzWCzHBrfdloh7Nyypk7qBu6P5WGbnhEUVxA2tAucvLgldxNQuWlsEITe3/XMU+bcHLqwqmch
	IqZQ8m2CTU1w761bx5ZBp8vk6r4kQJLFJ/gvVz9vGruUhovAiIYB97Wjqz0nDfcoF4m4bW8xZEU
	sXSLsuYyQNxAhiskctbf0DMakcWdY8hFJXMXlFgXEDyZzXWASlFDyKn9RXezhqyHOjrglPHWIgY
	+It7K/5lr6nB4Yuyd0m88EviHUIxjFefn7W6tpWVo1QUFZ/Wy11XTaEZrhTSvzYOpBfIrwXlprK
	2AD88FuWmONgTK5KQxO01aHjo41SPptdPP3iPZgG0Vn23tOA8vvkhieTJyHdiYFRilq5B7A8YBq
	N9Fv4oGfttIGY8i1eESroQPcq0PYiuvGeFo8YWqafakxuULA69F0I2Cb1U02qA1SF38opzugKJw
	==
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr226515e9.17.1797886317730;
        Mon, 21 Dec 2026 12:51:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm206733445e9.2.2026.12.21.12.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:51:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Christian Brauner <brauner@kernel.org>
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] netfs: don't enter FS reclaim from the collectors
Date: Mon, 21 Dec 2026 21:51:48 +0100
Message-ID: <20261221205151.915740-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

With PG_private_2 copy-to-cache, the read collector unlocks the folios
to be copied and appends them to the copy request, but their cache
writes are only issued later (when a subrequest is full, or at the end
of the read), and PG_private_2 stays set until they complete.  The copy
request's write collector ends PG_private_2 and may reissue short cache
writes.  Both make GFP_KERNEL allocations (subrequests, the rolling
buffer, the cachefiles kiocb, read retries) while such folios are
pending.  Direct reclaim can then reach netfs_release_folio(), which
waits for PG_private_2 on a folio that only this thread would ever
finish.  The thread deadlocks in an uninterruptible wait.

This happens easily when collecting inline in the app thread of a
memcg near its limit, as memcg reclaim scans the very folios that
thread has just read.

Run the collectors in a memalloc_nofs scope, both in the workers and
when collecting inline in the app thread.  netfs_release_folio()
does not wait without __GFP_FS.

Fixes: ee4cdf7ba857 ("netfs: Speed up buffered reading")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/netfs/misc.c          | 9 ++++++++-
 fs/netfs/read_collect.c  | 7 +++++++
 fs/netfs/write_collect.c | 5 +++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
index a0cc248a284d..b99257e86162 100644
--- a/fs/netfs/misc.c
+++ b/fs/netfs/misc.c
@@ -7,6 +7,7 @@
 
 #include <linux/swap.h>
 #include <linux/rmap.h>
+#include <linux/sched/mm.h>
 #include "internal.h"
 
 /*
@@ -306,6 +307,8 @@ static int netfs_collect_in_app(struct netfs_io_request *rreq,
 				bool (*collector)(struct netfs_io_request *rreq))
 {
 	bool need_collect = false, inactive = true, done = true;
+	unsigned int nofs;
+	bool collected;
 
 	if (!netfs_check_rreq_in_progress(rreq)) {
 		trace_netfs_rreq(rreq, netfs_rreq_trace_recollect);
@@ -337,7 +340,11 @@ static int netfs_collect_in_app(struct netfs_io_request *rreq,
 		return 0; /* Sleep */
 
 	__set_current_state(TASK_RUNNING);
-	if (collector(rreq)) {
+	/* See netfs_read_collection_worker(). */
+	nofs = memalloc_nofs_save();
+	collected = collector(rreq);
+	memalloc_nofs_restore(nofs);
+	if (collected) {
 		/* Drop the ref from the NETFS_RREQ_IN_PROGRESS flag. */
 		netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		return 1; /* Done */
diff --git a/fs/netfs/read_collect.c b/fs/netfs/read_collect.c
index 75c8874ec459..77daf3722d5a 100644
--- a/fs/netfs/read_collect.c
+++ b/fs/netfs/read_collect.c
@@ -10,6 +10,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include <linux/task_io_accounting_ops.h>
 #include "internal.h"
@@ -530,14 +531,20 @@ bool netfs_read_collection(struct netfs_io_request *rreq)
 void netfs_read_collection_worker(struct work_struct *work)
 {
 	struct netfs_io_request *rreq = container_of(work, struct netfs_io_request, work);
+	unsigned int nofs;
 
 	netfs_see_request(rreq, netfs_rreq_trace_see_work);
 	if (netfs_check_rreq_in_progress(rreq)) {
+		/* The collectors issue and complete PG_private_2 cache writes;
+		 * FS reclaim could wait on those folios.
+		 */
+		nofs = memalloc_nofs_save();
 		if (netfs_read_collection(rreq))
 			/* Drop the ref from the IN_PROGRESS flag. */
 			netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		else
 			netfs_see_request(rreq, netfs_rreq_trace_see_work_complete);
+		memalloc_nofs_restore(nofs);
 	}
 }
 
diff --git a/fs/netfs/write_collect.c b/fs/netfs/write_collect.c
index 532f44af83be..270fa619ea75 100644
--- a/fs/netfs/write_collect.c
+++ b/fs/netfs/write_collect.c
@@ -10,6 +10,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include "internal.h"
 
@@ -512,14 +513,18 @@ bool netfs_write_collection(struct netfs_io_request *wreq)
 void netfs_write_collection_worker(struct work_struct *work)
 {
 	struct netfs_io_request *rreq = container_of(work, struct netfs_io_request, work);
+	unsigned int nofs;
 
 	netfs_see_request(rreq, netfs_rreq_trace_see_work);
 	if (netfs_check_rreq_in_progress(rreq)) {
+		/* See netfs_read_collection_worker(). */
+		nofs = memalloc_nofs_save();
 		if (netfs_write_collection(rreq))
 			/* Drop the ref from the IN_PROGRESS flag. */
 			netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		else
 			netfs_see_request(rreq, netfs_rreq_trace_see_work_complete);
+		memalloc_nofs_restore(nofs);
 	}
 }
 
-- 
2.53.0

