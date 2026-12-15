Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365357;
	b=ypP5qEE/eLmwCr8quf0kwAQXszrks6BxF/+whE0dNEwGA1sB8Vi0kwsRmOiqVLjwlA6L
	 QUXifzHfUcghxjByNsJhqXqM0dQ05ErNtOc0//AnS9/9nYPiVpKZyuULGlkT0AjnVhY9q
	 WVqffT6cZJScc795hXdetucnFBcwrNgC9hSsJzjkEMqQbBxLj7pXPmjeQnCtewQYT0qme
	 xQoRWT4z4WaYlFQQhvwTQ7QTvNxVumUUKE2ZnQYiFYZdCdd0AIRdT9asnGQqj9uKvI3aq
	 UajvKmpe8fnE5zuczQtFLimiYsxzwU1KexKoFcAdljgm1hgyO8fXykU4t5G+e9wA8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RVHrVMeN8WwzIgnac7RSLhDdy9+sJa/8/BngiEhftas=;
	b=X2JDLYNGl9dIIQJS8GOJ/K6TYX6X2lh/MKY8DPGODPUxUXkkph0yNBhq9o2xSg7+Wvf3
	 P41uNjr91RIXhjimm5fiZs3yZ92s3qEJ0CK9qZ3kgb+Qzei37e1r8pU/axkHldlJqt7fR
	 aNFbQ+qDjxVKdL2WMEFFXLYlqMSB5OCrSwLYho1B/fJgHe9130mhMG8BzHuqBhSBPYSV/
	 XInalIjWl5zle7OK4to5um1Bn5J7oZkE/fuYJUZ3NYQS6cZp/87lUtCuKfc9a5IolNZfR
	 qbPKoFVEXcEmTXBtA5q4qMWh/ZzVXRoujEEWM8b8fnFULjRZX2yvVSyrcPl0mhpmh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sa26PPHw;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0B6606A324
	for <netfs@lists.linux.dev>; Tue, 15 Dec 2026 20:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0B6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sa26PPHw
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c526cd606f0so196369366b.3
        for <netfs@lists.linux.dev>; Tue, 15 Dec 2026 12:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365355; x=1797970155; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVHrVMeN8WwzIgnac7RSLhDdy9+sJa/8/BngiEhftas=;
        b=sa26PPHwYtcQsYz06u94fkYm8UiJWVV7GkZQe+zFIyx9fyqrnd1K+iYF3wL2OEMFjq
         UEH2dXaJSMj4H4HajgPafGYHOvyGJcOBsXEp7kpeJfaye0d98JCRDWDRZKAkO930i+Oy
         yp4VG2/iiWD2vIAPdk3v5IV9L5hkkusMzZbPdSV7CzKqwOcnZ3oyCCDbhQC/w5sKMbdm
         kVdG2EzKGClNj5x9g+SIjYI8hwb1FNPyJMo/jNt0Jgf0ijOF6moibPV9R0HbPHWRJ7xL
         x1akQ2rjLGvGVH1C9IYwU6e/S+XOtVtBsj2ie/qxO2V8XsnUeN385WqRSIJHxqLFcbbY
         lh4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365355; x=1797970155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RVHrVMeN8WwzIgnac7RSLhDdy9+sJa/8/BngiEhftas=;
        b=ieZxoBO+Zr9Tx50MTOgNlchzb/sBJfk9idG3gDduGyUkHb+wr1OVIpQEEYD0/DVDBV
         uL/Y8mnzkD20QQaP9OgPXI9Anq6PI/M5sL1OY/r1k/pciNH/ETsludfxkcF00/Yu1uZE
         rheQiT0UFXW4bXYzUpYZjoay7Tg1/SiZQKjNqY4Mguh5UPVohnKyuIBSaIRyM8CkVkus
         QGS3TeN5ypkozex8nCnwynBr3xOjdR+zXi7e9pTP1CqYObqBWWbRJ9azXmpBp20aeMEB
         SlABqkwyazQN0MGLQP+X6wF0RqB05YlrZ9UtS11b5qzITisbCrOqXZwFvWT8MQLvboZF
         brtQ==
