Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819432;
	b=o/A+K1U8UFKrD2VemecJNr0a1unKVQq9JJUdkJ7OIjHkbZdcRGaPxTxsml4/xogE/YmG
	 P60QRvYpDInSHWl2Ft6BUm11zxq+QkH4s9qlBVw6TvxB9ferKvQIpe9D3eqYYgncHPZ1A
	 V4taE5sFi5pErCUYFJes/PY0EEzeUwAb77Qco6OjImTia4Qg3czROfGkUieHRhDOvK0q3
	 h2ktGUnUWI299D5m/y+SW9boE9RzfEAD2Wdaw4EVpNfm+RadJjN61pRYHFzPRnmJHdV9t
	 JEb2moenwBEEpNLtcU8fLwCZT8LXmjm1CgtYE1hD+3xYfnSqcm40/5FngKrPsE6Fcow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819432;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=AJTCxjqEaV/4OUuzas81KXFx6ppCDx6UiWsVFuRFDY22DXsbyUSNzssJAuk8euT9VaDq
	 V5PJrYpCF3N6SxIqA3cJfOSYS+gqeawPAvLv4H/lWZsvMmSVYoTPfh9QKX509f0LcJ8T9
	 3w0jh/lsAwKyUlelo8BfHWE5nXR8/K2v1lnlR7QDyXzHW45WXaD+voFv4vBS5LCxGIYl7
	 iq9yrY6EWi9tisLvxITF7qb+Ka77sDuQTWLQZsQqnj3F1AQ5kW4ofZAuRrwD3/+IUgaf4
	 y0gePIdxwl9bfqhjLv+uuamzBt8Cwyrf7TMgjbq6mf/Vmc3JLO8rp5AKjXSF0RSfnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YYP6Q8Ur;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YYP6Q8Ur;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B277C606A33B;
	Wed,  9 Dec 2026 12:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B277C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YYP6Q8Ur;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YYP6Q8Ur
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B21971FB30;
	Wed,  9 Dec 2026 12:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796819429; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=lIJ54+UttYmwNsC4RQM6jvD+bLifaLNUfGgRxwD4AE6mpiJWZwoTJv5UhbjCGjIsLCSiUr
	CAZ4VgbcoLpelidw4VZ+XQ457IIBLVHCZKAthiG7DBIeg7ncU0lXJgjB4uHT+6bWK71/Mr
	7zOqXUbcfld6PfZ7miR2qv1ZNbreD5w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796819429;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=YYP6Q8Ur7SEdcS6YHp9IEygM/LXxnvO2YhVxrMyRy4uYbKwf/NGkV9tMj0L9WhC4JLSA1M
	YEuMHVUC7PpwxFAA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=YYP6Q8Ur
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796819429; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=lIJ54+UttYmwNsC4RQM6jvD+bLifaLNUfGgRxwD4AE6mpiJWZwoTJv5UhbjCGjIsLCSiUr
	CAZ4VgbcoLpelidw4VZ+XQ457IIBLVHCZKAthiG7DBIeg7ncU0lXJgjB4uHT+6bWK71/Mr
	7zOqXUbcfld6PfZ7miR2qv1ZNbreD5w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796819429;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=YYP6Q8Ur7SEdcS6YHp9IEygM/LXxnvO2YhVxrMyRy4uYbKwf/NGkV9tMj0L9WhC4JLSA1M
	YEuMHVUC7PpwxFAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 82633134AB;
	Wed,  9 Dec 2026 12:30:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Jv+OF+VJGWuLPwAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 09 Dec 2026 12:30:29 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0C306C9FC7; Wed, 09 Dec 2026 13:30:29 +0100 (CET)
Date: Wed, 9 Dec 2026 13:30:29 +0100
From: Jan Kara <jack@suse.cz>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Andrew Morton <akpm@linux-foundation.org>, "Darrick J. Wong" <djwong@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Dev Jain <dev.jain@arm.com>, exfat@lists.linux.dev, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
Message-ID: <hrlwfc7xb57agn4nzeu3vvfyvl645kcs24qtjhbpggb3p2hlcx@tdsybpbhiyzd>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[22];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,suse.com:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: B21971FB30

