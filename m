Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796023257;
	b=r7bN/ZDvDE4v2jyXJDy+bQD/gdAv5PVv5H64vX8nl1/feLdDiQJfmkC7IYRtXDnx1tCH
	 5HhkxVq8rfUH6VFxVt0Ul4u4b2Z1vpb10LqXuYW0FpIp3ye8h2c3uUZ5T9JOETg4hIMS4
	 TCBJpaVeBjvEdUKHO9Z0BYYdJ4eiDYqOsX17Kzze1gs+U3Q39D/XI2XpTAvP4sprgbaX3
	 0ZMhdIm8NbY/ueCqij2alXMo6ogss2OKNbP6oisQ5l7lW8UKWFxEZrLw0YO70ncdTqxE2
	 1AtwgE5eZWqFYGl2Rt0OQ3R1ks6fWtUaJtRx4Oly/o38/e//eOIDPYm4ARU49fKjESg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
	b=QTHMQUZ/OuqiWqrBl5ui/fR0MpmECB76zdCqrVeL9hHj20uTqEf7ruvgAvEoQ+XK0+zo
	 f3WUgvtT7gYafSVXoy7VmX9dzZqXqGP4wIV4wB+gDNHxBS1PYIBzMnBgnRW38TnHxT7Fq
	 +qt/I5vcD2fu2It1PT9LF3NKeumE3Szo3IrX3p+1KLbza3C4Qfmp2NjBoAumXdxAF0bUR
	 Co5MqlBn8rYH1JqeFQQUraRXEPeRYlzkSYM73ZieX1KxcuDQ8ARD/aMVwiuIHWKfAfxpE
	 Q1IiJpqcEk9zsUtfIi27gYJeMsX2x7xofetdNUxpf7VljLLKBmYd7ophgMG0vgIaS6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqYGbFOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A36606A325
	for <netfs@lists.linux.dev>; Mon, 30 Nov 2026 07:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A36606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqYGbFOS
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b090e3c3so5353917a34.2
        for <netfs@lists.linux.dev>; Sun, 29 Nov 2026 23:20:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796023256; cv=none;
        d=google.com; s=arc-20260327;
        b=ostWdK/1PxP4oLvLaU+6CWPP7lX3X18A/cCAJgeKqOOrOW0yVP030/pKRy5tTOF1ii
         sd/Tk0DAwyG13JnWL1ETW/8/JAnKocbSwR8w1sPhm2ZQaVrvleCAbsYgxby6jrJaL93V
         HJPlwWy1i8beamuVGe1EqqYhQfU3S/qb4e3WAlZJ8Dz7X+IZNRMwoQEfHul1R9oNfg1e
         j5p/S1mDHJrpQnqFyS13qUYFCbgQoEA8m8XMkfcSa/kb4ZQZ7Zq0NZjjam2uYXkSeK+2
         twJbf8WzMT0CPcOtQgwnYYaXMyRBgiEgIbLX5WizxdLSgXcUgw2xo1zJ3wONiIPagaHg
         KhXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        fh=fVO3kTx/v+yytpawswz7wNKjSqsoDgQvY9dW+SjzKWs=;
        b=ebIvYkmKyOQusqlfmyJzF488+Tqmwrp3haWAp5T6EZ3/Hd0rkS0HZzmPoBM/28GUu8
         O6dfECS5cndltYw4ArRRbPzKfR8zfz8rxsDvILQwu0t9DJXN1hiGWlrtsnQ7iJfvIgsx
         RnZ3zxUt2R/df9edFReNVn+Etvoo13an9EO7uqEIgWHb2aE+R3d+qheM1/86RZcxlxac
         MNJMznvpJyqKcwIHR0HrOrZzEnWOFcPyFAYtKkElIEJzyRxROC4f+EkDkukZom/+MbOC
         6z74Q5HUSDUP6IM/od5IfY5lcmIwCuk6aUhUNCjLYwCCpqcAZEUG51XeKuYrcS/bST3P
         b82A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023256; x=1796628056; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        b=rqYGbFOSlXXFzWUKnQNz74SN5KKYve6Cvbq4wGoxnhxrSCOjpLbXV5u+YePWEBSqJH
         /rxra2eF+FxMf9BsZH4jlkgczXpELOPPYeRLb1AH932Sl2k8Hwbdj9Zndo0G1PJ4zqQj
         j6cFuqBVmnlEzkeMB4aZ6gxIN7zIDbQ5PjBQQX1S+pX+SBax1ktm8Zh/Ut6OLkHQcf1T
         LNiodFwChdnsFP3ZIgOySl2U6eryEEbpERZ/2AsA6zuiu2Kz+Jmmelb29aoaILM3xFrS
         g9AMGmS9bCqmoK9rnjZkydGMmrk7Ag9csW3p+eYpACPOeTciOfpTthXUDHD4llSaGDBF
         t2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023256; x=1796628056;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kJXGJlrXKvx6KfeoopAYRvLqTbRszOVHB2q/x6KXwZA=;
        b=TGIMscHmJzVtUjpt2zsNmGxEBmtVl2ZGxg3mjRaS8xKDP2pJp45RwGbVvSS7uMCWb1
         8yufX8g6wu+TGWSquSjiEushQ0QLfxiALMTbADSt4tMxkNLoZjwDyC1VEQkGCbSimcM3
         zD6pXPSzYasK6h8ZAhgy2Gmr4daVuhHkRdhlNBt4FnkMaNKzDUaM3kCHZdVfSlyBQCSf
         Zf65SHKqT5k0qZxeznVfmLlKfUlJPmjfJBanEWyF1hoqNyCbsy6wrRVEaCVDKEyq1L/P
         M/10xktvc+Jzsu24LgAapLWAEErs+wxZCwmm3lsl6YUvqPHu+4jerHq2YTeIJoFOwgPg
         MG4w==
