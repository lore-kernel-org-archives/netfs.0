Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503152;
	b=Tu/FKpE6WG5/V/kkA13htDgdVr1ESw3KBt2G1dm1sqpH8tj4TQ+RxhFwAg4kBGoSd/DV
	 keMOf9NMoGqoH2nBWtPBZNewbERVBbADDmb7EeqiIfNOhLTAZLi2q9mXfyb/NN2xXsbNf
	 Wl6c5qcblKv8FOAUKgxyDcZcMxbq8IeKx514NzwEVWartCGam9OjDN03oX2ZiEL26JgRh
	 80rG6RL3L94IAObIyei/i8Pm7XBb705mLJ/Jl9ZpXj8hyZrGO6zeq3yWyp42zfRV1k+c9
	 w7KwGzABkC16M/LGHQIMVlAHnjYHKZG9qelHArjf19MlnCzh/9Z6OmETZZbcnA2x4mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
	b=RQQAyDqVR2LBrMRju+3WltWAoERGF6+rlgiQ3F7ohu55/aEdHSWsG6LhiADr6N5KXOq+
	 xFtv8lWe715u/ObPaj7Jqr6MCakW1wR3kiZCbBX49XsvsYzEb+T1QVr0at5wTQTS0Rb+y
	 8DaZSotVeIhcuQHi845mLCa4ea5mNesImxeoidn1s2SwVP8IH74ZwijN3Ph8TfPGpIEpN
	 NbtSGJch3gXktn2qb4LyQuWWVspX09EL3Av/RI0nhFMk2RQ4xa9VeUw5bH3h5O6NCjZtF
	 uulLZX8/muu+89P0g7ItqtXRDUR1ejPV5j3dQjnKZNh/ySBO0PaEgCjpyuLnC5RIUdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep7dtvk2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90173606A322
	for <netfs@lists.linux.dev>; Sat,  5 Dec 2026 20:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90173606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep7dtvk2
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4ea3c5afaso14357977b3.1
        for <netfs@lists.linux.dev>; Sat, 05 Dec 2026 12:39:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503151; cv=none;
        d=google.com; s=arc-20260327;
        b=mCWrafVm3hcMPpVHZXfqqzdFbiOUcVhzptldjQMmisG3HJKht8sWhfDiyGke5yQiYo
         T3MS+Fffiwt0cHhWJD84AsDYrKSdJyycSB4h8CYQ+JbU9aZbho6K2xkB8NfYlutZbVZ0
         vvx1pboMkzPBqrLWydAYuKFtprP8/iX0zWsyHZ+lna7VD4S+AXNKNeiTysiTKobKrUfv
         FFVT3JkV5d0m+lJTbdfQBbMdsqawYScyRldexsNlaw2mjjVvMmCnKVbqWKEEiaDA1rTQ
         1LC6wWs6GZiFeE46Z550wuHIbeI1SBnepfkKz3mw2fzJOYJcGTv4NuKrVCze5SnzkLhL
         sc1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        fh=qhGzZKYupLQogtD4xEFjdRagNJ+UgdI3elrtEm0iEsw=;
        b=fXUhF8EwdIE+JzlaCEx/iU2PayNATuG+76vPhXAswdTtD8jdOQJTxk2uVw4UcDDG+Q
         4XClOOpJve1v6G6sb0BwTUVn+rvYoQi8xm9ju5DzOmc7Wi8Y66rZsgOT8RNd+huqIB3h
         Fk2yGPfti4XoeCtDNU3qSO/PcfXgX9vxy7/L5edzc7xs9/0SqVb8NWf86RNToUmSN/gl
         ktkJLG9sCnVJgxBOC9n6abuYnDTOjDRsktWsHaYuHNVgDb4GkaxGAnoctbRi5DZla30y
         sRB+9oGnYFA6sBl3CBBsE2WLbVNnJMx4+kowS25VRacu88L6mKTStkj4udnQ9yR9WEse
         SmDQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503151; x=1797107951; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        b=ep7dtvk2byZedm8Mc2Fh1PeukNfgKnd4nB9zBxGaqh23Rm3B/uuWKpx7QiBgwF5mKg
         SqMYfXTjrbAKU3TdQslTFeW4GFVkIEiHFaRA0Rk37bMj4h4SEaigvEeR5D2iJZf8nt1Q
         ln1SSdeohm79KpzdU6sUZ3RHCPK/e5ir2M+XY3IEh+/qvGeukhXIpiivO6EKIAjaxcQu
         dB0WeTFXVAV74ncHLgA/FU4oswXOXMf8gSVRnc5JEiVuoomsEbxdw95Rde9PG9C8dLka
         i5wlcX/IM6/LD3B4y1+4GtJV2Fm2OU4Yl/lPDmNan1uNK7rVVryV3NghlEQJoCgWftDE
         QjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503151; x=1797107951;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        b=F2MUBZ9G33W09NEmqj83HzAxm/ldjb2OTKa3UvqjXqvHDphDbpi5bQLMEtydz4JVIf
         5Kbd7X30FoJBiJEojMZ1hM1EU7OQZXGeOCnjFY1m7bzWAScSLb3N+KhFe3sRuCTgl/hv
         JssIIxNmy26ltzvOwnWQD2AxfY6iH5i09FmvdEiGRAi2FbPSZYBUVztBoGmTzssgS1Eb
         Oz9XZQ72YBrllByrCANMPbzp2HcSKtp81bSSHvhJyFhPMAL1rXWKgRfUWETBPpKW3qv6
         1GRN7dR/frYJBOwlusmn2o1Ou5sBqCz/nj/pwUagS7a1ixac+3qmkDotIHC0uzDCxK/c
         tC1g==
