Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721213;
	b=ARH4OBC/llp4teGZwRQ4XQU2ETEUzHSWeV0KKml8YSzvxsSqEXTAcTlwrzQdnIkBbX9M
	 7vmW5tQdBq3++VXlt1tuWKbJv3Q1vnOPqM5MqJw+dIhnMdCmWecnM4UwyyhkHROFnOxDr
	 9NPly1a/j3hBcAtrUjF+hj+tXIxZPDnE9mIwLJnLhnb+G4mahYpYodIxMc682Gr3OJRI6
	 R8P9/7O0rSxWfyTCvG22lONjXQ0EtB38LAs1sv74IjDk0zzzlWaVnucR/3VgHZh+LZI6n
	 XBiH8K9MeY2UrD0ph4mq8FfF2EtFBGXCVXC6ex3u9QkIPjC+VvXRFbTQjHW27LqZAVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721213;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6DmVl2GZaAY1RC5sWowHRZksaxQ4wfNmhGvccOh0vfo=;
	b=lUB5/RUnG0ACS4gW0EaOuKj0PJ3XMINQENGas7GBe0GwD5fZ7TpJmniCCHG41mrN2JcH
	 5/3YPBvaOzzYB3RpNexx74nEXIf5xK5ly59jxJ80vRem5YwLVgXEa7QfFOiueRE8+cfxv
	 dbeAGkyKC/6JAfeoPWlaXE7CdbqNMGqiN2JVIHAMySdja3PWWaozEtog+9DWtdmkZf0nJ
	 JEfaudHP8CTF/87qzeMmCulhyQAFzTUQUfh3/F5kAryVDNq/ew6kAjW+/xTPeOaqTfZKR
	 LlsiKhKA7X+UvJSLXs/Nx/KA2dQj2rqMXaR7d/1rP/ZPa8vxBup70tvEkZlQLTBsEUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctrHgrXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F18606A684;
	Tue,  8 Dec 2026 09:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctrHgrXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96591F00A07;
	Tue,  8 Dec 2026 09:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721213;
	bh=6DmVl2GZaAY1RC5sWowHRZksaxQ4wfNmhGvccOh0vfo=;
	h=From:Date:Subject:To:Cc;
	b=ctrHgrXYrA1sZZX7SRwQPUvFlNeXGas5CPz7jms3Ms+m+EgXtIjk9KPlX8Df9ejgm
	 E7hp922cJkxLxHmgYpNg57Yxx+8dCzQki/WghT1hZ9feZUvkuNxIqyXd3JvRMpc7xD
	 ri8ZoeALPz55g+lvZG+0AkCT/MJhSwa0DsglYcLWdGGm4h2ZTDArhAkUdnyH6m2YoT
	 i9T2Xs0qlkR3U9p3efBvYE4JduPTZAwSEw0H4DQn5479JpsXWwo6Tb9eHfuCk4mU2/
	 oNj5b13F4S9U4TyUHvRxbkAUaejFlXFF1sZpq6V+/y7dU5FF3ug9MGch8NjW36onr1
	 Cqu+VVFf8myLg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 10:13:18 +0100
Subject: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMsQrCMBQF0F8Jd26gCdTQrIIf4FpEbHLV5xAlr
 0qx9N9FXc9wFiirUBHNgsqXqNwLonGNQbqeyoVWMqKBb/3G+TZYUXnzyHliycy270fnu5S7EBI
 ag0flWeZfOGC/2+LwR32ON6bpW2FdP6RH9HZ3AAAA
X-Change-ID: 20261207-isize_extended-99b125cd577c
To: Namjae Jeon <linkinjeon@kernel.org>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Dev Jain <dev.jain@arm.com>
Cc: exfat@lists.linux.dev, netfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9034; i=david@kernel.org;
 h=from:subject:message-id; bh=xdDzNSEc0pHeAMKcUbjNELH1v8aX9MUNg+VPMrZQj3o=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLLFTxnwRX0pzu4v57K6xG2mmnnonnDRk+m7GD6/u2Lxe
 cMr8WtOHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEwkWpyRYfGlqNeLv7r8frfi
 1Yz7ckkbyr0eN1qLH51oH/0pdI/V9quMDH/PttQLbe7/a9O5tZdTJ7DwdLm94/e9zSzCxhFWRie
 zeQE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When growing a file (extending i_size), pagecache_isize_extended()
