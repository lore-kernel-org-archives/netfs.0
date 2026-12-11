Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004074;
	b=zoRuphTgHjWpZ2aygqi7cFNVSnNfKj0IYdEkqk6o2ckDekf/GRfv9uTADiHByi1eeacv
	 61TiwIZTvGECdFgnGJcf/wmCgm2R2UKGjpQtOVi3Jl+am8chLsSvs248iuSNb2bIuDxZD
	 TOqYazt0gcFjDTjwfLlup/2Fx/oVZ2pySgevxEHnF8RSGS5t9UQKfJWnmy59CjyTEovT6
	 n7SaC5XJj8fLhMmh0opum+LYiH4D4KroA1QghWKXI9cUkI5+Bn8GQsoQ8GWYxFLcWRRYL
	 1zeLNxjlNbG5PiFlrnHPLFfKDsWGhWNGC/phjz08qRS0FWGAZcavYfvaY8M8phcP+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004074;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=fMmKQYweqcKtb0zSRzOW0SrdkcTdQ7QL63RVIVPkJEU=;
	b=HBUBW3x0FUUtn/Dg3o1iK9cfPTUOX4BQzM657V4buqrytIljG+OhK4xwbx59aewKsCdl
	 NbubF5bWlVGC8JwCkIOkghOCLjei6uBv6IZJQ3DPTvT8hjzspfwMWEaFtBLIHxtCSxmrD
	 mDz//KfVuc3vVd7jSjOuAguG4sCQqWcZIV3EhjOgpqZCPWHLVl2rahnOf85uzinBuu/Rc
	 HanzgBMGPboV641dJpQhdyr8rsGPiw5jkHJCqAu1/pHPc0043L4MkF9lDbNPSK+8SmjBL
	 qqSI+/XEMWn6hYhZ2eAoHnI53VB0+RGAhl9gk6UiGf/sCjNZTzC8jHu4tlVcDrpJgFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bggte5La;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55148606A33B;
	Fri, 11 Dec 2026 15:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55148606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bggte5La
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fMmKQYweqcKtb0zSRzOW0SrdkcTdQ7QL63RVIVPkJEU=; b=Bggte5La5MzTvP/Gl5+1zDNjsN
	N02n8Y37WnD4plB0agt2SP8a7qySxaBhz++H/9uxZy/gE3UqSXSkmkGdd5dTnRJlcE8ArxBXBCLC6
	6inwXqWyV8NEuNKgROEaBLO9eAV8676tU0jcuAOp+xu66ox3SyAQ3Xydy9dqWxojxeRsGNtC3OJ0D
	DYgA4JQODJs9dgLrxM9+fF5tSfP+WvqzE3vqCGZra0f8OQodLkPPObqh1CV7VIdfs4Ct2usmkW4Df
	fDs4D0sAiVbdYOhXpORgT6bqZRFkAnTLEsGXjHkKwhKZQpYMOQPgchKD1NVykf+g2KnU9v48aAeR4
	GGEYmHsQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2qa-00000001Dc7-2WGF;
	Fri, 11 Dec 2026 15:47:48 +0000
Date: Fri, 11 Dec 2026 07:47:48 -0800
From: Christoph Hellwig <hch@infradead.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
	exfat@lists.linux.dev, netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
Message-ID: <axwbJJ_LoWXBUe5O@infradead.org>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 08, 2026 at 10:13:18AM +0100, David Hildenbrand (Arm) wrote:
> 
> However, pagecache_isize_extended() was never updated to handle large
> folios: it only looks at a single page straddling the old i_size, and does
> nothing if the block size is at least PAGE_SIZE. With large folios, a
> single folio can span multiple blocks beyond the old i_size, and we miss
> these cases.

Urgg.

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

Can you wire up your reproducers in xfstests, please?  This is really
core fs functionality that needs proper coverage.

> There were recently some discussions about page_mkwrite(), and I don't
> know what the long-term plan for dirty folios vs. page_mkwrite() are.
> 
> So if this goes into the wring direction, it would likely be best if

s/wring/wrong?

