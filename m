Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218999;
	b=q6rm/oRExffo/97jCu8YYCMiv4QPWpit4L3BdToSJ8rVsrKd/O2MwpdQK94WYZK945/b
	 FsGPmOIIoK0XjH5fdU6ks1ArAE2zIbHyK+SvJ9YzOuGasvdaaJh908GM5ghQ40QC7qEVj
	 1Vf0w5yNyCp1OE9/fRdutfAoViXHlVhb0Hn7/ppfSD/iWsiRNyqKPTqeAa4gbln5EMjaD
	 QDkvWizcK2tqaTJO9bWDFuRMtPBIdR4RVTetVcJ31xnt9714wu/vLErwnKDhnBCrEBQLa
	 0lexuuOYs64M3UcNcDClJO1ZwV1WEJsE02fXSsALvBvgzFhEJ7meWgbVFMwJevXeqGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218999;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MdBoBQ/AAKmgZMC8iakmlgDYoq3z3p8FWAmC0PVWLZs=;
	b=yfcWJAsRACecSPOaTfZOcOsOOf3MZsz0buyC9iN476hmlC+KMLopt8QzZioNN5QKgQ/5
	 tvSqpDMHOZ4PFV1rQ2u0hH+//XNtFToxV5ePIpRE2egYMzeySVP9XARxjV4+XxMzklksr
	 OICsTt5q3SgO7ByYQpWxlyQ+c5TqxP2QgagbRht2s8wOIk8EL3+4Ej6TZ+hHs/KoVlk4b
	 I1ghsHnbwnPTKI2OpcMsY3/REEzTYgla3NTm3fjbFHTBgJXBmREtQ8kyGXaBHUnXoMJFI
	 nh7379DRUZrgtBHMF5q9Pkp9lMSyzO662UdBkoZbKrZs7Zx6doyhv7huN8+j+2qABkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVe5QQ6X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47BF606A31D;
	Mon, 14 Dec 2026 03:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVe5QQ6X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797218999;
	b=zvGjBNi672e/ntheygNMj90IYhw6cnEfXVmwQRxyIp7+fvM/2Wcm9ZBkjR2sfuHr3QpV
	 wkjmiKJWZhMYWd4LuNZCCB5eCNhKmOtHa/G7o7N0vPDgGHjFldyna7H3unCc1vemgYMQe
	 4w+iGy/dQhosYjG4713MUb9K+BvZMXWG7jf4M10Iyc3yAFHKNW6Eofbzn9aupNlXas2A3
	 yylxf54FxTRkTujl6pss2zkMRP9scghJl3XqUJ48XzEJhu0/8CxaBQhpauWCHbBaVO+JZ
	 YcMOqZZi5cA4MbjnRgE92XZDIZSpLrFIk2lpPe/yBU2dDtGcijSAjktOCExoUrB07pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797218999;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MdBoBQ/AAKmgZMC8iakmlgDYoq3z3p8FWAmC0PVWLZs=;
	b=Z4/fqepgauAnt5tKBh/ZSxiDfX3wTX5MBG0wXoqelLhgTEL0AymSJW5eW2YU81zIKRv2
	 5UJLd2rtJrlkJgDlr52TZ6SRKduYdrDtTjKuMLsZGrbzWxyMP/UySWLZhE7iiiuoTfx2G
	 VNK2gvyBBkxiADJDmKadCSrlAQFCnlmaKsiNEj1xyUNyltDdhG/5irdXaKvrlmiKAKwTg
	 YGW5HgriEVD+M47LbziSj4sO3i9BPyXj0b1GUyYItoihCq9OX6b02FcNMeuyZ9SmiubUf
	 crnThyE2vZtUijWjEHaCwu2rsv9+siR8n8YtSHrwjG4+4waV+tIuU1XkwQm4ii086qQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 799511F01563;
	Mon, 14 Dec 2026 03:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218999;
	bh=MdBoBQ/AAKmgZMC8iakmlgDYoq3z3p8FWAmC0PVWLZs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DVe5QQ6X4ExUbu5MlLzWL3P9+aeN+3TdJ8DaMRaheCYlMl5Yt6S9moOe/7QtJJLzw
	 PBrR0Tv+5pY/6XngEAQkzJ6iPt5Y0s2SHPvM1OyL4g0apZmM1UA0Ytzyhf9R0ybaXg
	 w2D4bf/8yg+Ko9TQiEqAAvNYUOapWoBwh3MaSBpYnZVX4gSGuXYbmY38APwo0KZGlX
	 4oFAxkCgi/mE9KMlDHFBEtyREWWdCMs93U0lifPJgVWKkVuJUNd8R8hC/URDckXULn
	 54U0Y7GNkY9Ikjt7ms5blQzktQOXr3csEIObQAq465AZCWBDWZ/QYO0Pn///+uNTOh
	 WRVV8A+2fN/Yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D170653880;
	Mon, 14 Dec 2026 03:29:57 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 04:29:36 +0100