write-protects the folio whose page the old i_size straddles, so the next
write access through a shared mapping will properly trigger
->page_mkwrite().

This is required for the filesystem to prepare blocks beyond the old i_size
before user space can write to these blocks.

As soon as the folio is dirty, we assume that the entire folio was
prepared and can be mapped writable without going through
->page_mkwrite().

However, pagecache_isize_extended() was never updated to handle large
folios: it only looks at a single page straddling the old i_size, and does
nothing if the block size is at least PAGE_SIZE. With large folios, a
single folio can span multiple blocks beyond the old i_size, and we miss
these cases.

Consequently, we can end up with writable PTEs mapping pages of a large
folio beyond the old i_size, without ->page_mkwrite() having prepared
the corresponding blocks. Stores to these pages don't trigger a fault,
the blocks remain holes, and writeback cleans the folio without writing
the data, resulting in data loss.

Two examples where that can happen:

(1) finish_fault() maps the whole large folio writable after
    ->page_mkwrite() prepared the folio only up to the i_size it
    observed, but i_size got extended in the meantime. See
    set_pte_range(). For PMD-sized folios, finish_fault() maps the
    folio through do_set_pmd() even before commit 19773df031bc
    ("mm/fault: try to map the entire file folio in finish_fault()").

(2) change_pte_range() batches PTEs of a large folio when restoring
    write permissions, and can_change_shared_pte_writable() considers
    all of them writable if one of them is dirty; but the other PTEs
    might map pages beyond the old i_size that were mapped read-only
    after i_size got extended.

Reproduced (1) with ext4 by racing the first write fault in such a folio
with a write() beyond the folio that extends the file: after fsync(), the
blocks beyond the old i_size remain holes, although the mapping was used
to write to them.

Reproduced (2) with XFS with 4 KiB blocks: write 64 KiB to a file to
get a 64 KiB folio, truncate the file to 8 KiB while holding a folio
reference so the folio is not split, write to the first page through a
shared mapping, extend the file to 64 KiB, read from the sixth page, and
mprotect() the mapping read-only and back to writable. Writing to the
sixth page then does not trigger a fault, and the data is lost after
writeback. With CONFIG_MEM_SOFT_DIRTY the soft-dirty bits must be cleared
(e.g., through /proc/self/clear_refs) before mprotect(), as PTEs with
different soft-dirty bits are not batched.

Let's fix it by write-protecting the folio straddling the old i_size
whenever it extends beyond the first block boundary after the old
i_size, independent of the block size.

Use the maximum folio order of the mapping to avoid the folio lookup if
no folio can extend beyond the first block boundary after the old i_size.
In particular, using this, nothing changes for mappings that don't support
large folios.

While at it, update the comments in netfs and exfat that refer to the
old behavior. Note that netfs_clear_stale_isize() already handles large
folios correctly, and exfat does not support large folios yet.

This has low urgency, as it is harder to trigger. Still CC stable, as we
can lose data.

Fixes: 6795801366da ("xfs: Support large folios")
Fixes: 19773df031bc ("mm/fault: try to map the entire file folio in finish_fault()")
Fixes: cac1db8c3aad ("mm: optimize mprotect() by PTE batching")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
There were recently some discussions about page_mkwrite(), and I don't
know what the long-term plan for dirty folios vs. page_mkwrite() are.