X-Forwarded-Encrypted: i=1; AL+hErGcSv2/19O9J6lKC934hkGDHxcTnPDJJiPkQy4iIFBAz4rVYD+vbfNz/WkAQR2iJNfscs36TA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9JATiatTPClP4W+RKCZUvX3Gs1nYAuC64XPZki166qrc96SM9D
	iF2KNnh6yvPNwgmT7CM+7e5kLE/9g2xqivKYH4B/at0sT2LIWPfYQ9luepLZtYbW2v67NG/4uyi
	Az9ZJDwPoNHR14DAoStkvK6a24aNrrpA=
X-Gm-Gg: AZFdTZdoGnQsr3wzYupRhLbE+mBbzVQd0HaITPh7wOE/HLnf4uEkb4tdQdWFgVL9akg
	Zr4P+uhrPqqxwNQUvOeJKd/CEVm5QjExgZDosqLKBRj5lbMmYkq81ySi0aOUYSXQyTkShPpRqHR
	UuyMtYIve7glTHd1KI8fT3ny4LzxRSRq5PpbCJB8MhBEEjpLju2LK1Pi0RsYo/Khk4hydApy3Cm
	G++Wv61WNsp5PQzWhlv+eHQYfGI0muVeYx/0CcVULxeL61Y4Gsh88xGqH9TxWGogXaaonHwEeoc
	ypgwvXPDHB2fmTLWgRkcqve+sscEOGjSy9b8d2C0LHDvGuNlyefP+10RDB4lKeAtLUdElDfRIcz
	JrboLDGVhfegzFfkf3xsZlIEmDMAts2HW8oScASY1+tFKLn5D6xt+IotglwGFbtlduPE=
X-Received: by 2002:a05:6830:44a2:b0:862:bda5:b88b with SMTP id
 46e09a7af769-86315a0c16cmr34519292a34.21.1796023256413; Sun, 29 Nov 2026
 23:20:56 -0800 (PST)
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Forest Huang <foresthuang3@gmail.com>
Date: Mon, 30 Nov 2026 15:20:23 +0800
X-Gm-Features: Aa3M54qvSUYRiIWgU4idayeZFUyjn9bqlJSSa9Whf-cGkbkuz-M-jBe8GlA34W4
Message-ID: <CA+_=DuStXtMT6dpV+qT8__WMKhHC0UgMhPvAbUB8SmXtXT9SDg@mail.gmail.com>
Subject: [PATCH] 9p: reject zero-count RWRITE replies
To: Eric Van Hensbergen <ericvh@kernel.org>, Latchesar Ionkov <lucho@ionkov.net>, 
	Dominique Martinet <asmadeus@codewreck.org>, Christian Schoenebeck <linux_oss@crudebyte.com>
Cc: v9fs@lists.linux.dev, netfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

p9_client_write() loops until the input iterator is drained.  It
rejects a reply count larger than the request, but accepts a zero count
for a non-empty TWRITE.  With written == 0 the revert is a no-op,
total and offset do not change, and the loop sends the same TWRITE
again.  A 9p server that keeps returning RWRITE.count = 0 therefore
keeps the caller in the kernel without making progress.

The same zero-count reply is also accepted by
p9_client_write_subreq().  There it reaches
netfs_write_subrequest_terminated() as a successful zero-byte
transfer, which can make netfs reissue the write instead of failing
it.