On Tue 08-12-26 10:13:18, David Hildenbrand (Arm) wrote:
> When growing a file (extending i_size), pagecache_isize_extended()
> write-protects the folio whose page the old i_size straddles, so the next
> write access through a shared mapping will properly trigger
> ->page_mkwrite().
> 
> This is required for the filesystem to prepare blocks beyond the old i_size
> before user space can write to these blocks.
> 
> As soon as the folio is dirty, we assume that the entire folio was
> prepared and can be mapped writable without going through
> ->page_mkwrite().
> 
> However, pagecache_isize_extended() was never updated to handle large
> folios: it only looks at a single page straddling the old i_size, and does
> nothing if the block size is at least PAGE_SIZE. With large folios, a
> single folio can span multiple blocks beyond the old i_size, and we miss
> these cases.
> 
> Consequently, we can end up with writable PTEs mapping pages of a large
> folio beyond the old i_size, without ->page_mkwrite() having prepared
> the corresponding blocks. Stores to these pages don't trigger a fault,
> the blocks remain holes, and writeback cleans the folio without writing
> the data, resulting in data loss.
> 
> Two examples where that can happen:
> 
> (1) finish_fault() maps the whole large folio writable after
>     ->page_mkwrite() prepared the folio only up to the i_size it
>     observed, but i_size got extended in the meantime. See
>     set_pte_range(). For PMD-sized folios, finish_fault() maps the
>     folio through do_set_pmd() even before commit 19773df031bc
>     ("mm/fault: try to map the entire file folio in finish_fault()").
> 
> (2) change_pte_range() batches PTEs of a large folio when restoring
>     write permissions, and can_change_shared_pte_writable() considers
>     all of them writable if one of them is dirty; but the other PTEs
>     might map pages beyond the old i_size that were mapped read-only
>     after i_size got extended.
> 
> Reproduced (1) with ext4 by racing the first write fault in such a folio
> with a write() beyond the folio that extends the file: after fsync(), the
> blocks beyond the old i_size remain holes, although the mapping was used
> to write to them.
> 
> Reproduced (2) with XFS with 4 KiB blocks: write 64 KiB to a file to
> get a 64 KiB folio, truncate the file to 8 KiB while holding a folio
> reference so the folio is not split, write to the first page through a
> shared mapping, extend the file to 64 KiB, read from the sixth page, and
> mprotect() the mapping read-only and back to writable. Writing to the
> sixth page then does not trigger a fault, and the data is lost after
> writeback. With CONFIG_MEM_SOFT_DIRTY the soft-dirty bits must be cleared
> (e.g., through /proc/self/clear_refs) before mprotect(), as PTEs with
> different soft-dirty bits are not batched.
> 
> Let's fix it by write-protecting the folio straddling the old i_size
> whenever it extends beyond the first block boundary after the old
> i_size, independent of the block size.
> 
> Use the maximum folio order of the mapping to avoid the folio lookup if
> no folio can extend beyond the first block boundary after the old i_size.
> In particular, using this, nothing changes for mappings that don't support
> large folios.
> 
> While at it, update the comments in netfs and exfat that refer to the
> old behavior. Note that netfs_clear_stale_isize() already handles large
> folios correctly, and exfat does not support large folios yet.
> 
> This has low urgency, as it is harder to trigger. Still CC stable, as we
> can lose data.
> 
> Fixes: 6795801366da ("xfs: Support large folios")
> Fixes: 19773df031bc ("mm/fault: try to map the entire file folio in finish_fault()")
> Fixes: cac1db8c3aad ("mm: optimize mprotect() by PTE batching")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Good catch and overall this looks OK to me except for one thing:

> -	folio = filemap_lock_folio(inode->i_mapping, from / PAGE_SIZE);
> -	/* Folio not cached? Nothing to do */
> +	/*
> +	 * Look up the folio containing the last byte of the old i_size.
> +	 * Nothing to do if there is no such folio.
> +	 */
> +	folio = filemap_lock_folio(inode->i_mapping, (from - 1) / PAGE_SIZE);
>  	if (IS_ERR(folio))
>  		return;

Why have you changed the lookup from 'from' to 'from - 1'? If the old
i_size happened to be rounded at the folio boundary, we really want to look
at folio at index from / PAGE_SIZE. Plus in this case we don't really need
to zero anything which I don't think your conditions now detect (previous
this was handled by "bail if !(rounded_from & (PAGE_SIZE - 1))".

								Honza

> +
> +	/* Nothing to do if the folio does not extend beyond that boundary. */
> +	if (folio_next_pos(folio) <= rounded_from)
> +		goto unlock;
> +
>  	/*
>  	 * See folio_clear_dirty_for_io() for details why folio_mark_dirty()
>  	 * is needed.
> @@ -931,7 +948,7 @@ void pagecache_isize_extended(struct inode *inode, loff_t from, loff_t to)
>  		end = min_t(loff_t, to - folio_pos(folio), folio_size(folio));
>  		folio_zero_segment(folio, offset, end);
>  	}
> -
> +unlock:
>  	folio_unlock(folio);
>  	folio_put(folio);
>  }
> 
> ---
> base-commit: f29bc496032191a1ba7a827124014d40ec2eb8bc
> change-id: 20261207-isize_extended-99b125cd577c
> 
> Best regards,
> --  
> David Hildenbrand (Arm) <david@kernel.org>
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
