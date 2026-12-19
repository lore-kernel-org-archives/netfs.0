Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797719292;
	b=DZmCXBbXlg6zWLovi+SrEwCjEPhgpHtNfGqiT9QRaBuXXlk07pgXCLafc7VaOAi22dTA
	 hblsVZalmWYk0/3PpgYG/27ooLYhDPpfbru/mboVMZVQuErbTiBqpgeE4eeJYf5SicxZt
	 EgnJB4FQRGXzYt/Xm7Enpn7N3U3JhYBgT/N2SewkN+hkCS5BoS8ZeiKwfqwFa0dWyU6oM
	 t6CrcBnWeEUpTA3t6KusLnj5kRRqm4kNu4yCNO1c5AR2pezD14fXq4DrGpZaRUfd8IIc2
	 yBl6wwZUJB5F5R5qJBTmACb/oK6AAj15llyufx66I/jPjfRONVFDAYnhNatQ0BvY6GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
	b=U1Q9SXGX8LvK5dU5gMJwYIuBpk6DvDOdgmW8Hfhs2UScN+N4ybXLw9Eq9tQ/WDeDAt4S
	 8DY7Ng/zuOtAYpbWOXkIoxvBU615y+83EIxCa5K/1oI/KLQWKHdcU9o5x08KkUSsKMCUo
	 UTeWTY9VLiM5vby6DC05y4cxI3b8Al+CjuTzQkczkbAdjD1Wwoj1Gw3WInBfOdUp6ZGO9
	 GhPW5ie4p1lKMZTrTDgbBQQgPQR8wQfsF84mefwmgcNPmD3uWQhn2yOUSua8hQOkGS4wp
	 iLiiFGjI3fFVkBFUxxElE1c7pz6KWtbxvVusnS7TG8p/94zH3zo/lLackhEFmV+RKPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ip5X6xSW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB6E606A333
	for <netfs@lists.linux.dev>; Sat, 19 Dec 2026 22:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ip5X6xSW
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7c5cd6c67so30119877b3.2
        for <netfs@lists.linux.dev>; Sat, 19 Dec 2026 14:28:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797719290; cv=none;
        d=google.com; s=arc-20260327;
        b=Sp5DhaDI9P88aiKtz2LCdDzzFHnQ1QdliywOfzmuC4pnotrqgNagnT/F4RUxX0E9rr
         phEZxEMW5AqQWrPLGcxB7qlyP6HWsFRmrBEvdAeihk6ELxqWEFZlk2MaBg43JR6lXI95
         x/dKLM7Ep2gR3dtiqiGoGg758vypVPrJYgw433aX14K4TcZS94igyl1tMTl0pbZwdTLv
         Qo2pWF1QeZRq9gyeJ1F0EnBptNcshLjU7nxR2QIH217FGwrGsrEocBBvsPdPaOUTk6P4
         V/W60qlTnvQjabe71n2pBDNP05/stRFmaON0d/KxYk/MB3JX4Rk8CW9q8itidjZHM3/l
         p3Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        fh=vlLnA1HRWnHcptGmp9cn6obj1eMO+FRYfWjtUiVsHkA=;
        b=FHr8UziCyI3BxkNClZ8GnxwgDalfp9k7d2JTLYP84rpzbvwTiVSEqH2qZn/9l6+que
         bGwFKIuqK6R2709XpVv0NkDBHSFDIeI9FrFJH2kq12/h3yFWmL3E4HmpjVKw++qEf+rj
         RDJLrEaa6vj5NlwF/zcGSbvXTNWKEmjVLl0jcIabPje3UeV3uGI8WWwEoLmlxbkFz4aU
         eSiMaj8ZLMJSVijsJSnAByJJlzMr1sF7GEzhrPZF6gedx6uNuygONcATNpDNhmkVZVaZ
         pT9FCp6eff/BpSiwUcSeCgKw0IuYbb6/JKNf26B8cCdMym3UQatGchLNcB0LBh8A6MBM
         kqdA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719290; x=1798324090; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        b=ip5X6xSW1H2xxsdYQWxmRRa/403m39BXHe7greVfQz0XaVum6oi8Riube3xgDCcgE8
         VgDOP4G+kxHgzTx6G+hEhmeysfyGk4zvu/wqR76DyhDqEITb4I37xxCsDUYf8j59E3sj
         2CBRlOTd/zm/OvloEwkGmW01nGmql6Ep+wXKiwdQpcGCAg3kH4NE89+eyl3AVdSwgyuT
         06uGLJwah9HE8xyVVO7lz+I9mMo+7APRSH4oglGCM/6oK3A0TiOWEHwm+0JlyTHG5jtN
         rnr22AW/FEP+wbAaen/MCiV3NNkEeeRQM0eWKdr0Js+yQmEXWEBLmT0Vf67r49ap6MRQ
         +iHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719290; x=1798324090;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        b=X5AB6SW0nLJantFz1e+6FQVqviDfkKpz7BMH7cC/9SxcSc15RozYNCMMf1aTIEHVsd
         zmheQk6brcE04stRYCirX7xyxhvHI54yo3zdCMxTuUOjWWqlRbA1Cx5jXqsXPMySqFZm
         fPBt7VRifLIf6emMCHDQDEZnXYtVM35Rkl2S8kPUBfVVwmTkMk50Ek22be0dNRwmL+pW
         /cp4/RlrktCsNbyvMW4j+/CE1k+85qp0B1q0ZGKFsG0vPlSjz+Vk9yzp6NHdpXC3otYm
         bjYaEyl5s5porBGF4DLCrNGL+iuz8KMuut3EuCs3m+raVL4mt1VNK9r4DCAIEour4gdY
         HbuA==