The trigger is a userland 9p2000.L server plus a mount and a single
write(2).  It is transport independent: the loop is in the generic
client, so trans=fd, trans=tcp, trans=unix and virtio-9p all reach it.
This is a client-side denial of service.  No memory corruption or
privilege escalation is demonstrated.  While the server keeps
returning zero, the write syscall does not return and the task stays
runnable; signal delivery is delayed by the p9_client_rpc() signal
window, but the task is not claimed to be unconditionally unkillable.

Reject a zero count with -EIO in both RWRITE consumers.  -EIO matches
the existing oversize-reply handling, and the iterator is reverted by
the same amount used on the existing error path.  The subreq helper
also gets the matching check, plus a corrected format specifier and
debug argument.  The existing oversize guard is from 0f1db7dee200, but
that change did not add a zero-progress check to the write loop.

HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/kernel-config.txt
PoC source:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/poc.c
Init harness:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/init.c
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/70035ab30ea46b90730d6e0e3be0e7d0/raw/95c18276df3c9f7da92fa86e1033c6ca5d110a21/fixed-console-output.txt

To reproduce, build the test kernel from the commit above with the
attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

Compile the PoC and the init harness, then create an initramfs:

    gcc -static -O2 -Wall -Wextra -Werror -o verify9p poc.c
    gcc -static -O2 -Wall -Wextra -o init init.c
    mkdir -p rootfs/bin rootfs/dev rootfs/proc rootfs/sys rootfs/tmp \
        rootfs/mnt/a rootfs/mnt/b rootfs/mnt/c rootfs/mnt/d
    cp verify9p init rootfs/
    chmod 0755 rootfs/init rootfs/verify9p
    (cd rootfs && find . -print0 | cpio --null -o -H newc | \
        gzip -9) > initramfs.cpio.gz

Boot the guest:

    qemu-system-x86_64 -machine q35 -cpu max -smp 2 -m 2048 \
        -kernel build/arch/x86/boot/bzImage \
        -initrd initramfs.cpio.gz \
        -append 'console=ttyS0 loglevel=7 rdinit=/init panic=1 oops=panic' \
        -nographic -no-reboot -monitor none -display none

The init harness runs zero-kill, zero-fix, exact-count control and
oversize control.  The attached config enables CONFIG_NET_9P,
CONFIG_NET_9P_FD and CONFIG_9P_FS.

On the unmodified kernel the zero-kill run established 36 identical
TWRITEs and kept issuing them after SIGKILL: the log shows
SIGKILL_PENDING with the writer still alive and twrites growing from 38
to 4562.  The exact-count control completed with one TWRITE and a
4096-byte write; the oversize control returned EIO after one TWRITE.

With this patch the zero-count scenarios return EIO immediately
("bogus RWRITE count 0 for non-empty TWRITE"), while the exact-count
and oversize controls keep their previous results.

Fixes: 070b3656cf22 ("9p: switch p9_client_write() to passing it
struct iov_iter *")
Fixes: 5fb70e7275a6 ("netfs, 9p: Implement helpers for new write code")
Cc: stable@vger.kernel.org
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted in QEMU; zero-kill and zero-fix returned EIO, and the
exact-count and oversize controls passed.

diff --git a/net/9p/client.c b/net/9p/client.c
index e63e8c2a8..dd90490f8 100644
--- a/net/9p/client.c
+++ b/net/9p/client.c
@@ -1551,6 +1551,13 @@ p9_client_write(struct p9_fid *fid, u64 offset,
struct iov_iter *from, int *err)
  p9_req_put(clnt, req);
  break;
  }
+ if (!written) {
+ pr_err("bogus RWRITE count 0 for non-empty TWRITE\n");
+ *err = -EIO;
+ iov_iter_revert(from, count - iov_iter_count(from));
+ p9_req_put(clnt, req);
+ break;
+ }

  p9_debug(P9_DEBUG_9P, "<<< RWRITE count %u\n", written);

@@ -1600,11 +1607,14 @@ p9_client_write_subreq(struct
netfs_io_subrequest *subreq)
  }

  if (written > len) {
- pr_err("bogus RWRITE count (%d > %u)\n", written, len);
+ pr_err("bogus RWRITE count (%d > %d)\n", written, len);
+ written = -EIO;
+ } else if (len > 0 && written <= 0) {
+ pr_err("bogus RWRITE count %d for non-empty TWRITE\n", written);
  written = -EIO;
  }

- p9_debug(P9_DEBUG_9P, "<<< RWRITE count %d\n", len);
+ p9_debug(P9_DEBUG_9P, "<<< RWRITE count %d\n", written);

  p9_req_put(clnt, req);
  netfs_write_subrequest_terminated(subreq, written);

Thanks,

Forest Huang
