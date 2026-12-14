Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246865;
	b=G6qbSY2FjgpDvnOZ5gLLvAt8tDpzX/8qTYvpdL2X+loJJTNUscmYOC54Sx86Dy+6foZM
	 Oz0F91znECs8DUUqnLcvSZts0aEMOBIEIU9j4HHkfZLWt5SR71lpz9lycqmVwvGu+4rAT
	 IAnSWBLC7YLVHfIQoOUMF/ipgu4hVY+Rp6w3yg/Ohf2Kp7k5GF0UqS1wlYZPuy/DMYFR4
	 8y3QD5uVtybnuUsmRXlIGDK+6j3cyOT0XZ+i+vhxpEeIY5j6EsogCNQx/sYLcVhNdOtPb
	 oNf9WrNEjSR4NMe54UUWbZWHGYpMpDYG3BZTvcqaOhNarddtiAWNk/7Bs7YyEZ8nYew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246865;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K6C2f08UMmwPU5NG+od+R/fEWPS2NGgM4OiyGaak69E=;
	b=iHxFdcnrMNzQFFNy8us7BZf8yjFrf+LOnU55fH5sKaGxJ07J+BEwwOGNsr7IS4Plgktc
	 Q9dW7PNo/F2rzUaMprnfNhgzhQGf1v5EL0Te7EeZjqoq8W5dIMLwwyGwm+Dmtc7RCaXmX
	 jChDL7zc7mXTkjNH4j8v+tWmwQQliHoAgI3jIph7JmhjkKH033y9UFrPABtzebAB8mmel
	 9PKc3mHpoGK09ytLp3woFZxhUxNEAneWRItwPd+Ga9qWvQx5EqmiZ6gB9BhDnsqxRQbES
	 gLsljsP+ISbd4lobkE4VdU06Pak4Z8cOPLh6t21UOIO7bnkR2GZbTBlZWF5MauY8GfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzA0jTQH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50C4606A6AB;
	Mon, 14 Dec 2026 11:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzA0jTQH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797246864;
	b=Z7suPuCAri/olBRW89vwl1um7uZoMvtmOVvQHdC4SkTN2/BbQFFmRNt5nlSz2SwvmBOE
	 3uPzqQRqRqBU32bCc3EcdyvniR3c4ast1qMvjplG+SuXEYBvOg+jqixLfEhu9mNLPAMXD
	 j9F0ZeS+Xd4OeVENnJjs2pEI5Nyac8qq+9hY3QfrDbV2tQRpjQAyoAfjaTw7mskx6ITM0
	 LhBC1ivdKaot2UJPcw+iPrTcz7STRmWquAdC37vdy3gLTNjOJ1ng2pbif37hUCoDn3eaI
	 2mvxOSakbd1tuxP2+m/wagh7tXAOAVtV6MRZPK1Tq4pulQnhwA4cOQniyIvlgZOGTEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246864;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K6C2f08UMmwPU5NG+od+R/fEWPS2NGgM4OiyGaak69E=;
	b=qo2V2nPoLCiNQomPhA1MIaj02EOZZSEZ1ceJEyxWJwBDUNZA9BtkKFFMyBv94gcoD3JD
	 jpiC3YQc1EukDWjW9aemqjQ/uocaIhzD3UMbTfN/jRmKLvCKCZiQAoLC7dnJuZo0KnJoS
	 eTFWHq7kNt8J/j9lBRmLTbeLzdGvR/j1ROSw24epTCxBuFgbGposPsrdKB1CJtZs5EU2g
	 HQ2z54dDnFMp4wp1gytjvQNGSM3PhZIHNdiItouHKfFq0KklTPw1jGyAo+8gHrRW95W3+
	 4IZF/fn2uek7/BD4ngRaCBoWut8OUHsq9NQ4NlBbZYIoaw11ABwoxJ4NQ84+0xI7PlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1E661F01563;
	Mon, 14 Dec 2026 11:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246864;
	bh=K6C2f08UMmwPU5NG+od+R/fEWPS2NGgM4OiyGaak69E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VzA0jTQH7L3/OthU+xhg3tul4qJaWwMChRneJnC+e6Y7vGrAP4isghs1YcD3MNGt4
	 syrs7KYv940SB6CMTZ1/781ivK1jYrRfkh/bJOJSMx+JyyhrLYVBArILBsCKC3BZyW
	 6ZIKBkAQ1uLtqDEUG86EHAJ6Tus5thRxYdforJVASXIS+5bh4jo58P62AsDedcwakg
	 hfmZ4wcXyB7y90tJu1G/PGq5ZIdE0OXRg1frsSxRQx7A5Ug6O/qkQjDyWAD1taLmuD
	 QvoBkd1G05lThkgdHM/nQAlSMdIGFcYdhoRaVkbcY05CGW5FO7mz/HTcoP+LCqAQvA
	 yhulhjveyd5SQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F5C653B16;
	Mon, 14 Dec 2026 11:14:23 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 12:14:12 +0100