X-Forwarded-Encrypted: i=1; AL+hErGthnsuG7Dl/Id0BKgXCTAr01bFf3dA9PkrC2mcbnwh4pG/rc98lG9EX9tkHwC0zL0JhkCvHw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXTtmzuGei3wOJmRk4vpjQJXtdAe+qkNn2p6YSR84J62ChM/qQ
	dQa1U2jFLEhp8RaXcaMRyCMyUenJ7pZ1X10uLLHzHHdKIWLS6aNiVZmeRZuL0GktMPDTOxQFept
	czhnwfFyuT9vT7knK1VyUnuvcd8pl1ys=
X-Gm-Gg: AZFdTZewYh+ksnE1jJ9E4JHXrGg9rise1DoEp71D3DZbuPjXhtsw9dGE8S9GVGUpTsQ
	rv8PeAmBoFl+2ERHcrN+dy/5EoNfof16SrORWIzSd3qf4YsWqXRgszfMjCigpNngeDH0bGvVaYy
	YKr3PzFEHm0/h0DUT4isnIImzbGsftcgsMQkDU38o8082wXypstrnB3qTTjLjZxTCdziKv5kFBE
	9KThhvqriHqmLs5BoLXqXI2kMRX4c62w3WtWkC9RuxHJZGL4A9OkNHhsnSVBwZHVzgr8p9YYcym
	gAR0pq8Xtc1czeicwDOyhttL+UHPP+jSRl2DY46/A1fvrp/LorkhW3+JDao6NU9E88bWgBe/S4+
	dmGuRPAUC1zuOvVvU5qrcyjjS86PerGgRgBQ9EXGZDyIri1vwddxl0L0r
X-Received: by 2002:a05:690e:1385:b0:67d:a511:5e71 with SMTP id
 956f58d0204a3-681d9f7e39dmr701031d50.150.1797719290336; Sat, 19 Dec 2026
 14:28:10 -0800 (PST)
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com> <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
In-Reply-To: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 17:27:59 -0500
X-Gm-Features: Aa3M54qhptAZ5WZlCgkLfcOPSfobMYso63eDaVSPfdtEcikc7BjHO7p0ad8Oa0M
Message-ID: <CABJonzaHQSWPR1fs6Hqi=UgLunxuSds8iJ+LWsmUC3wxMDZTEw@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

I tested your patch against my isolated two-VM CIFS reproducer using
identical v7.4-rc5 builds (kernel 7.4.0-rc5-cifslab, same .config,
taint=0, separate fixed-kernel Samba 4.17.12 server VM on 6.1.0-54)
swapping only the signed netfs.ko module (pre-patch blob 42ca521fcad3,
patched blob cab03444b9d5).

1. With controlled memcg reclaim pressure and default dirty ratios
   (MemoryHigh=2500M, MemoryMax=4G, MemorySwapMax=4G,
    vm.dirty_ratio=20, vm.dirty_background_ratio=10):
   - Unpatched: FAIL, write() returned -EFAULT at 2,782,920,704 bytes
     (netfs_perform_write returned -14; source buffer readable and
     matched; ~4.6 MiB swap; high 166, max 0, oom 0).
   - Patched: PASS, full 10 GiB (10,737,418,240 bytes) copied, fsync
     and SHA-256 verified in 292.3s (~4.6 MiB swap; high 31009, max 0,
     oom 0). A kprobe on the new copy_failed branch recorded 2,432
     retries (2,445 in kprobe_profile) with zero negative returns from
     netfs_perform_write across 24,883 calls.

