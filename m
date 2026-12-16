Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453514;
	b=YykNGZahwQSlEoZnB2FhR78wzsGi4qKBO1nOA3Dw+M6s8LBRDS89A2WhBbhZoxMZTCql
	 p1rf1DVPbfBPPgYqZygdBKHepYCX1BqMnWhOUAlwMVBkYujNg4+EFMYA1v4eMrZVL5WQv
	 dKmKpmVo5WwQpV+8yGtTlc9CeW5C3nM/jtLRVAO6tRf0hGtpk57k1QhVDEpv+8yDbxFDQ
	 jW8DbFYlzLB9Ugu3FG0B8WXAiGMrHBfoiwDzfv/nvNCl3aSeMp8dtzwqdPl/LsvG8cPGm
	 eQtXUOcz/dzrRZcnNSXCJIcDcQtrMWuCRJKZGQLSy6UmnaZ/xdqbx10urT5F/lonKww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
	b=EYgNh1dn9HCj/YNJyUvyZBAeVO0yOKcJoTq6pI30WySKKzIwaCv8RyM9s9/nAYUdvgas
	 +4aD/Hx2baZdD3UzbvkUPAejra6SlQF1ax5og2tyI3NVBOuOXue1UJmXNFNmZXq3YGRg0
	 qEH0lLvj+jNZWGDh0nx2lfpG8ewmsXITnvPSvCR19RVyk6dtyHNSMydDbvTd/GqUPZkyW
	 X0cMNyRtZnPGnqhsC3lMxyWlvhJis7BZSw8qrVVlivqXYWS6zJIyHqbvY/PEnLu6ePqTS
	 4xdnzuecCM7OFn41wp/VFesm4HXq3QnBm90OaATyPWsGxFeGXaKNi/ej89DrjkmSi/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XvPQ8o/L";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B6D606A6B2
	for <netfs@lists.linux.dev>; Wed, 16 Dec 2026 20:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B6D606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvPQ8o/L
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b2d14968c9so26594607b3.0
        for <netfs@lists.linux.dev>; Wed, 16 Dec 2026 12:38:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453510; cv=none;
        d=google.com; s=arc-20260327;
        b=CDQ6bXWRTnBsSBF2qGRXb/6X15W52T46Gpw/MO4hjPF0cP8Y2PHTEZ8YjjD9kIWsH0
         q3GQb7pyzYoZGWq0Zc0N43zXOC0zzz1eHL+dw10uEFue5e9dyM3UIz4GDs2EpHd8MbG1
         0pmpW2FQT1OSNJ7Gk+auMjo+s4TdEQzHLg/JAs4iWX8o7uabMfW/VLkMrmwirnvDl+PQ
         R2ps23G5E+Ibb5KeYUftfJO8hPjYRWWNwogFYjHT12Klei46HfnB/YKm4nDxapuI+i0G
         otgSt1G7EnRqX3So/wQYbSLXHOPSn0NfgQynbJGsqhrLZe+UrbwJsUW+3mBe4+oD/ap3
         teqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        fh=+yTvDDbn8IyCW0xRgf6uFreFZOyd9vtozhYOUI6p7J4=;
        b=BH6cCDH+06ZprjmGFFGJoppYm+LB1en6XA1Wu6tFw9zs5szciVa8mAQugFIEyrcPBL
         26n5z/ALm5WLhKD6h5QFsne7NtFuJz2M64mhIWFu0i62q9GHeZ3z+LBvuAGGNYWdzx7Q
         IoepnARVTfDH1/aoRHq7FeYF0o6apsklzhAbx/4r5es0ruxIAYi9Kzar3cd057LCO+rt
         hZmqcDnm9oP6wMBoG0SAgpQuVlRhSVvRmlDKy0FQcZegQM7B3afEyR1E0ViDLqQniDjK
         aoBt0+6NWztfEbFd5pYm30Scu15Axk48dpeXzZ9JxIxsDiGTvGbxs/LyQckZoVBFuSni
         +yPQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453510; x=1798058310; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        b=XvPQ8o/LAx2gtfISGr5CdO23SmtmlWq7nQc0cUcZPzrCHVp0id77lqW4a//oXzTzWl
         6RuDLrpr7uddNHv8kpbsqtDfXiP6ouV2TGJHZFjZgrA8Au1/ulVjvsHPCA8Uif7Kd5eT
         uxXigDvkHsWVl9mCZDMFnAVNq6b7LdoCKfPmAgwlPt9dwpG4BYEnxJ4vBlrV4n1N+0if
         2fJPQRUF78joS0dH7E6QaZi7JPCNYrjnIGIaZte9d6lI6tqHGXzZYDgMhR4lPvKsUExl
         7vV8zjyI2Erl4XSP/uY0v7VVnGOkwc4DlZF/4I7ogGA6JSu8NQpheHzzw9ABDKWzM+zQ
         gblw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453510; x=1798058310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        b=WlQ7nheks4OYOZ40rXLxmTIw+9snhb2ronC+xl5ihESu38okEhmU11dwBHBjHJqOth
         adCD7j+lBbMj6o5NWjzPDk4XSQZrMH8J9mq4ej25D/8drwyXohd7ptbajBJK+/lwns0Y
         PFtvc+PPSl5qJniXKUrXh+eFLAwrqZfoUPe3EoAhLW+k3K1zuf/EdxVylf5fjPWqV4c9
         ujPB30RyVK1JB3Uo3su84AiCp2cB1o5yIALaCKW4sZFJXK4/szhwqKvmIdx88enGji1F
         U3RHZ7zLHLkuFPCsUkW8O6tbdBicpJE3i4axLbXg1rKUScnD4p8RQzffOG8gmTEUvDEc
         hXfg==