X-Forwarded-Encrypted: i=1; AL+hErG8F5Wr5UNI84tXJUT3bwv7DR8KapcsVRl7NZPMivHf33cGU6iacsjN7moJO2TlzVRH6dX39A==@lists.linux.dev
X-Gm-Message-State: AB4q+uF923vRrLbyAlneLb2JPgYZMbh59JHkW2uMX45R/CSj6V0408Vq
	Np8dEhzGUaHDBuMDfOtIHPjiuep7KXWLo6OSnMD3Ab8J+Nffkox67obv
X-Gm-Gg: AZFdTZfDdmKEDsNihwaJ78j3cVy82/AgiSVoJI3O6mgOWhK9RX6jTjeONnamFZ5P7Ms
	7QF4/VLNmmDGfOscFBEXFPS6sWCfEbo0ZMht33MaIUD20d2IBRdGEgWzMF9/Ug2LsgDk3P6Cw4q
	v1QsyhAjbOw0ASdUKt3DHnYLJOsoasD0h27kBYE2izLcJJa0A2cJc5CmTJiSiXEWACQFpU1q8E7
	Uot5uX3FaiZRXfQECrJ7d2InGoL5/kpDCm3P/0CTZfF7Md+vCQIzFuewxz2UYeV+OXfLEfSZEod
	5PdH87pFTr2GgiUxD5GYszcFuCcEhxazIPYyfSz/O/iWtrGzmjgEUB7mfqJHaPEE03Kmv2llFtU
	cxdxLqI1nLYnWMfFY6KF6eBfLgOrrhR+2GHhsyloYAr3D+QTCnDK0I0C/5Hv2Hhq7Vl2aYfkArq
	QnHYX5QnvgMZfCXOriRmq9B29n0KJU3HlJ9u5OlDR9/MI8aUsRBr902Iap6I99+2h6llrptnLSb
	O69zEoIJ6NlaOGmBoFL62HrVSLNUJ5v6bVhSwqZ9QI1CTVOaZszknKp7ICMdxa3tSDxId6/Cf/M
	FIKzpETmlrYBKkiQ8UM0vQepgejLptaawDRsLONewh9UF59JfCxzd/t6wy5FCeHaFqKjeJO0fbR
	Abmk42Zi+IQ3YqYuvpHSFTsL+wnOS
X-Received: by 2002:a17:907:3da1:b0:c4d:18e2:e66c with SMTP id a640c23a62f3a-c566e45b20amr58379766b.18.1797365355274;
        Tue, 15 Dec 2026 12:09:15 -0800 (PST)