X-Gm-Message-State: AB4q+uGGTEsMTCB4M1NLjnev4yNn4APeNo2KUfBWb12dUaBwR16fXG8C
	odiAmVfKCfqRqtvW3ZjScJ3dX3lrXtErsMB1vPbiAYFDXSOfFOb0o6gj0zxjwlBBnnfKhxQqzLo
	oEYUkJExFY2PKC8cZsQZRJOccsXBRkehS+wl9ijk=
X-Gm-Gg: AZFdTZfYxoUgMEJq+FEkgOlJgiZv12CPrCEhBcsci7T6XTb7S0HHgUsA0uWaPW7xoGm
	iKTh0dnlN9Lj+u7NQoYYZFOQXbW+9Pfmcde9VQuPbzRSc66rdNE/c9BC160HIIsJnYqphaDLj3m
	ee9ycqxtrKRB1DrmMT1aeS19PwHZ9h2BFvL/DQa8YR1WclCr4IkelcuEvEoA6YYLo4YHuy1lsTF
	2ITLRmxLe++/KwiZrI3YvDZFISGNsFfHhOXkoO5FEX3w++d7cnX0feN1Ej9PD7DPnZYsVVKQFp0
	Uu92wpy8kC1eZK3jjwgF6BhS0aBxn7Y1MQaM4inwPVj/YaV9UgIT9Ld7p6x7P9rJftH4uNo1bwV
	D6CelLuZY5OXElNjSkIXm988p8nwxVF8usAM=
X-Received: by 2002:a05:690c:60c1:b0:8b4:d516:f855 with SMTP id
 00721157ae682-8b66064f1camr24718607b3.26.1796503151571; Sat, 05 Dec 2026
 12:39:11 -0800 (PST)
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 5 Dec 2026 15:39:00 -0500
X-Gm-Features: Aa3M54o3qELVCzGVJbVFwiBDAevXyHHujgwBXSDtA2R_-kSQtKJjOzD7mT30Kgw
Message-ID: <CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com>
Subject: [REGRESSION] CIFS buffered write returns EFAULT under memcg pressure:
 6.9 works, 6.10 fails
To: linux-cifs@vger.kernel.org
Cc: netfs@lists.linux.dev, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

CIFS buffered writes return EFAULT under memory-cgroup pressure. An
isolated two-VM reproducer passes on 6.9 and fails on 6.10. It also fails
on 7.4-rc5, the latest published mainline as of 2026-12-05. Is this known,
or would a bisect or further tracing be most useful?

Client results (Ubuntu mainline packaged builds):

  6.9.0-060900-generic:    PASS, 10 GiB, fsync and SHA-256 verified
  6.10.0-061000-generic:   EFAULT after 4,505,731,072 bytes; repeated
  7.4.0-070400rc5-generic: EFAULT after 4,598,005,760 bytes

The separate Samba server stays on 6.1.0-54-cloud-amd64; its boot ID,
Samba PID and configuration stayed unchanged during each comparison.
Failing clients had kernel taint zero and no OOM events/kills. A return
probe captured this on both 6.10 and 7.4-rc5:

  netfs_buffered_write_iter_locked <- netfs_perform_write: ret=-14

Reproducer:

* Debian 12 client VM: 16 GiB RAM, 4 GiB swap; copying service has
  MemoryMax=4G, MemorySwapMax=4G. Dirty ratios: 80/10.
* Separate Debian 12 server VM: 4 GiB RAM, Samba 4.17.12, XFS target
  throttled to 40 MB/s; dirty_bytes=134217728,
  dirty_background_bytes=33554432. No Samba memory cap.
* SMB mount: vers=3.0,cache=strict,rsize=4194304,wsize=4194304.
  Samba: aio read size=0, aio write size=0, smb2 max credits=256.
* Copy an actual 10 GiB ext4 source file using Python 3.11 and a 1 MiB
  anonymous mmap buffer. Source reads use O_DIRECT; destination writes
  are buffered. Handle short writes, then fsync and verify SHA-256.

  systemd-run --unit=cifs-repro --wait --pipe --collect \
    -p MemoryMax=4G -p MemorySwapMax=4G \
    python3 -u /root/cifs-repro/copy-repro-validate.py direct

After failure and close/drain, the still-mapped user buffer was readable
and matched its source chunk. This does not establish its residency at
the failing write. The 7.4-rc5 run took 110.2 seconds including drain and
validation, used about 5 MiB of swap, and left the server healthy.

Originally observed in LXC copying to a slow SMB disk: 6.8.12-43-pve
passed; 6.14.11-9-pve and 7.0.14-24/-25-pve failed. The isolated test
requires neither LXC nor that disk. cache=none and locking the application
buffer allowed full copies in the original setup.

The version boundary aligns with 3ee1a1fc3981 ("cifs: Cut over to using
netfslib"), but this is not a same-config source bisect and the commit
is not a confirmed culprit. Relevant CIFS/netfs, swap, memcg and LRU
config options match between the 6.9 and 6.10 builds.

Reproducer/setup scripts, full kernel configs, result logs and traces are
available on request. The reproducer reports failure in its RESULT JSON;
its process exits zero even when the copy fails.

Please feel free to contact me for any additional test data or details on how
to reproduce it.


Regards,
Roman
