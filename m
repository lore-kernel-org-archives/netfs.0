Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647497;
	b=usQ7UNvgLKMypnmGdhn0AoVDhC34CyPrSWT7vUK6nvaO1VXRaeO+duew+V5tqTynjfaJ
	 k8ffM7Gwj4845yQemmC6HDaMNpM9nibLpR2d+uBcmnvH66zOaULixCPe+ziI7i171zk+4
	 c+VqFLAczxIG8QEt6pyP3yMkVxSgiEMEz0Btw7tVtZG6FJDQKg+oYvdcAqyn4Rn1LInoa
	 MA0WqI3EE1MoInpyGw8XbPsbzOZDr+TOR9kaDhtq4pa1h2qtPKTCEZSAshL08R1Iz+EH5
	 +mCiV6i5jNmI9yOKiPliQkfWeM0zI63kkzkU64YHP/rq65gJ7kq1G9TOioyv89xif2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
	b=H0K49vVHLYuL8kdvc8IXQM/YCxw1nbtg7lQ4DzSruK5r+9uwEX712RaCxwZejheQZgrp
	 WQcbM+loXfAv8IEsiNgV+kPeIkjYSAlAj0K9Yyxj2GX7oX8ZQ3pyqI41haD5trFyeF2U5
	 ErpJLlDk8DtS86/Zb2VwPdmaHUU5xruVt+H/pUecBX6wq3f902UOdmsrU1k7m+hj3ADWP
	 Qe1K7ASf/rOsAFuT8N3Eg2GT0hUH6m48nJxNShvc8H/EzlSRiIhZB6bA0s5lE387zMGfq
	 Z0IV/YMVg5Sz35k50q+etnpHgK97yG63Ta/Snt2DMepTQAOSqrA7F3BTZ82fXaUdVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvfLtuTs;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F43C606A32E
	for <netfs@lists.linux.dev>; Sat, 19 Dec 2026 02:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F43C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvfLtuTs
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921d253bb28so23264106d6.1
        for <netfs@lists.linux.dev>; Fri, 18 Dec 2026 18:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647496; x=1798252296; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=RvfLtuTsBOxDVLCHGLspUSrsfKgsB0JvBdm8K+v9/Ch3AEDczYfeF/oqN+W7Y0zAzv
         XBxz6GvtsixLQXhOTaFhjlt6ix3pWqs/WCA46wFptGBglkFexkIHxHc2gg+oCfcdbSHn
         vwN0JLzYXIav4wlY5wxlUs1jBVgQSpCquouOQCjwULhSlJP0F3aQcrP7UyR7+dL6cUlQ
         +Wz9C1a1WorolPr/qBwM5hKOhuzeqylLFFlNp0kfValV9khtnWhcYzNccdJgy2qaS37y
         BY6k3BCdxoQxMmRRwCKpOJuD5oPTf4wc+Tb70wcwPzRMDwPi7FgZprxm+kKWKq2lUWki
         8KCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647496; x=1798252296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=0TdzS8vNm0VgaQbZWvdKpYOBE4VRpfM3U3/4bR6kqPeTCdXRGCQzsNgkW7+QHHEfQv
         Zo3APsA0buaADPWYmtUOK5L4qIp+oyaTFjGVEcwLlLAual1ddW87oc0cIIM8kMxV/u/3
         Q032sx/8qcceoaJ3MBJb1xBKRtViRb1b7fDi7YKB64oQWRAySm0YvsCBRXDyB3PaNs2Y
         OM5Lstr2Rqo8vJuCO/D2NqLkmdhGAHHt/YWoc6frCu3wXJePiDfzuPLuOG7Q3gMjEYLH
         Amt9p3iM9cwlu3ghcXlbO2go49qIh2MzuXk9EjG4sklN2Q5t47uggKXul7I0XwFEoUFE
         B4Zg==
X-Forwarded-Encrypted: i=1; AL+hErEl+DHvfFiEUxLL/djncshrBF9WvmYwBDFJHzCclW05/d+v5OhA0dQpyk4m+7PPb4r6C4njUw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHBX9tOsYRtqeSThAD7R5akm4JFVF9mFJX+AX7u7oZOLx7tlOJK
	XxsGnT0sBidu4ukyF1xbS8VbrzuRzHFwtOhY6XtwSm6NQw3185LT3koL