Subject: [PATCH] netfs: Mark copy-to-cache folios from the subrequest's
 iterator
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-netfs-copy-to-cache-cursor-v1-1-7787f28ca470@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOw7CMAwA0KtUnrHUhI9UroIYgutQMySVnVSgq
 ncnhfEtbwVjFTa4disoL2KSU4M7dEBTSE9GGZvB9/7ivDth4hINKc8fLBkp0MRIVS0rUk8UhhC
 Poz9DC2blKO9ffrv/bfXxYir7CNv2Be7OYwB+AAAA
X-Change-ID: 20261214-netfs-copy-to-cache-cursor-c0cca9af3d25
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797218996; l=6504;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=im4hB8Sm1kmor+A/Hlyq/SFWXYfWTudB3En3U3+goTc=;
 b=A7vPdtEj8TADn72+MWwtom96WyD1oxyfPdklDAKAwg+cGtFsFbzKOvoHVi6WTlOMznWB4wuBx
 VUXlPLkTu8vAgoEdwdAWJlbXwPdfNERO0fVot/zWhFYOh9a11MYMjgr
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

netfs_read_to_pagecache() walks the rolling buffer with its own
folio_queue cursor to mark the folios that are to be copied to the
cache.  The cursor starts at rreq->buffer.tail and is only moved on to
the next segment lazily, at the next call: when a subrequest ends at
the end of a full segment, the cursor stays on that segment with slot ==
folioq_count().

That subrequest is then issued.  Once it and the earlier ones complete,
the segment is spent, and as soon as the next segment has been linked
in, the collector is free to delete it (see rolling_buffer_make_space()).
The next call then reads ->next and the folio count from the freed
segment.  With KASAN, under fsstress on CephFS (no fscache, so nothing
is even marked; the walk runs anyway):

  BUG: KASAN: slab-use-after-free in netfs_read_to_pagecache+0x17ef/0x1dd0
  Read of size 1 at addr ffff8881264f8400 by task fsstress/327337
  ...
  Allocated by task 327337:
   netfs_folioq_alloc+0x78/0x4b0
   rolling_buffer_bulk_load_from_ra+0xee/0x8a0
   netfs_readahead+0x4d7/0xb90
  Freed by task 328813:
   kfree+0x272/0x6e0
   rolling_buffer_delete_spent+0xff/0x2b0
   netfs_read_unlock_folios+0x535/0xae0
   netfs_collect_read_results+0x458/0x2310
  ...
  UBSAN: array-index-out-of-bounds in include/linux/folio_queue.h:250:23
  UBSAN: shift-out-of-bounds in include/linux/folio_queue.h:264:19

The read at offset 0 of the freed segment is folioq_count(); the UBSAN
reports follow from the garbage count and slot.

Walk from the subrequest's own io_iter instead, which
netfs_prepare_read_iterator() has just set to the start of the slice
and which never points at a segment that can be deleted, and only when
the subrequest is to be copied to the cache.  No cursor is kept across
the issue of a subrequest.

Fixes: 533203c41831 ("netfs: Mark folios with COPY_TO_CACHE whilst issuing subreqs")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
netfs_read_to_pagecache() keeps a folio_queue cursor across the issue
of a subrequest and can read a segment that the collector has already
freed.  KASAN catches it under fsstress on CephFS.

To check the fix, a test-only delay after netfs_issue_read() (not part
of this patch) widens the window; 8 x 512 MiB files are read in a loop
with drop_caches on a CephFS kernel mount, 10 minutes per variant:

  +-----------------------+--------+-------+-------+
  | netfs.ko              | rounds | KASAN | UBSAN |
  +-----------------------+--------+-------+-------+
  | v7.4-rc2 + delay      |     20 |     0 |     2 |
  | patched + delay       |     47 |     0 |     0 |
  | patched, no delay     |    101 |     0 |     0 |
  +-----------------------+--------+-------+-------+

