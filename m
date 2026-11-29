Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936858;
	b=JhGtjiqcnygMGAMru1s3FJxtRRFU04+nBWw4t1DKaQIif2gGZQ5yxK2E2ssQw5CjvXM3
	 rZAyM/qFcuoJwgCD7rRsa8R1Hyocfhq26PHKcraJEO0//g/etnbcIHhIw//r0wnsoM+Nk
	 VTKiihqEi3AvN3JHUl+AHDJ+814LdDQcW9+fn/XiL8ubyXgpzv5Pj9rPTdYsGRrwbR1Td
	 tlZSPbu8N/ii9xna2MA51kBvH3CMHpkETKUDY0inqVMO7iCkn8mfsJ8Kpl+Z2aBEIie2K
	 F2I9VHB7Ne7TWIzXgZVZ8wHQrxpMa46v7Mr3G4u1AwFua+g3z/iqQ5v+iLseqVR3cMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936858;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mBQh+e1bwU0w0SpOEQ92eksAZ4nIhfqFIEMqWO2haU8=;
	b=S+XHXFC8c+Lw7CXfc78ZyJ+iGwM6KlxBCl/NFCYhWPFdxdM+cHWoD0nhHhogVDO8LxXe
	 bevQodCpRguHKYao0TP3Rs0scYJBF1hrc5CzfCmW3ipaphKRlpd8Z2Jo39Bw8AYKUnwLZ
	 J8Ae6TNTvEtGCYu1lu/Q7R6XT56TiglNDjqwAWGJDCGEQ54syeUo4ovyogO8Yv8J5UmOq
	 Wj5PD0R8hOpRfTD5SW+hbY/982eF1zSoWVXbRZjGmx2E7bn1WXWuAivU7GrR909UTYTDb
	 fV+MTwa9FdtdgH+bdBARAh9YweEaHUAs7x7CNw4pau17vJQ7ysZFZDt5vE5srFbXIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="tC7axsF/";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31523606A31C;
	Sun, 29 Nov 2026 07:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31523606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tC7axsF/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=mBQh+e1bwU0w0SpOEQ92eksAZ4nIhfqFIEMqWO2haU8=; b=tC7axsF/9SK/Ie1yj4gRx90MP6
	Y1xHSeJ0YZM5JW8cCuLw5DyA+3Sp7+sEtasGkgaNumRP9HpDjwOozL/vUUppquUMzpHM/iU1emDnr
	FTzqAWztdzzYlnonAtUpeRQeg3fnG323C2inBnGCDQAdtVHSOPnIzbYsQUwW/KXl5XqwhTbIdHJc1
	jZqsm0wUFqFHDxWqoUPQXY5tHj2P+oxVfQSKonuitT94tW0kTpnRIs+bQX7dR6RS6jqFaAGmBps3g
	SsuWAfxHbc/cXIiC6dx65fHsLWghCMEz6uABKiUuxl1cTAgn1NcKQMv5ZaHA4OiQJ9c7vP4GnhcjI
	PpWDrY1A==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZDO-00000001eKu-2KI5;
	Sun, 29 Nov 2026 07:20:50 +0000
Message-ID: <9c23d5cc-b306-4233-b03a-839daab3b1ae@infradead.org>
Date: Sat, 28 Nov 2026 23:20:49 -0800
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cachefiles: drop the remaining histogram documentation
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>
Cc: Jonathan Corbet <corbet@lwn.net>, netfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261129014113.57320-1-ndokutovich@gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261129014113.57320-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/28/26 5:41 PM, Nikolai Dokutovich wrote:
> CONFIG_CACHEFILES_HISTOGRAM and /proc/fs/cachefiles/histogram were
> removed together with the histogram code, but the document still
> describes both in a "Statistical Information" section and lists that
> section in its contents.
> 
> Fixes: 6ae9bd8bb037 ("fscache, cachefiles: Remove the histogram stuff")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

LGTM. Thanks.

Acked-by: Randy Dunlap <rdunlap@infradead.org>

> ---
>  .../filesystems/caching/cachefiles.rst        | 36 -------------------
>  1 file changed, 36 deletions(-)
> 
> diff --git a/Documentation/filesystems/caching/cachefiles.rst b/Documentation/filesystems/caching/cachefiles.rst
> index adfb7d079027..8c3c84350a16 100644
> --- a/Documentation/filesystems/caching/cachefiles.rst
> +++ b/Documentation/filesystems/caching/cachefiles.rst
> @@ -24,8 +24,6 @@ Cache on Already Mounted Filesystem
>  
>   (*) A note on security.
>  
> - (*) Statistical information.
> -
>   (*) Debugging.
>  
>  
> @@ -423,40 +421,6 @@ for CacheFiles to run in a context of a specific security label, or to create
>  files and directories with another security label.
>  
>  
> -Statistical Information
> -=======================
> -
> -If FS-Cache is compiled with the following option enabled::
> -
> -	CONFIG_CACHEFILES_HISTOGRAM=y
> -
> -then it will gather certain statistics and display them through a proc file.
> -
> - /proc/fs/cachefiles/histogram
> -
> -     ::
> -
> -	cat /proc/fs/cachefiles/histogram
> -	JIFS  SECS  LOOKUPS   MKDIRS    CREATES
> -	===== ===== ========= ========= =========
> -
> -     This shows the breakdown of the number of times each amount of time
> -     between 0 jiffies and HZ-1 jiffies a variety of tasks took to run.  The
> -     columns are as follows:
> -
> -	=======		=======================================================
> -	COLUMN		TIME MEASUREMENT
> -	=======		=======================================================
> -	LOOKUPS		Length of time to perform a lookup on the backing fs
> -	MKDIRS		Length of time to perform a mkdir on the backing fs
> -	CREATES		Length of time to perform a create on the backing fs
> -	=======		=======================================================
> -
> -     Each row shows the number of events that took a particular range of times.
> -     Each step is 1 jiffy in size.  The JIFS column indicates the particular
> -     jiffy range covered, and the SECS field the equivalent number of seconds.
> -
> -
>  Debugging
>  =========
>  

-- 
~Randy
