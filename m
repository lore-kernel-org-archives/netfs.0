Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661793;
	b=osT8ZvZfBAt70hhB61kHHD0cWsfjjanUu07DxrUiET2UtsX77BQiaj1SyIQ9pQ40+VWW
	 B8sK6R63UbUemcvzy4CvHmy00Qzyt28sYMD2yUwLj8zIQBMRj7iekJTSSuOiYNo5Vu1PE
	 L3IGX8wlBrgPVlGOr9AO0sxf5urS7nie5eVrrxD6/dxjF+DFuNuFz2xboOu8FwVgLoyD0
	 jK+KjCTEC87sLH6Y5eQi2aM+A0A2JzdUZ1/z3zehYU8a0MWqz+38LYXwPhWAIbKj+uH09
	 yxjhPbSZQFsqx4LosWfTN7KToY/SMVfpbWSRura8Au6xgJIVOLZli5saeaMlDqYEe7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
	b=OxmoiYNZEwampdFlpAWDArZTVJvSTfljM+XSkoxSHllJn1dLD+Ay6LEk6O/Z4VzA/quq
	 YztV3vbp0mWlDJjTzMjO9nvvsCXeU7cfaIdRfLal+2RJ7EHpjzIgHKcOyzPEQYtheKajm
	 gZ8uUvS/QLehOwQybfckZGBBAULLI8OqrDxKz5qoqlsMp2IFBVk04hsigKWgr16LTUNi9
	 O1pC6UL5zEdbJpM7xV/xTE0aIxhrdirnE6UIY/5W5Oyh03t2ZFdNTMVXTR0tLpA70yTAz
	 BptRv0YOWEiYpd7gKLj+qde+JRemCtWPBAuGtvYmlXkYmZIowOuw7Ssf7AE9mOJt0Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyrVkbEU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97E9606A33D
	for <netfs@lists.linux.dev>; Sat, 19 Dec 2026 06:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97E9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyrVkbEU
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db35e7953so2223694d50.0
        for <netfs@lists.linux.dev>; Fri, 18 Dec 2026 22:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797661792; cv=none;
        d=google.com; s=arc-20260327;
        b=oePXyMB838chntGe/d5aft9i8VG7dV4ZUG32mdVwHvsJjA2if/u4mDm+jHAnURy/x1
         9nuKzuojfKUNi19V8TiBHp8fryoCy+HGnfW1KA3Swo68s5DLFqmJLg5wlVKTeFnGo0DI
         Wq+zTXsLIgj6vHMS2I0rtiMlr6WB5RkBRAFh1sFc2PI+9YYvekjCMeO60iKRutWMOG+U
         khF4dT+u/XFRnb9pjn4WJpY1lhTY+KCfXibtKCyA7FsmJhfGG9m1Zv6LvToolqzA0dPD
         Q8QwO/0dXkvZl+z9CuOROKm+PIXJfcGX7hE8ecVS63mk1YbFxpgElMichNZT0MXhLWPF
         hjhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        fh=J/ljdywT5H6IgAN8f8VciipM0kmsYE6X0PBNlk63Hxc=;
        b=MbjoKiwmnq9ZLPLsGW8FD1rYlLxX3vg/Q3YzXuGdTmogjG7416TTsMjKHUnhN0+eI1
         hENV4ujnaA98+OhQGxCr9Tv0lqyAORw+XpphwO7G15tWehFaD/+r0MqUk+f4E0xhdaw+
         MLCq4CGetag9TN5jrdVuPYkHT5CaXFyEEVPdHTVql0wEqFzCCv9IhjGFp3RASniES3Yw
         jBOqdRK6a89uZE3UbruO2OReOaqro6XKoiy7ojtgOs5gXsysQcujP9/WST6pXEb7e8lv
         GJslLCR1nlU4IgD7tvPKD+h0BDkDCxSRq7rS36SO8ReWgMQmA4lcsPxkwA6hrg6TV6O6
         AZUA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661792; x=1798266592; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=hyrVkbEUQCS6XnhvwyfqSu78CSEQ32GnBQ2KL4OHu9RdA8K4K6ejT7gATMwotAjeD1
         fUhIfJOgQZ54lgHG7KI7VQR6CSNOBN1PwlYWip/5eRi51t4qng9WwDUmKyC/90Nj3EqH
         A0VaDqCvCJ0t/6/hZRLcubCcUC0WRcyjaVduDqhJVFS9H/RCm0vD86T13VDL2aBGklsJ
         +iEkKREZzLli/ysORcVfWJKtChFIqB3JJgELht9dlvjvve2wThaBTFfsm6VT/2wv0omp
         5Hjkcfe44YhyIzer2crtb8v/wlzS43LyC69dqxbUhddq7WbzXNGhkLo9bTe9CviA4Xgk
         5zlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661792; x=1798266592;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=dVJO8N76TtSc9Pin8+p0M92XCyzpvdgLC7YOvZAiY+AcpLUtPvzh0lkMPMDsijyszk
         M+yW1suWaBkti5iMWGYWTivdXzYwfzpRY2UlUCnqrOIZd4YqJnVefEOaoQ6w1GI/HDlJ
         pFw+TzmhNvuUSojIFRE88v0ybEheAzGww1pDCPbz/cY4xrjAiwO3cVxryxO7OP5F1Mvu
         JksEjP/KPOQHUW0Ft9DlgrqS5GYL2l68ghtUZDHt2y3VRyVYavzsTBU4IYLqn9qaBONO
         2w8lengwDRWUxSQZaN9dPZC2eCSEQ1mGqTbQEHCMyOdvh4V+nYsr1Jml4HKKG/xvv4Ju
         WJaA==