The UBSAN reports on the base are the ones in the commit message
(folio_queue.h:250 and :264), from the same call site.
---
 fs/netfs/buffered_read.c | 54 +++++++++++++++++++++++++-----------------------
 1 file changed, 28 insertions(+), 26 deletions(-)

diff --git a/fs/netfs/buffered_read.c b/fs/netfs/buffered_read.c
index 69e68ef0652a..6ee944472867 100644
--- a/fs/netfs/buffered_read.c
+++ b/fs/netfs/buffered_read.c
@@ -213,33 +213,39 @@ static void netfs_issue_read(struct netfs_io_request *rreq,
  * Mark folios that we want to copy to the cache.  For filesystems that use
  * netfslib fully, we set folio->private to NETFS_FOLIO_COPY_TO_CACHE;
  * otherwise we set the deprecated PG_private_2.
+ *
+ * Walk the folios from the subrequest's own iterator, before the subrequest
+ * is issued: nothing can free its folio_queue segments yet.  A cursor kept
+ * across the issue of earlier subrequests may point at a segment that the
+ * collector has already freed.
  */
 static void netfs_mark_copy_to_cache(struct netfs_io_request *rreq,
-				     struct folio_queue **fq,
-				     unsigned int *offset,
-				     int *slot,
-				     size_t len,
-				     bool copy)
+				     const struct iov_iter *iter,
+				     size_t len)
 {
+	struct folio_queue *fq = (struct folio_queue *)iter->folioq;
+	unsigned int slot = iter->folioq_slot;
+	size_t offset = iter->iov_offset;
+
 	while (len > 0) {
 		struct folio *folio;
 		size_t fsize, overlap;
 
-		if (!*fq)
+		if (!fq)
 			break;
-		if (*slot >= folioq_count(*fq)) {
-			*fq = (*fq)->next;
-			*slot = 0;
-			*offset = 0;
+		if (slot >= folioq_count(fq)) {
+			fq = fq->next;
+			slot = 0;
+			offset = 0;
 			continue;
 		}
 
 		/* Determine how much the subreq overlaps the folio, if at all. */
-		fsize = folioq_folio_size(*fq, *slot);
-		overlap = min(len, fsize - *offset);
+		fsize = folioq_folio_size(fq, slot);
+		overlap = min(len, fsize - offset);
 
-		if (overlap > 0 && copy) {
-			folio = folioq_folio(*fq, *slot);
+		if (overlap > 0) {
+			folio = folioq_folio(fq, slot);
 			if (netfs_using_pgpriv2(rreq)) {
 				if (!folio_test_private_2(folio))
 					folio_start_private_2(folio);
@@ -251,10 +257,10 @@ static void netfs_mark_copy_to_cache(struct netfs_io_request *rreq,
 		}
 
 		len -= overlap;
-		*offset += overlap;
-		if (*offset >= fsize) {
-			*slot += 1;
-			*offset = 0;
+		offset += overlap;
+		if (offset >= fsize) {
+			slot++;
+			offset = 0;
 		}
 	}
 }
@@ -275,11 +281,9 @@ static void netfs_read_to_pagecache(struct netfs_io_request *rreq)
 		.cached_to[1]	= ULLONG_MAX,
 	};
 	struct fscache_occupancy *occ = &_occ;
-	struct folio_queue *fq = rreq->buffer.tail;
-	unsigned int offset = 0;
 	ssize_t size = rreq->len;
 	uoff_t start = rreq->start;
-	int ret = 0, slot = 0;
+	int ret = 0;
 
 	do {
 		int (*prepare_read)(struct netfs_io_subrequest *subreq) = NULL;
@@ -408,11 +412,9 @@ static void netfs_read_to_pagecache(struct netfs_io_request *rreq)
 		if (size <= 0)
 			netfs_all_subreqs_queued(rreq);
 
-		if (fq) {
-			/* See if the cache indicated this should be cached. */
-			copy = test_bit(NETFS_SREQ_COPY_TO_CACHE, &subreq->flags);
-			netfs_mark_copy_to_cache(rreq, &fq, &slot, &offset, slice, copy);
-		}
+		/* See if the cache indicated this should be cached. */
+		if (test_bit(NETFS_SREQ_COPY_TO_CACHE, &subreq->flags))
+			netfs_mark_copy_to_cache(rreq, &subreq->io_iter, slice);
 
 		trace_netfs_sreq(subreq, netfs_sreq_trace_submit);
 		netfs_issue_read(rreq, subreq);

---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261214-netfs-copy-to-cache-cursor-c0cca9af3d25

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


