Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154907;
	b=KBQ+DeVeVVmqFxiU2EWFr2IkM1q/8pU9SdoPSvpHsSW0EX6gKywG0Mv/42wlnXEdrMwt
	 VJIlM7vHRocR9g7OyzZdjv+rJOrC+2T8JVbcwsd3ElTLc5dwS5lIWvMajYLwGRWAnjceD
	 RRwhknfWJiBajHOXO2QIBoOSe04pfbttCAzk9qyXOIuW3R3WgszFkVkVrYQlEeqiBrxpW
	 fmq/qZycoS7/fBgyXYcPCps99OMmTdXubSXLKgQDnTUBOkPPvbfFs61BVW5frTZzR4oLT
	 +3ZoaQWZ3MVuzuKH/aqmTae/nqh7WMMKnFzld1bUCaAMd6OPCJIS0eFAgtsoWlO5beA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
	b=L6MEWKd0a2QKw9n/Ez1Ch/0DUjQEAe2soe4XeEEfLssNwdwBoftNIGXlvyI3CIYlQN9W
	 HIX5jaQWZQ4usWwOcDP+6k4/+lY75ONa0VCOfuN/Oztz7ujpoRHy2vh6ag/N5UDcX3wi6
	 lcFrr2mGbz6wilqZaKxeK++/+w0zObPTutAdgB6vna4PPZfQzGWrq67Ma7KZBz6jZtsCI
	 cro+HdTDBtiAH+arYDoSFdQLvzX0JdAr5bp17OJyQkzys8lXziTR9k347JnxRzwVnWCEM
	 uqSV0gwq46v+hse+eE2anLVZG0OmAcREsxc4a7li3vyYn7XGlNRpQfP9n0gQ2BMKrSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V5iMUgG/";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F184606A320
	for <netfs@lists.linux.dev>; Tue,  1 Dec 2026 19:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F184606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5iMUgG/
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1656414f8f.1
        for <netfs@lists.linux.dev>; Tue, 01 Dec 2026 11:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154905; x=1796759705; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
        b=V5iMUgG/oLFI3ZT5xSpDTrgqmZChHi1vRM+ex5rDHxWxs7gqM54Ogmi4RHeNfwwcsQ
         iIwUyuMccuWWtgEsmido0qXBrzLN2mrRSI/Xvi3YbVMmD3YpU6MhknUrNX5qC00On9J5
         2MkpZ1eeRID8SqMOzoxsvA3fZQTnTIqJfAHu1tPKLkHjL3cycMmoWXO+XdKhZBOZ7h2m
         RXebjRtgD6wyyiJsUmk2QKXqyWu2rpoyl1H1aBe9G0G29q2C3iP62MBgwcChrCaU0BPc
         GO4uVZpF2OuiMWGuON2p534Oa1JqenJHZ+7UBO5N2FsMJhDS+Iadm6920m9jyKkl03Tf
         kz2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154905; x=1796759705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
        b=1CR/j6uDtu+Gv5dF0P+WFkFWC5BwHBwUICcF7iboKACwWIk7RrL2KOuHJ3BZyzg+OH
         1akzvge7nsw5bHtDRabPFs+tys1WtDvOkFDVSFRumgau6x1L3FZmXrhV5bRpt6JAEAbY
         WfsqJM7RdySB2tSZThJNqwiq7JjBUMoEc0SAA7HNA5RyyKlAUsWH0Yc6cwj6Ii2lljwi
         cClKopiquMbNoOy+zwnwYcXzAFStPJ+a6jHZC9iYFckfIOvjA/M/3cfz0DXm3bC2Fess
         oSdUDAfnSkZQuyyiHLsitLohaCHmboXhpoDnu77uMQdMpib4l6WVX487GHdYp6R58ihr
         +9mA==
X-Forwarded-Encrypted: i=1; AL+hErHeHtjJuhUr9V0o0XsLA/qSvXGd57GvY3fdtghARkNroZIDN63QJRVIg9wIS24fKB9/TeHQvA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+ZcFtVGIeQBTrl3nrVVcWQpYwgrJxRS+DEoaLGg1gVOs+f+A9C
	ELDdpJZO6OZ0c1UGW65osDggqXEbw9WeA+tcpE/gf18ChOkwBoPwQWrv