X-Forwarded-Encrypted: i=1; AL+hErFijf/bmvVz81FsUuWES/fXgbL/Tx0VWkHNg+//DCezKUmKIMVBY0umUbtcWerPug5hH70AjQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGxq9mm7ZgRE/xc1I1lkb/yCVA/vUzj7SLz7xZLOsi6wds/4+7R
	h5LuzBXPKe2VspjpqNWcJc8vxU3wxJAWvOGTISNOMPrEfDPwfRpFqbqZEBstKExXHpqGFPYeP+Y
	UroeQ81OkaekLnAfEbLRl0Rszm14fySM=
X-Gm-Gg: AZFdTZcP8XKQ7BihA6hTpnVfmKv1ueNWRcIV/EROIiHZcSbmXsUetD8iqdDqKBp626A
	b6wvji2QK3xWwM7/IXYzJx7Nt0G8VQz3qr0NiOSLc2hbct8Z8bPGAy7r6FbO77UsRLIuMWlS1ti
	XVkzyjMUqJH8noQe7j7eE0zbDok+Rqg8vyrDb2DCH5k5ib2/F+h/3DHB8+WytIeXfjwjqzBHkRS
	2u69zBnhQMLDhHAHTUj5d3/QhKYngbq7Z8DTw3et7N9iBk/PA2caiX8U7yrZjP+lcLKyqMG4l0K
	1eRyVqZmib13dMkIckqpKB8wcbQtW4q7HK2OWgHlqUEiTJelKsRIrAlZcDgGiONYpPB5RqgR4BP
	5AuPxfvUmBhetiOTLZPXpdWX/m9UqZTin3A8uT+WjJ5YVeDs9SiqfC/uL
X-Received: by 2002:a05:690e:13cd:b0:67d:d80e:bd7 with SMTP id
 956f58d0204a3-681d9f96e41mr203461d50.95.1797661791798; Fri, 18 Dec 2026
 22:29:51 -0800 (PST)
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com>
In-Reply-To: <20261219023133.45-1-ndokutovich@gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 01:29:40 -0500
X-Gm-Features: Aa3M54rvEw5o0ujrnw5sbuxMguRBgsbGzFBAZkGuhATPBqNCRW5eB2WLCXrIRfg
Message-ID: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