Received: from [192.168.82.112] (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cade60sm10655366b.8.2026.12.15.12.09.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:09:13 -0800 (PST)
Message-ID: <8fc0fd0b-7c4a-4751-8b4c-6c29f9ead372@gmail.com>
Date: Tue, 15 Dec 2026 21:09:12 +0100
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
Subject: Re: [PATCH] cachefiles: Use the cache's credentials for reads and
 writes
To: Kim Sondrup <kim@sondrup.io>, David Howells <dhowells@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>, Paulo Alcantara
 <pc@manguebit.org>, Jeff Layton <jlayton@kernel.org>,
 Paul Moore <paul@paul-moore.com>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>,
 netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 selinux@vger.kernel.org, stable@vger.kernel.org,
 Bruno Thomsen <bruno.thomsen@gmail.com>
References: <20261203120210.2-1-kim@sondrup.io>
Content-Language: en-US
From: Bruno Thomsen <bruno.thomsen@gmail.com>
In-Reply-To: <20261203120210.2-1-kim@sondrup.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 03/12/2026 13:02, Kim Sondrup wrote:
> When a confined task (such as a container or VM running under
> container_t) reads from a network filesystem with fscache under SELinux
> enforcing, every cache read fails and data is refetched from the server.
> Furthermore, since commit e2d46f2ec332 ("netfs: Change the read result
> collector to only use one work item"), in-task copy-to-cache writes
> (such as through memory mappings) are denied as well. Each failure logs
> an SELinux denial:
>
>    avc:  denied  { read } for  pid=... comm=...
>      scontext=system_u:system_r:container_t:s0:c355,c657
>      tcontext=system_u:object_r:cachefiles_var_t:s0 tclass=file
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

Thanks for fixing this production issue.

Reviewed-by: Bruno Thomsen <bruno.thomsen@gmail.com>

> ---
> Notes:
>
> - Testing: Tested on an NFS server VM and client VM running SELinux
>    enforcing with cachefilesd, mounting with -o vers=4.2,fsc. A podman
>    container (container_t) reads a file twice, dropping the page cache
>    in between.
>
>    On 7.4.0-rc5 (Fedora Rawhide):
>    1) Reading 512 MiB with dd (readahead):
>                           cache reads  failed  NFS READs  AVC denials
>       without the patch        1022      1022      1024        1022
>       with the patch           1023         0         1           0
>
>    2) Reading 64 MiB through a MADV_RANDOM mapping (netfs_read_folio):
>                            first read            second read
>                            cache writes  failed  cache reads  NFS READs
>       without the patch        16384      16384          0       16384
>       with the patch           16384          0      16384           0
>
>    On CentOS Stream 9 (5.14.0-769.el9): 1024 of 1024 cache reads failed
>    without the patch, 0 with it.
>
>    On the Fedora debug kernel (PROVE_LOCKING, KASAN, DEBUG_ATOMIC_SLEEP),
>    both tests pass with no KASAN or sleeping-in-atomic reports.
>
> - Note on netfs ordering & dependencies: Moving the cache write into the
>    reading task also allows a confined reader to reach a pre-existing netfs
>    bug where a truncated cache write (e.g. from an unaligned RLIMIT_FSIZE)
>    causes a NULL pointer dereference in netfs_retry_write_stream().
>    That fix stands independently and has been posted to:
>    https://lore.kernel.org/netfs/20261203104718.2-1-kim@sondrup.io/
>
> - AI disclosure: Tracked down, investigated, and drafted with AI
>    assistance (Claude, Gemini). I have reviewed the code change myself; it
>    cleanly follows the existing cachefiles_begin_secure() /
>    cachefiles_end_secure() pattern already used elsewhere in cachefiles.
>
>   fs/cachefiles/io.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/fs/cachefiles/io.c b/fs/cachefiles/io.c
> index d05059822..3f68faf19 100644
> --- a/fs/cachefiles/io.c
> +++ b/fs/cachefiles/io.c
> @@ -83,6 +83,7 @@ static int cachefiles_read(struct netfs_cache_resources *cres,
>   {
>   	struct cachefiles_object *object;
>   	struct cachefiles_kiocb *ki;
> +	const struct cred *saved_cred;
>   	struct file *file;
>   	unsigned int old_nofs;
>   	ssize_t ret = -ENOBUFS;
> @@ -159,8 +160,11 @@ static int cachefiles_read(struct netfs_cache_resources *cres,
>   	trace_cachefiles_read(object, file_inode(file), ki->iocb.ki_pos, len - skipped);
>   	old_nofs = memalloc_nofs_save();
>   	ret = cachefiles_inject_read_error();
> -	if (ret == 0)
> +	if (ret == 0) {
> +		cachefiles_begin_secure(object->volume->cache, &saved_cred);
>   		ret = vfs_iocb_iter_read(file, &ki->iocb, iter);
> +		cachefiles_end_secure(object->volume->cache, saved_cred);
> +	}
>   	memalloc_nofs_restore(old_nofs);
>   	switch (ret) {
>   	case -EIOCBQUEUED:
> @@ -310,6 +314,7 @@ int __cachefiles_write(struct cachefiles_object *object,
>   {
>   	struct cachefiles_cache *cache;
>   	struct cachefiles_kiocb *ki;
> +	const struct cred *saved_cred;
>   	unsigned int old_nofs;
>   	ssize_t ret;
>   	size_t len = iov_iter_count(iter);
> @@ -351,8 +356,11 @@ int __cachefiles_write(struct cachefiles_object *object,
>   	trace_cachefiles_write(object, file_inode(file), ki->iocb.ki_pos, len);
>   	old_nofs = memalloc_nofs_save();
>   	ret = cachefiles_inject_write_error();
> -	if (ret == 0)
> +	if (ret == 0) {
> +		cachefiles_begin_secure(cache, &saved_cred);
>   		ret = vfs_iocb_iter_write(file, &ki->iocb, iter);
> +		cachefiles_end_secure(cache, saved_cred);
> +	}
>   	memalloc_nofs_restore(old_nofs);
>   	switch (ret) {
>   	case -EIOCBQUEUED:
>
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> prerequisite-patch-id: f31e2ece0968c9e7f898df7223a32b9a39fa7f79
