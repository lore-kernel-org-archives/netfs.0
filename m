Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491905;
	b=pPiAortMVs7GbRFhvcb+U4jckutawM+ik4S3rkPi5DuI2cp9hzbSF2BvreHIsQtg4kEq
	 lPYjBfDG2CXPlIjlz1UFgSyBGjPXJvvkyroNETwfmbq8z2v6K3wz1puh+NI9+4ZKWA8mt
	 efjy1DhRjdzln8HeoBj51R+yDSwCgiMwf1gFAPvuyQB97z21qXiERY7hgMSDCNwURT+bh
	 vFCdU7Qqy6W2TeKrRn7BUOBwgGcEudJTqzV1M4L0UA3jL+JlXm/3X8FtEe8eqmhQdZ7nm
	 F8lGpm4txpUk57Wq925wqxuTIjlJzjSWx/yW5zmCk/1G7r29f6qts8Zcbk2lggOLJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=1/gevMNaN/4/mzj8OcBdAuLmnCDkOprGqyE3lg4OXhU=;
	b=kYgbaqY5AJw8dYeZEzHInHN1Tn28MY1lZn8ZwiV9tEs9KxIG48XnsWdTBKX3PukDxoTr
	 M0v/rPelz2ow624r7BvCpxxwPd6cXkowh14HVRKCX/erkajYJHBpP6KtYCPbP18+C/PrK
	 zEVsh+KEfemS3maOe3lXfQT9wRF2r0QwaxxCBlziiGhQTgpWK1Z7ewjdj3FNLlBeRh1M9
	 PsKXRoppycaAoqDt0T6hOfZj8VlTCZ3hnh/YEnlq53xkgkO4OP7ac8wfL6wEqBEIPBrfJ
	 b/MeuGVvB6LE9JA/qEfhQ5kIAifcTdDbUfZJ6Zocj/nz7OLv7mOSnCGCvliFiOF3Usw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eIAxa2pp;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA91606A322
	for <netfs@lists.linux.dev>; Sat,  5 Dec 2026 17:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA91606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eIAxa2pp
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8634b4bb1f7so1430722a34.0
        for <netfs@lists.linux.dev>; Sat, 05 Dec 2026 09:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796491903; x=1797096703; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/gevMNaN/4/mzj8OcBdAuLmnCDkOprGqyE3lg4OXhU=;
        b=eIAxa2pp+1550F2ZkFKAg/M6wS39t7ZCFrTDBM2ciT4UjGOWhzcFe+snzPf0IL/mv7
         S/MnJYpJClC62UI5UHAA8hLRyZZ32uvjUwGSVT7z5eqjUXTQn/Lw1eLw8EJ14WR2B5py
         m9PhCYw87tPznUdxV8L4OcBP1T/lskSd/RWIespHP6zVMZmimgnskOaGwxA6QLm2Vk28
         T9KFLjD64ypS4BJWqG2i1t567kabs2i4KFqMR1iMqKJcByNoeYYGI6V5sPD541+qO2xF
         qSabZgfA02iw77igdbCIhcW+/E7ysQ3zEzFiAMEhUoXQJ5d3lh3NBy8OGiYNElmJhAVS
         5UXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491903; x=1797096703;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/gevMNaN/4/mzj8OcBdAuLmnCDkOprGqyE3lg4OXhU=;
        b=AgW4v2flgcM9L3MNf9KQuSNULMuV3wo1TyjsGcyYl8OTz6FDC5+xewGykkql/qx8er
         DnUUPfgeY456pAJh1TIru4j2znSGAB/v/8MuUsykRCO/CJ+EIJaLzkD7Z0R4h9fCuZ8k
         uIL1Rl/CK2pvzeuEyQWvmWJCgCzHVLy/+Inoks511p0AgaBzRBXgAKgXjsUa4mLWqEmM
         v+2BNZFL9wbSZIAjxnmBk4eyJKspn5rQcb9LhMphbSToGEzHcm0/yu6uNghCafe1wOg4
         nvHzPPkH0QTlLW6bZ74gCC1xUa9j9A/HmqnsVhSwFYSYyArhqwWsG60WAW6IWs/2I0vO
         yFXw==
X-Forwarded-Encrypted: i=1; AL+hErEKRlpaQlvjbE6N9LZdI7Z8zIfPRyXnNHTL97HeZGNcYoaqca+SKvAB0Rj27a6KhWcjpDZ7Rg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+b6Se49f7s9rGh+fPDk4leDJQAGTJkVl/XYaCfN/4mWXhBPZ+7
	TZGhYJR+3rgBG7V9AKR3QVS0s73YHbie+pnrhpBxXQZYZIQCyy84CZSVyU3i0SpjX+OHRgNShke
	uUvf0/eb64RHoqCwqyVNSKHRcua9qBA==