2. With my original lab settings (MemoryMax=4G, MemorySwapMax=4G,
   vm.dirty_ratio=80, vm.dirty_background_ratio=10):
   - Unpatched: FAIL with -EFAULT at 4,598,005,760 bytes (no OOM).
   - Patched (2/2 runs): hit copy_failed 36 and 13 times with zero
     negative returns from netfs_perform_write across 4,403 calls, but
     then hit a memcg OOM kill at 4,616,880,128 bytes with
     file_dirty=4,261,412,864 and file_writeback=12,582,912.
   - Note: this same memcg OOM also occurred earlier on unpatched 6.10
     when avoiding -EFAULT via mlock (file_dirty=4,276,813,824), so it
     appears unrelated to your retry patch (just dirty cache exhausting
     the 4 GiB cgroup once -EFAULT no longer aborts the write early).

With the caveat about the separate dirty_ratio=80 + MemoryMax=4G OOM
above, your patch fixes the CIFS -EFAULT regression in my tests.

Tested-by: Roman Rus <rus.roman@gmail.com>

On Sat, 19 Dec 2026 at 01:29, Roman Rus <rus.roman@gmail.com> wrote:
>
> Hi Nikolai,
>
> Sorry, not a kernel dev here :)
> Tried to run some repeat tests on my proxmox using the same
> `7.4.0-rc5-cifslab` kernel, with and without your patch:
>
> | Result | Unpatched | Patched |
> | --- | --- | --- |
> | Data written | 4.28 GiB | 4.30 GiB |
> | `EFAULT` | Yes | **No** |
> | Retry branch triggered | N/A | **36 times** |
> | OOM killed | No | Yes |
> | Full 10 GiB copy | Failed | Incomplete |
>
> Will try to get more details, but Codex is refusing to do anything,
> considers it cyberthreat
>
> On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
> >
> > netfs_perform_write() faults in the source iov before grabbing the
> > destination folio, then copies with copy_folio_from_iter_atomic().  The
> > faulted-in pages are not pinned and can be reclaimed again between the
> > fault-in and the atomic copy, for example while waiting for the folio or
> > under memory pressure.  If that happens, the atomic copy can return zero
> > and netfs_perform_write() returns -EFAULT when no bytes were written in
> > the syscall, even though the source buffer is valid; retrying the write
> > with the same buffer succeeds.
> >
> > This was reported for CIFS buffered writes under memory-cgroup pressure,
> > where the write fails with -EFAULT after several GiB while the mapped
> > source buffer remains readable afterwards.  The bug was introduced when
> > netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> > path since then, while CIFS only began routing buffered writes through it
> > in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> > the regression appeared.  On the unpatched kernel the same race can also
> > end the syscall as a short write.  The failure is reproducible on 9p with
> > concurrent reclaim of the source pages: write() returns -EFAULT and a
> > retry of the same buffer succeeds, so the same mechanism can explain the
> > reported CIFS regression.
> >
> > Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> > drop the folio, reduce the chunk size if allowed, fault the source pages
> > back in on the next iteration and retry the loop.  Only return -EFAULT
> > if the source pages cannot be faulted in.
> >
> > At the minimum chunk size, retries continue until the source pages stay
> > resident or the task is interrupted.  Each retry passes through
> > balance_dirty_pages_ratelimited_flags(); when that does not return an
> > error, cond_resched() allows the task to reschedule.  Signals are checked
> > after acquiring the folio.  A genuinely unreadable source still returns
> > -EFAULT at the loop-top prefault when no bytes were written, and partial
> > progress is returned as a short write.  On the same base kernel with this
> > patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> > the invalid-buffer, resident-buffer, fsync and readback controls passing.
> >
> > Reported-by: Roman Rus <rus.roman@gmail.com>
> > Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> > Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> > ---
> >
> > Roman, could you please test this patch against your original CIFS
> > reproducer? I reproduced the same failure mode on 9p, but have not yet
> > confirmed the fix with your CIFS workload.
> >
> >  fs/netfs/buffered_write.c | 16 ++++++++++++++--
> >  1 file changed, 14 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> > index 42ca521fcad3..cab03444b9d5 100644
> > --- a/fs/netfs/buffered_write.c
> > +++ b/fs/netfs/buffered_write.c
> > @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
> >                         break;
> >
> >                 cond_resched();
> > +               continue;
> > +
> > +copy_failed:
> > +               /*
> > +                * The source pages can be reclaimed after the fault-in above,
> > +                * e.g. under memory pressure, in which case the atomic copy
> > +                * above can return zero.  Drop the folio, fault the source back
> > +                * in on the next iteration and retry instead of returning
> > +                * -EFAULT.
> > +                */
> > +               folio_unlock(folio);
> > +               if (max_chunk > PAGE_SIZE)
> > +                       max_chunk /= 2;
> > +               goto retry;
> >         } while (iov_iter_count(iter));
> >
> >  out:
> > @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
> >         _leave(" = %zd [%zd]", written, ret);
> >         return written ? written : ret;
> >
> > -copy_failed:
> > -       ret = -EFAULT;
> >  error_folio_unlock:
> >         folio_unlock(folio);
> >         folio_put(folio);
> > --
> > 2.43.0
> >
