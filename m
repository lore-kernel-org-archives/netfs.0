Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544631;
	b=YKmUuhjJekbAag2kPJQ6rlBhjf9wvh0WXclYe2ItkIEepHdZg9uW4MOiN39GSLAyBIBf
	 tqLqpg3qZ4hLi9AcntY9Fh62iNbhRk8X7VKTNZM/fHci45sbrgQIHXoDXAjC5I8T/2c2s
	 IdLbqBJXmD3f/6518Gb8oRzpUFlVdHdhel+QiRaF3U7lUC3YLEgNMpjvBQkoUYRKZxVVi
	 /a23kzQhGFOCzolEDF77T4Y9iwsRkWtJ3nF8HcIwqHyK5HKPrOYrA8no+tG7OUDwFMHf8
	 v0/nz+3g4HoygnV6Ceh0msMyjToTC0JaiZTYVngADZ3H9hNc941uJHkuO0msLvm4xbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LUjYdoSC0dPZS9zEKgT3BkrTb7t+60RPkdoLG0eUb14=;
	b=2vNRlSKNgyZatod6k/Ew9eqfod04jxGRX5eD8o8BkJBid5YE/iJPMhfYHA0mr9qFFj6p
	 EXdY7Dh6c3TKe+KOZmA6pWnUKuDXCJFo19fGae0xwAihs7egSJEWnqYojICQvLDiicEW+
	 CEccL/1mktQkDZqjA969E/Wtl9KbLK8T+gbEuGXl1HHF+khDvWCSSHvYbXpqmpmnTXsRG
	 mOBT0YLg9jQzstm+URRNMTB3K24+UkyHF4TBcfOMv6sOBHYDttqDpaW+NnYZxb8yp0uay
	 TLqxg5Y2gWixuVd9jiUNtkgQWwMyGhdWKywPQ34IM6GyHQQ0GUTVzUQNqLLkXqkfQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+ZAtD32;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777C6606A31F
	for <netfs@lists.linux.dev>; Tue, 29 Dec 2026 11:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+ZAtD32
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so2438119a91.1
        for <netfs@lists.linux.dev>; Tue, 29 Dec 2026 03:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544631; x=1799149431; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LUjYdoSC0dPZS9zEKgT3BkrTb7t+60RPkdoLG0eUb14=;
        b=z+ZAtD326zh7cwUrO3TXrF7P2s45w5SWMXhA+8exOOt93DqyzoCRD5HSJq80GD8XkF
         FpKYSWgleM/JXb3SH0mB5qEz5YZ1MtW9Yf7v6IBsDl3YVF2KqPg0Upi6/38di542OqhF
         9+kSwnZKkax1CerBI3+3pMgWtc5RXYRj5Mvlgcu+WFgqLOs1+nk/B3gaMnGQMr+CEJXW
         jU5jANcWFssVrpm+J5nJvA3HAiqFfMHb5RVQ78uQixqnMfTjQNMi01AZ8o5nshVuN1nG
         MEZcjISZP/xnjV5+yTWIQ4Ewo9NFjzKTQI3Tlti180fKri2Xbhd/Wix1I2rg9QiHVyMU
         OUTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544631; x=1799149431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LUjYdoSC0dPZS9zEKgT3BkrTb7t+60RPkdoLG0eUb14=;
        b=AHvqh7ZGklehNH5W/8/+vVK9f7+acONAfbDFiGKutxmxILnJ55XNbs6U/XibSXuAaV
         OBiiZHUkvWCouHiIWOW0J6cQEAaX7mANhENi3wWcJGmd1aJgtpwnyDTjL4L7FHEiwqVd
         ZyhcxX1rE4nZ4G79iyEwDaOQpXKg65UbDKfRB0bwYzy+XFPuBex+y1IaAFygTqpE8Owo
         sZly6Wz6F/rGpvDAaT8WB9OTAmLTWzgZErZofF9PZtuioAHH8RkYDUCgzBv/iGuwdf12
         melwPA4jyMxDX4uRQjtUm29Vg9SFqB+htY5JfVBnuawxRX/TClbtnZh9qvpQDGKysdQ3
         chrA==
X-Forwarded-Encrypted: i=1; AL+hErGsJUqSUa/HI6voTnWMnak5DeY5A0s3uLW3peOqWz+qsZMkYlHmSQj406s7Qv45eTZ+EqUM+w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGN3eLuA2ARegFvjFXZX04mtgxEiRnBQ1V9/jMK+9jexdMl7xin
	EwEO4trMg/tmlvuX+Lm3T1rUiqoUeBRAeLluE3VKdeX7YrsggJF49x+D