X-Forwarded-Encrypted: i=1; AL+hErHtc8pxrGM1SjkXboxrbCYxMx+vPGxj5SIi0GuWdrQ9mbpll7jJw7q1PWbdxvWjYPS0ZU4y/Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMZffGr8+q8QS5x1uLYCZarlmcFDcaAmzX3fEjDfmDLAuW9X61
	rqdV5TvRGKLDOgN/eRqJBaORUihdFJ/mgXtqA3GUNqojEBKAG7ZFxpqA7L3cKNGsjUT3pZDDjq1
	6xAGK5vzO3flg3cXZhWH9HldmA7BDyp0=
X-Gm-Gg: AZFdTZcxK8iK2RM9RcLUTtHpw9/nAQpH7i56dOTi1pk8e4jRpmvbWMxAS3ihQisISzR
	3qj05z5Mu3W2EWwNRgL+ktgtEg6VjDqvlshC3D2aOBXGG1ztsQv4Jix4HvsTE2lPDumSVMovSHK
	z2z8HWGlKPb5x5pyfrRj/4NUcaBFcF7xFjyD88mcpMqfGggmrlIxxmR+Jg0lVj2dSpZfspVKkzs
	Q2GX9C9lBnVQiek86wAHCcaeWh3lRvihINWs+WpzTtMX5lj1/WuNfeD2rPyFlnmNI63thReUcvB
	LfxBSlzq2BP8jIfYcKP5o22WFHzKLXNfIzUPX0+VGWuf+ri3lF4xEmyFMIpoJY6OxGkHS79cEZS
	QQnTjsDpcCTlJ/cvOtyWQaH6YZMpgU5nDPEjry3VvKAWCquRZmArLhoio9Pk6HHr9lI9Z32DhqG
	RI5u7eU+CuiTzqtVUqwbWQm6R8Avo/6OQPDwoi8HiudCOBwHrwV9H4fU64dZwn0TMTxpP9VKrpK
	MzoPyZ+
X-Received: by 2002:a05:690c:a206:10b0:8b7:a371:193a with SMTP id
 00721157ae682-8b7bedaeeb7mr9240927b3.1.1797453510669; Wed, 16 Dec 2026
 12:38:30 -0800 (PST)
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203120210.2-1-kim@sondrup.io>
In-Reply-To: <20261203120210.2-1-kim@sondrup.io>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:38:20 -0500
X-Gm-Features: Aa3M54qWItUFe-gbmag2K1V_wYuEXpKUEeK24bKbrBs2suF1kRM3VC29E5gV3yE
Message-ID: <CAEjxPJ6hyWRTDdritUpRCNzq=_pxU3N861Sy2H3r4+CxOVy4rw@mail.gmail.com>
Subject: Re: [PATCH] cachefiles: Use the cache's credentials for reads and writes
To: Kim Sondrup <kim@sondrup.io>
Cc: David Howells <dhowells@redhat.com>, Christian Brauner <brauner@kernel.org>, 
	Paulo Alcantara <pc@manguebit.org>, Jeff Layton <jlayton@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, selinux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:02=E2=80=AFAM Kim Sondrup <kim@sondrup.io> wrote:
>
> When a confined task (such as a container or VM running under
> container_t) reads from a network filesystem with fscache under SELinux
> enforcing, every cache read fails and data is refetched from the server.
> Furthermore, since commit e2d46f2ec332 ("netfs: Change the read result
> collector to only use one work item"), in-task copy-to-cache writes
> (such as through memory mappings) are denied as well. Each failure logs
> an SELinux denial:
>
>   avc:  denied  { read } for  pid=3D... comm=3D...
>     scontext=3Dsystem_u:system_r:container_t:s0:c355,c657
>     tcontext=3Dsystem_u:object_r:cachefiles_var_t:s0 tclass=3Dfile
>
> Cachefiles opens backing cache files with the cache's credentials, and
> Documentation/filesystems/caching/cachefiles.rst ("Security Model and
> SELinux") specifies that it should switch to those credentials when
> accessing the cache. However, cachefiles_read() and __cachefiles_write()
> do not switch, so vfs_iocb_iter_read() and vfs_iocb_iter_write()
> revalidate access against the calling task's SID via
> security_file_permission(), which gets denied.
>
> Switch to the cache's credentials around the read and write operations,
> matching cachefiles_prepare_write() and cachefiles_issue_write(). Primary
> access checks remain enforced on the network filesystem inode, so the
> task gains no unauthorized access. With this change, cache reads and
> writes succeed under SELinux enforcing with zero denials.
>
> Fixes: 047487c947e8 ("cachefiles: Implement the I/O routines")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kim Sondrup <kim@sondrup.io>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