X-Gm-Gg: AZFdTZfE+3nHRCom9mSZsD0x9tAGjwbPDPT0H1pyzg1LLiCD7NW9A6WZckSOm0HAnfz
	HneUf7I4RBynj75KHQL/U/F6ItdZUu40DjwCbp++pqbQFi4rVcBXVdYxaiaYgm7CVmodZs5uliO
	Dgxoad3EsD6vRuZT8J3KxodeKlEO1n8LL4vftfiTQdeKI5jXluz6VPYPooAAMbhMyf2kTsqDjOU
	WZAg9QpwfLJ1tIJSMLcPaPPqu6BLJDjAbdzfKVXwXUrlRqmjNy/iInpExyoXwUKacuB85XNTBqt
	n7TeHwfASicclbPX3BzDYKEkha+mwan3ZB0byJpL0V7TxBW95gWiDZUU1ndRK+LKlOUnK5vFnBO
	8vLvwqR08Cb4YtN2HWkI8tB7EhU4JuUBWFVWg57lkbtlRGDZ7lg7nJUZ77u4ZHrGOdgSnRFXGnY
	Yyc6Jkq4E8gzRR7bwkmq7PaNK0AK45uLvPxBtFMKnO4Cx7VheBMLxv7fEeCFJ/VriSxScYP2BA6
	PR83uyaolMm3AfRkt3qW/yoZO/wZm9sXrCQkgT5amaOkSWMftp7U2t19EclkRASwv+LiPHK3ezt
	AnhlyGs823SnoDOl0o4Go8Qox3ypni03V6ncMGpppURQZEV3rFvjODZGpdn3/AfCFVeKqMBENax
	p6TsVPXaJ1puWMlGs5KqjLsLc4dUnUbFHepAa6LtRmc96HFGXUkyDbixNvarEGz+dwQTubiKK
X-Received: by 2002:a05:6000:4812:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4abb57f6e95mr72061446f8f.49.1796154905420;
        Tue, 01 Dec 2026 11:55:05 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.102.216.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm23815865f8f.53.2026.12.01.11.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:55:05 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: brauner@kernel.org
Cc: dhowells@redhat.com,
	drifabdelmalekmohamedsaid@gmail.com,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfs@lists.linux.dev
Subject: Re: cachefiles: cache objects get created on a frozen cache filesystem
Date: Tue,  1 Dec 2026 20:55:04 +0100
Message-ID: <20261201195504.11066-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gebinde-kurzreisen-machwerk-7c9ac263203c@brauner>
References: <20261201-gebinde-kurzreisen-machwerk-7c9ac263203c@brauner>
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

Hello, 

I sent a patch for freeze protection in cachefiles, here is the link:
https://lore.kernel.org/all/20261201194842.10572-1-drifabdelmalekmohamedsaid@gmail.com/

> Sounds fine. It's the same pattern as for ecryptfs and as the xattr
> helpers already do since 80887f316729: take mnt_want_write(cache->mnt)
> before the parent's inode lock and drop it after. The call sites I know
> of are:
>
> - kernel_tmpfile_open() in cachefiles_create_tmpfile()
> - vfs_mkdir() in cachefiles_get_directory()
> - vfs_rename() in cachefiles_bury_object()
> - vfs_unlink() in cachefiles_unlink()
> - vfs_link() in cachefiles_commit_tmpfile()
>
> Please double check that there aren't any others.

It's not entirely like that, because, as i specified in commit message
of the patch, some functions like cachefiles_bury_object and cachefiles_unlink
assume the inode lock is already taken, so freeze protection is added to their
callers.

Christian, you can also check the patch for ecryptfs fixes here:
https://lore.kernel.org/all/20261127195500.1414-1-drifabdelmalekmohamedsaid@gmail.com/

Cordially