Sorry, not a kernel dev here :)
Tried to run some repeat tests on my proxmox using the same
`7.4.0-rc5-cifslab` kernel, with and without your patch:

| Result | Unpatched | Patched |
| --- | --- | --- |
| Data written | 4.28 GiB | 4.30 GiB |
| `EFAULT` | Yes | **No** |
| Retry branch triggered | N/A | **36 times** |
| OOM killed | No | Yes |
| Full 10 GiB copy | Failed | Incomplete |

Will try to get more details, but Codex is refusing to do anything,
considers it cyberthreat

On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
>
> netfs_perform_write() faults in the source iov before grabbing the
> destination folio, then copies with copy_folio_from_iter_atomic().  The
> faulted-in pages are not pinned and can be reclaimed again between the
> fault-in and the atomic copy, for example while waiting for the folio or
> under memory pressure.  If that happens, the atomic copy can return zero
> and netfs_perform_write() returns -EFAULT when no bytes were written in
> the syscall, even though the source buffer is valid; retrying the write
> with the same buffer succeeds.
>
> This was reported for CIFS buffered writes under memory-cgroup pressure,
> where the write fails with -EFAULT after several GiB while the mapped
> source buffer remains readable afterwards.  The bug was introduced when
> netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> path since then, while CIFS only began routing buffered writes through it
> in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> the regression appeared.  On the unpatched kernel the same race can also
> end the syscall as a short write.  The failure is reproducible on 9p with
> concurrent reclaim of the source pages: write() returns -EFAULT and a
> retry of the same buffer succeeds, so the same mechanism can explain the
> reported CIFS regression.
>
> Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> drop the folio, reduce the chunk size if allowed, fault the source pages
> back in on the next iteration and retry the loop.  Only return -EFAULT
> if the source pages cannot be faulted in.
>
> At the minimum chunk size, retries continue until the source pages stay
> resident or the task is interrupted.  Each retry passes through
> balance_dirty_pages_ratelimited_flags(); when that does not return an
> error, cond_resched() allows the task to reschedule.  Signals are checked
> after acquiring the folio.  A genuinely unreadable source still returns
> -EFAULT at the loop-top prefault when no bytes were written, and partial
> progress is returned as a short write.  On the same base kernel with this
> patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> the invalid-buffer, resident-buffer, fsync and readback controls passing.
>
> Reported-by: Roman Rus <rus.roman@gmail.com>
> Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>
> Roman, could you please test this patch against your original CIFS
> reproducer? I reproduced the same failure mode on 9p, but have not yet
> confirmed the fix with your CIFS workload.
>
>  fs/netfs/buffered_write.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> index 42ca521fcad3..cab03444b9d5 100644
> --- a/fs/netfs/buffered_write.c
> +++ b/fs/netfs/buffered_write.c
> @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>                         break;
>
>                 cond_resched();
> +               continue;
> +
> +copy_failed:
> +               /*
> +                * The source pages can be reclaimed after the fault-in above,
> +                * e.g. under memory pressure, in which case the atomic copy
> +                * above can return zero.  Drop the folio, fault the source back
> +                * in on the next iteration and retry instead of returning
> +                * -EFAULT.
> +                */
> +               folio_unlock(folio);
> +               if (max_chunk > PAGE_SIZE)
> +                       max_chunk /= 2;
> +               goto retry;
>         } while (iov_iter_count(iter));
>
>  out:
> @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>         _leave(" = %zd [%zd]", written, ret);
>         return written ? written : ret;
>
> -copy_failed:
> -       ret = -EFAULT;
>  error_folio_unlock:
>         folio_unlock(folio);
>         folio_put(folio);
> --
> 2.43.0
>