X-Received: from jabem13.prod.google.com ([2002:a05:6638:4dad:b0:622:9529:ee52])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c7cd:b0:71a:ef4a:8693 with SMTP id 006d021491bc7-71bf20739c1mr3371357eaf.21.1796491903488;
 Sat, 05 Dec 2026 09:31:43 -0800 (PST)
Date: Sat,  5 Dec 2026 17:31:40 +0000
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205173140.231384-1-zhenwenliang@google.com>
Subject: [PATCH] netfs: Order the issued_to update after queueing the subrequest
From: Zhenwen Liang <zhenwenliang@google.com>
To: David Howells <dhowells@redhat.com>, netfs@lists.linux.dev
Cc: Paulo Alcantara <pc@manguebit.org>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

netfs_prepare_write() queues a new subrequest with a release store and
then drops wreq->lock, and the issuer then advances wreq->issued_to with
a plain atomic64_set(). netfs_collect_write_results() reads issued_to
before the subrequest list, so on arm64 it can see the new issued_to but
an empty list, jump collected_to past the in-flight subrequest and end
writeback on its folios too early. Not reproduced. x86 and POWER are not
affected (TSO, and the lwsync in the unlock orders the two stores).

Use atomic64_set_release() for the issued_to updates and
atomic64_read_acquire() in the collector, as David Howells' unmerged
bvecq series already does.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Link: https://lore.kernel.org/r/20261008102253.1003776-7-dhowells@redhat.com/
Fixes: 288ace2f57c9 ("netfs: New writeback implementation")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
David, would you rather carry this ordering yourself as a separate fix
(so that it can go to stable), or take this patch?

In linux-next, 6703bfa120ef removes netfs_write_folio_single(), so the
last two write_issue.c hunks drop there.

Compile-tested only (arm64, W=1).

 fs/netfs/write_collect.c | 3 ++-
 fs/netfs/write_issue.c   | 8 ++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/fs/netfs/write_collect.c b/fs/netfs/write_collect.c
index 6e8ea53..efad395 100644
--- a/fs/netfs/write_collect.c
+++ b/fs/netfs/write_collect.c
@@ -230,7 +230,8 @@ static void netfs_collect_write_results(struct netfs_io_request *wreq)
 	trace_netfs_rreq(wreq, netfs_rreq_trace_collect);
 
 reassess_streams:
-	issued_to = atomic64_read(&wreq->issued_to);
+	/* Order reading the issued_to point before reading the queue it refers to. */
+	issued_to = atomic64_read_acquire(&wreq->issued_to);
 	smp_rmb();
 	collected_to = ULLONG_MAX;
 	if (wreq->origin == NETFS_WRITEBACK ||
diff --git a/fs/netfs/write_issue.c b/fs/netfs/write_issue.c
index f233641..f00f1f4 100644
--- a/fs/netfs/write_issue.c
+++ b/fs/netfs/write_issue.c
@@ -505,7 +505,7 @@ static int netfs_write_folio(struct netfs_io_request *wreq,
 			iter_off = stream->submit_off;
 		}
 
-		atomic64_set(&wreq->issued_to, fpos + stream->submit_off);
+		atomic64_set_release(&wreq->issued_to, fpos + stream->submit_off);
 		stream->submit_extendable_to = fsize - stream->submit_off;
 		part = netfs_advance_write(wreq, stream, fpos + stream->submit_off,
 					   stream->submit_len, to_eof);
@@ -520,7 +520,7 @@ static int netfs_write_folio(struct netfs_io_request *wreq,
 
 	if (fsize > iter_off)
 		rolling_buffer_advance(&wreq->buffer, fsize - iter_off);
-	atomic64_set(&wreq->issued_to, fpos + fsize);
+	atomic64_set_release(&wreq->issued_to, fpos + fsize);
 
 	if (!debug)
 		kdebug("R=%x: No submit", wreq->debug_id);
@@ -721,7 +721,7 @@ static int netfs_write_folio_single(struct netfs_io_request *wreq,
 			iter_off = stream->submit_off;
 		}
 
-		atomic64_set(&wreq->issued_to, fpos + stream->submit_off);
+		atomic64_set_release(&wreq->issued_to, fpos + stream->submit_off);
 		stream->submit_extendable_to = fsize - stream->submit_off;
 		part = netfs_advance_write(wreq, stream, fpos + stream->submit_off,
 					   stream->submit_len, to_eof);
@@ -737,7 +737,7 @@ static int netfs_write_folio_single(struct netfs_io_request *wreq,
 	wreq->buffer.iter.iov_offset = 0;
 	if (fsize > iter_off)
 		rolling_buffer_advance(&wreq->buffer, fsize - iter_off);
-	atomic64_set(&wreq->issued_to, fpos + fsize);
+	atomic64_set_release(&wreq->issued_to, fpos + fsize);
 
 	if (!no_debug)
 		kdebug("R=%x: No submit", wreq->debug_id);