So if this goes into the wring direction, it would likely be best if
pagecache maintainers could take over.
---
 fs/exfat/file.c |  5 +++--
 fs/netfs/misc.c | 10 +++++-----
 mm/truncate.c   | 37 +++++++++++++++++++++++++++----------
 3 files changed, 35 insertions(+), 17 deletions(-)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 435bbef288b83..292a8446e0f8b 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -26,8 +26,9 @@
 /*
  * Unlike pagecache_isize_extended(), this function updates i_size while
  * holding the straddling folio lock, and does not skip the straddling
- * folio when the filesystem block size is >= PAGE_SIZE or when 'from'
- * and 'to' fall within the same filesystem block.
+ * folio when it does not extend beyond the filesystem block containing
+ * the last byte of the old i_size, or when 'from' and 'to' fall within the
+ * same filesystem block.
  *
  * This ensures that the folio is marked RO and the post-EOF range is
  * zeroed before readers or writeback can observe the updated i_size.
diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
index 5465db834b949..6700d697ff44f 100644
--- a/fs/netfs/misc.c
+++ b/fs/netfs/misc.c
@@ -610,11 +610,11 @@ void netfs_wait_for_put_ra_refs(struct netfs_io_request *rreq)
  * and never dirties the folio, so it can't fool this check into skipping
  * the zeroing the way it could fool the @exclusive false clamp.
  *
- * pagecache_isize_extended() can't be reused here: it is keyed on a
- * sub-page block size (a no-op when the block size is >= PAGE_SIZE, as on
- * network filesystems), runs after i_size is updated, can't honour
- * @nowait, and doesn't wait for writeback.  Keep the two in sync if either
- * is changed.
+ * pagecache_isize_extended() can't be reused here: it is keyed on the
+ * block size (a no-op when no folio can extend beyond the block containing
+ * the last byte of the old i_size), runs after i_size is updated, can't
+ * honour @nowait, and doesn't wait for writeback.  Keep the two in sync if
+ * either is changed.
  *
  * Return: 0 on success, or -EAGAIN if @nowait is set and the folio is
  * mapped or under writeback and so can't be cleaned without blocking.
diff --git a/mm/truncate.c b/mm/truncate.c
index bd571a7f46a19..513e3059bf893 100644
--- a/mm/truncate.c
+++ b/mm/truncate.c
@@ -881,10 +881,10 @@ EXPORT_SYMBOL(truncate_setsize);
  * @to:		new inode size
  *
  * Handle extension of inode size either caused by extending truncate or
- * by write starting after current i_size.  We mark the page straddling
+ * by write starting after current i_size.  We mark the folio straddling
  * current i_size RO so that page_mkwrite() is called on the first
- * write access to the page.  The filesystem will update its per-block
- * information before user writes to the page via mmap after the i_size
+ * write access to the folio.  The filesystem will update its per-block
+ * information before user writes to the folio via mmap after the i_size
  * has been changed.
  *
  * The function must be called after i_size is updated so that page fault
@@ -896,22 +896,39 @@ EXPORT_SYMBOL(truncate_setsize);
 void pagecache_isize_extended(struct inode *inode, loff_t from, loff_t to)
 {
 	int bsize = i_blocksize(inode);
-	loff_t rounded_from;
+	loff_t rounded_from, max_folio_size;
 	struct folio *folio;
 
 	WARN_ON(to > inode->i_size);
 
-	if (from >= to || bsize >= PAGE_SIZE)
+	if (!from || from >= to)
 		return;
-	/* Page straddling @from will not have any hole block created? */
+
+	/* Nothing to do if we are staying within the same block. */
 	rounded_from = round_up(from, bsize);
-	if (to <= rounded_from || !(rounded_from & (PAGE_SIZE - 1)))
+	if (to <= rounded_from)
+		return;
+
+	/*
+	 * Nothing to do if no folio can extend beyond the first block boundary
+	 * after the old i_size.
+	 */
+	max_folio_size = PAGE_SIZE << mapping_max_folio_order(inode->i_mapping);
+	if (round_up(from, max_folio_size) <= rounded_from)
 		return;
 
-	folio = filemap_lock_folio(inode->i_mapping, from / PAGE_SIZE);
-	/* Folio not cached? Nothing to do */
+	/*
+	 * Look up the folio containing the last byte of the old i_size.
+	 * Nothing to do if there is no such folio.
+	 */
+	folio = filemap_lock_folio(inode->i_mapping, (from - 1) / PAGE_SIZE);
 	if (IS_ERR(folio))
 		return;
+
+	/* Nothing to do if the folio does not extend beyond that boundary. */
+	if (folio_next_pos(folio) <= rounded_from)
+		goto unlock;
+
 	/*
 	 * See folio_clear_dirty_for_io() for details why folio_mark_dirty()
 	 * is needed.
@@ -931,7 +948,7 @@ void pagecache_isize_extended(struct inode *inode, loff_t from, loff_t to)
 		end = min_t(loff_t, to - folio_pos(folio), folio_size(folio));
 		folio_zero_segment(folio, offset, end);
 	}
-
+unlock:
 	folio_unlock(folio);
 	folio_put(folio);
 }

---
base-commit: f29bc496032191a1ba7a827124014d40ec2eb8bc
change-id: 20261207-isize_extended-99b125cd577c

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>