X-Gm-Gg: AZFdTZc1bPP2aQMAiaVYaaa781TjjpxR0AxGd/daMs7sLCVZ+hGjjREu+agYKvBjdD3
	kmjDgSvCCC5NPbcKBBrwaZzYjEXkiejd1kOtCCFpwL45SbtjgY2W9G02YwB+1SA4eNLlpTR9dlb
	ls/3OJhcCJb3RBHPQt/Gk/r7Psf3QwYmPnbwpPPc5vr6Sh1frFGix5qLUHDxdD49+9Rp91JwxMs
	yxeh3f8jrww5isNxTHmjBDrlhtL/bUnAp1yiRacw8WT9S56XJtnaudKqNpv5y4lFA5YxUoeRPcc
	iIkx7sIaj5haA3ZZdQly/v/vKAFgR9eg4rxL9Ysb37c9UCdtSeeqNCK3SWRBLgmCFSukr/lhDQu
	1eECG+iWOR/U+VqC534se365GMpekinpGSd89LIx3vyRJzo223rEn0XcJrJDqSKjuZECFfDhO8v
	+hoeqokQBLFz8MV3P6nijdjbLCJIyKhWZsujxosuJHr1hQ/q4HqMZ1DURfymyIRRmB/spRdfz41
	zw8j0peb6lqRkLlD3lrp+QRY0SYXq9R3DbOo/rBkNXLoskmlYHzQlTmXAxfE23xqlBaqlRjYP5D
	WB6m6qFwo4iOA1P7GpPCHosaWdxy0GemtTZDpEWcpDVYUdQr6PyfCywvLjvqrqWnmUD6dxiH40Y
	=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr12686338a91.10.1798544630550;
        Tue, 29 Dec 2026 03:43:50 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm50839630a91.10.2026.12.29.03.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:50 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	netfs@lists.linux.dev,
	Peter Graham <petegeeg@gmail.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] smb: client: raise netfs zero_point when server EOF grows
Date: Tue, 29 Dec 2026 19:43:45 +0800
Message-ID: <20261229114345.695032-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

cifs_fattr_to_inode() only initializes netfs's zero_point when the
inode has I_NEW set.  For an existing inode, it updates
remote_i_size and i_size from fattr->cf_eof without raising
zero_point.

If a file grows on the server while the client retains a stale read
lease across a disconnect (cifs_mark_open_files_invalid() marks handles
invalid without clearing cinode->oplock), cifs_revalidate_cache() takes
the CIFS_CACHE_READ() shortcut and does not set
CIFS_INO_INVALID_MAPPING.  When a subsequent open or reopen calls
cifs_fattr_to_inode() with the new server EOF, i_size and remote_i_size
advance while netfs's zero_point stays at the old size (for example 0).
netfs_read_to_pagecache() then sees start >= min(zero_point, i_size)
and fills the range locally with zeroes instead of reading from the
server, persisting even across fresh open() calls while the handle
remains open.

Reproduced on Linux v7.4-rc5+ (d14d00a5fea1 plus local KCOV
instrumentation, cache=strict, ksmbd without durable handles):
1. Client A opens a new empty file (receives RHW lease; i_size=0,
   zero_point=0).
2. The TCP connection is cut; the non-durable open and lease end on
   the server.
3. Client B writes 700 non-zero bytes to the file.
4. Client A reconnects and reads the file (including through a fresh
   open()); A sees size 700 but reads 700 zero bytes.

Note that Peter Graham's pending patch ("smb: client: act on a pending
mapping invalidation before caching on open") handles the sibling case
where CIFS_INO_INVALID_MAPPING was set while no read caching was held,
but does not cover the stale-lease reconnect case where
CIFS_INO_INVALID_MAPPING is never set (and stale write caching across
reconnect needs separate follow-up).

Because zero_point means the server has no data at or above that
offset, any non-readdir attribute update reporting a larger cf_eof
directly contradicts a lower zero_point.  Raise zero_point to cf_eof in
cifs_fattr_to_inode() when !from_readdir and cf_eof exceeds the current
zero_point.  Raising zero_point can only replace a local zero-fill with
a server read of a non-uptodate folio.

This does not invalidate folios that were already uptodate before the
disconnect, so the tail of a cached partial EOF folio can still read as
zeroes.  Fixing that needs the stale lease state itself to be dropped on
reconnect.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/client/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 2027f951d..d72140565 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -234,6 +234,12 @@ cifs_fattr_to_inode(struct inode *inode, struct cifs_fattr *fattr,
 		clear_bit(CIFS_INO_DELETE_PENDING, &cifs_i->flags);
 
 	netfs_write_remote_i_size(inode, fattr->cf_eof);
+	/*
+	 * If the server reports a larger EOF than netfs's zero_point, raise
+	 * zero_point so netfs does not zero-fill existing server data locally.
+	 */
+	if (!from_readdir && fattr->cf_eof > netfs_read_zero_point(inode))
+		netfs_write_zero_point(inode, fattr->cf_eof);
 	/*
 	 * Can't safely change the file size here if the client is writing to
 	 * it due to potential races.

base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.49.0