X-Gm-Gg: AZFdTZeJ0vyw4BX3Ghk34fb9Rbrzgt56Gl4JZGjSTRGIbyYK4utLdaf/DXQu9gxp1/3
	xfxvZRcPB89b0ZCIqbT31heiF2Ayz2DgXjtTWHfOqKJkQMgrLPkvLZp8b8TlwJX2fA6NHkXuPPf
	3QPQNyTKLvzPfhGfWTBVDzug4zErNXgWftaKCCSCb91YVF7QpYdYQEAaLaAo+NmI9NepSOJS1t8
	cCNf3zrSXTBOZnRDcE+P525cD8Kc0S1eOVuurhXKjRXGH66B6+r3/g+LJlhkvxQhOnh2Y3j5OdE
	sIO7RL82Z0hokQ3doNAXJsQqj0dZaa7Qxw06OwI8LqJtzktPrHmlXxQzCmIQSLi5zfh/6QjlEQl
	sOndEM48B5boCedPfz9GNnRNaYNuCYigcjEB0bh7nU33EwV8inyZZv0mmJPMV48FwljLmHqmbuV
	1BInUf5x/u6/VkGUFFxmgsZgWDi9+pvZUutHmc/D4vQyT6SFmA/tBnzscqRHOTGjVvGbWzDNfUx
	UVAzZbdw2OFthKJLSBpX5iaYzxJd+fgyoST+xVByiN25q0PytfhmfJu1V14Gva1f03gfETGXwns
	UaY6ZOM+T3/Ra9gBDVBN3YjQIoUJdEVA4NGcx/V56fvRLdPpKS220eHWmMEJZbU/0gXcOt5BvYK
	8I5ImKD2cm9ds9nEYMpn4T100XQ==
X-Received: by 2002:a05:6214:e8d:b0:924:4116:8098 with SMTP id 6a1803df08f44-9246ed9d01fmr8955666d6.37.1797647496260;
        Fri, 18 Dec 2026 18:31:36 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef227cdsm2829876d6.16.2026.12.18.18.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:31:35 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Roman Rus <rus.roman@gmail.com>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
Date: Sat, 19 Dec 2026 05:31:33 +0300
Message-ID: <20261219023133.45-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

netfs_perform_write() faults in the source iov before grabbing the
destination folio, then copies with copy_folio_from_iter_atomic().  The
faulted-in pages are not pinned and can be reclaimed again between the
fault-in and the atomic copy, for example while waiting for the folio or
under memory pressure.  If that happens, the atomic copy can return zero
and netfs_perform_write() returns -EFAULT when no bytes were written in
the syscall, even though the source buffer is valid; retrying the write
with the same buffer succeeds.

This was reported for CIFS buffered writes under memory-cgroup pressure,
where the write fails with -EFAULT after several GiB while the mapped
source buffer remains readable afterwards.  The bug was introduced when
netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
path since then, while CIFS only began routing buffered writes through it
in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
the regression appeared.  On the unpatched kernel the same race can also
end the syscall as a short write.  The failure is reproducible on 9p with
concurrent reclaim of the source pages: write() returns -EFAULT and a
retry of the same buffer succeeds, so the same mechanism can explain the
reported CIFS regression.

Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
drop the folio, reduce the chunk size if allowed, fault the source pages
back in on the next iteration and retry the loop.  Only return -EFAULT
if the source pages cannot be faulted in.

At the minimum chunk size, retries continue until the source pages stay
resident or the task is interrupted.  Each retry passes through
balance_dirty_pages_ratelimited_flags(); when that does not return an
error, cond_resched() allows the task to reschedule.  Signals are checked
after acquiring the folio.  A genuinely unreadable source still returns
-EFAULT at the loop-top prefault when no bytes were written, and partial
progress is returned as a short write.  On the same base kernel with this
patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
the invalid-buffer, resident-buffer, fsync and readback controls passing.

Reported-by: Roman Rus <rus.roman@gmail.com>
Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---

Roman, could you please test this patch against your original CIFS
reproducer? I reproduced the same failure mode on 9p, but have not yet
confirmed the fix with your CIFS workload.

 fs/netfs/buffered_write.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
index 42ca521fcad3..cab03444b9d5 100644
--- a/fs/netfs/buffered_write.c
+++ b/fs/netfs/buffered_write.c
@@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 			break;
 
 		cond_resched();
+		continue;
+
+copy_failed:
+		/*
+		 * The source pages can be reclaimed after the fault-in above,
+		 * e.g. under memory pressure, in which case the atomic copy
+		 * above can return zero.  Drop the folio, fault the source back
+		 * in on the next iteration and retry instead of returning
+		 * -EFAULT.
+		 */
+		folio_unlock(folio);
+		if (max_chunk > PAGE_SIZE)
+			max_chunk /= 2;
+		goto retry;
 	} while (iov_iter_count(iter));
 
 out:
@@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 	_leave(" = %zd [%zd]", written, ret);
 	return written ? written : ret;
 
-copy_failed:
-	ret = -EFAULT;
 error_folio_unlock:
 	folio_unlock(folio);
 	folio_put(folio);
-- 
2.43.0