Subject: [PATCH] cachefiles: only clear the partial tail block when
 collecting a write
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
Message-Id: <20261214-cachefiles-collect-tail-pad-v1-1-5e80812f4af0@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QrCMAyF4VcZuV6grUXFVxEvujS6SNlGsw1h7
 N2N7vKHc74NlKuwwq3ZoPIqKuNg4dsGqE/Di1GyNQQXzj74iJSo56cUVqSxFKYZ5yQFp5SRYu5
 ccNeTixcwYaq2/Pz1++NoXbq3fX4k7PsXmZIDqn8AAAA=
X-Change-ID: 20261214-cachefiles-collect-tail-pad-c4db02083047
To: David Howells <dhowells@redhat.com>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Paulo Alcantara <pc@manguebit.org>
Cc: netfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797246858; l=4432;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=nVkSK9HREA5im37s4JUR8OOfFTd4Vbaee5Y20nyxlKs=;
 b=Pto/cEaGPBJXue07oeRCWzNMDMK/JdplD9T62DAF8s1NaHDsz64GlHmTmxdTJ31orK8mKxw62
 bku8N8HfpZfCnSY3D4PdpsW/Fe0ov7uW0G6B8iZpFwcbNuaDtHEEDHr
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When a write to the cache is collected and it does not continue from the
current end of the backing file, cachefiles_collect_write() zeroes the
range from the object size to the size of the backing file.  That range
is assumed to be the padding of the block holding the EOF.

But the backing file size is sampled when the cache operation begins and
the object size only grows when a write is collected, so the range also
covers data that another write to the same cache object has stored and
not collected yet.  With CephFS and fscache, a single read() of a file
larger than 64MiB is split into two readahead requests, each with its own
copy-to-cache request.  The small one for the tail finishes first, finds
object_size == 0 and the backing file already 32MiB long, and zeroes the
data the large one has just written:

  cachefiles_coherency: o=00000002 --- gap  B=33dc oz=0 c=3 ...
  cachefiles_trunc: o=00000002 B=33dc CLRPAD l=0->2000000

Every later read of that range from the cache returns zeros.

Only clear up to the end of the block that holds the EOF.

Tested on CephFS (kernel client, vstart cluster with 3 OSDs, fsc mount,
default rsize/rasize, 7.4.0-rc2 with ceph-client testing 27102e1331bc).
Each file is written, the page cache is dropped, the file is read with
one read() to fill the cache, the page cache is dropped again and the
file is read back from the cache and compared; 3 runs per side:

  file size       without this patch      with this patch
  16MiB+5         3/3 OK                  3/3 OK
  32MiB           3/3 OK                  3/3 OK
  64MiB           3/3 OK                  3/3 OK
  64MiB+4097      3/3 BAD                 3/3 OK
  CLRPAD trace    l=0->3d00000, 0->3400000 (x2)   none

BAD: tens of MiB of zeros from offset 0 when read back from the cache.

Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map for most use cases")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Since c990057233d1, cachefiles_collect_write() clears the range from
object_size to the backing file size it sampled at the start of the
operation.  When two copy-to-cache requests write to one object at the
same time, that range can hold data the other request has written and
not collected yet, and it is cleared.  With CephFS and fscache, every
read() of a file larger than 64MiB in one call leaves tens of MiB of
zeros in the cache.

Found while testing David's bvecq series on CephFS, but it reproduces
the same way without that series (7.4.0-rc2, ceph-client testing).  The
patch applies to vfs-7.5.netfs as well.
---
 fs/cachefiles/io.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/cachefiles/io.c b/fs/cachefiles/io.c
index d05059822288..e1d0f38f1c18 100644
--- a/fs/cachefiles/io.c
+++ b/fs/cachefiles/io.c
@@ -649,6 +649,7 @@ static void cachefiles_collect_write(struct netfs_io_request *wreq,
 	uoff_t new_size;
 	uoff_t data_to = object->object_size;
 	uoff_t end = start + len;
+	uoff_t pad_end;
 	int ret;
 
 	if (!file)
@@ -767,14 +768,21 @@ static void cachefiles_collect_write(struct netfs_io_request *wreq,
 clear_gap:
 	/* We need to clear any partial padding that got jumped over.  It
 	 * *should* be all zeros, but shared-writable mmap exists...
+	 *
+	 * The padding is only the rest of the block that holds the EOF.
+	 * The backing file may be larger than that if another write to the
+	 * cache (such as a concurrent copy-to-cache from a second readahead
+	 * request) has written data beyond object_size and not been collected
+	 * yet: that data must not be cleared.
 	 */
-	if (old_size > data_to) {
-		trace_cachefiles_trunc(object, inode, data_to, old_size,
+	pad_end = umin(old_size, round_up(data_to, cache->bsize));
+	if (pad_end > data_to) {
+		trace_cachefiles_trunc(object, inode, data_to, pad_end,
 				       cachefiles_trunc_clear_padding);
 		ret = cachefiles_inject_write_error();
 		if (ret == 0)
 			ret = vfs_fallocate(file, FALLOC_FL_ZERO_RANGE,
-					    data_to, old_size - data_to);
+					    data_to, pad_end - data_to);
 		if (ret < 0) {
 			trace_cachefiles_io_error(object, inode, ret,
 						  cachefiles_trace_fallocate_error);

---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261214-cachefiles-collect-tail-pad-c4db02083047

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


