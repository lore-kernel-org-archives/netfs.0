Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832259;
	b=ZLu5bQT0xDvzloMQLi+TmNjdhIXgFDrMXpxEdjEG/KBQAd2ndBmzlyVqvnYa9pE4+GYN
	 0PJDomeH1FX97WgoSPD+ppxnZhTGE25tPU3ENSCSFgq6fB6tlydJiGFj2+n2ExbUhClVy
	 DUKpV/2t4P/iVQEdWiWyZbreoKPsdL8KBf35YaXZU7vvdNrKeCSYMP0Kav2Qmu+I+YYof
	 oRoaug11Vmmgyn9AhveLsYW9yV5jguO0bshOmSL9Og7vaMuLxh4Ln4QalfUb7kF39lHUm
	 FZg2E+zmAiw2wBtzVdXe6hoNuWOUc0d9x12DWfw5l228vbYVAk053FJFaIkdz0pKksQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=BfBUOFgbxXkheV3iN6ahWqh0Zy4zbHOb8c9+PM7souI=;
	b=HgWDaf8GFGavviqWRsWszBwl417i6MvpdGw/azsoD6Lg5KUxIRmwGiGhJdNun0cTIguQ
	 jXQFUgZUxBmHKMqKV6w6HixvLekx7hR7VNMQ1vCfri9rAFj3l1pcg1Rk1vyeSV73lLTpj
	 +vTbZa7yXETgsuBJINHo316Uozp+IQT7KEPLAvlRVFdtd20rPxey+hk4pDa8rzJU0LS6A
	 UvgOqkPWeJxCGIgMjQCpzuT13xrL7I3z4ddWlMC7tSyrL6e7CxEX3LGEhJ/7+t47T+iG5
	 WUzWE2vpG4W+QGrf2bmPVDsy0uDYHjFHH8h4n08TZ47benC7vPO3n08Wo4gdr8mv+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="L7qxYo/Q";
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6847606A32D;
	Wed,  9 Dec 2026 16:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6847606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=L7qxYo/Q
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jl0xs14X5z6ZK9;
	Wed,  9 Dec 2026 17:03:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796832225;
	bh=n6gIXDKVGnRnRBrvP2hK2SYBpJ9syqYH7fY3CYHrQMo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L7qxYo/Q0UsJgffMWXJyDSMnt7r261sdRNCopuUluvUYi3c9rA0xU/Sq+bisx9PsZ
	 b7hJdR3975cLQJCUDzbcRCXiPkp3rcDlRlKM/4H2HdMs3J8k9etduo8T8SbWjbj3+I
	 7Vh3dPi89DQl4FbY1jNDRgKM5BfzsucmeAaRxZcX+Bjck9CUezW5ydc5aE+kGOPxr4
	 jMrZbPS8VwMigOJ30VOOjrpgJVqMbyumRwTOEfPTO1L04z9/gbrlsoSRALLsidpCMK
	 yR11NCJAPSLt06FJEa3P8+1TPZVYIwaYFo2MqRYzWIzqUQdbeqCNNCDGfaQlrfqGJR
	 PUjqR9/g6Rx3Q==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jl0xs0L3Sz505Z;
	Wed,  9 Dec 2026 17:03:45 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jl0xr3Qt2z8scM;
	Wed,  9 Dec 2026 17:03:44 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id CDFA85F8A8;
	Wed,  9 Dec 2026 17:03:25 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <020d5369-e9e7-4c87-a3a4-9192d5be1e12@leemhuis.info>
Date: Wed, 9 Dec 2026 17:03:25 +0100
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
Subject: Re: [REGRESSION] CIFS buffered write returns EFAULT under memcg
 pressure: 6.9 works, 6.10 fails
To: Roman Rus <rus.roman@gmail.com>, linux-cifs@vger.kernel.org
Cc: netfs@lists.linux.dev, regressions@lists.linux.dev
References: 
 <CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179683220611.92717.15548063335861975610@mxe9fb.netcup.net>
X-NC-CID: b1el1/BGQmsdanJ233YqlzrgK1PtjUsja2CgXYUOw1uH/jmSudg=

On 12/5/26 21:39, Roman Rus wrote:
> 
> CIFS buffered writes return EFAULT under memory-cgroup pressure. An
> isolated two-VM reproducer passes on 6.9 and fails on 6.10. It also fails
> on 7.4-rc5, the latest published mainline as of 2026-12-05. Is this known,
> or would a bisect or further tracing be most useful?

Nobody replied so far, so unless this reply triggers some reaction from
someone with cifs knowledge (I'm not from that camp) I guess you will
have to bisect this.

Ciao, Thorsten

> Client results (Ubuntu mainline packaged builds):
> 
>   6.9.0-060900-generic:    PASS, 10 GiB, fsync and SHA-256 verified
>   6.10.0-061000-generic:   EFAULT after 4,505,731,072 bytes; repeated
>   7.4.0-070400rc5-generic: EFAULT after 4,598,005,760 bytes
> 
> The separate Samba server stays on 6.1.0-54-cloud-amd64; its boot ID,
> Samba PID and configuration stayed unchanged during each comparison.
> Failing clients had kernel taint zero and no OOM events/kills. A return
> probe captured this on both 6.10 and 7.4-rc5:
> 
>   netfs_buffered_write_iter_locked <- netfs_perform_write: ret=-14
> 
> Reproducer:
> 
> * Debian 12 client VM: 16 GiB RAM, 4 GiB swap; copying service has
>   MemoryMax=4G, MemorySwapMax=4G. Dirty ratios: 80/10.
> * Separate Debian 12 server VM: 4 GiB RAM, Samba 4.17.12, XFS target
>   throttled to 40 MB/s; dirty_bytes=134217728,
>   dirty_background_bytes=33554432. No Samba memory cap.
> * SMB mount: vers=3.0,cache=strict,rsize=4194304,wsize=4194304.
>   Samba: aio read size=0, aio write size=0, smb2 max credits=256.
> * Copy an actual 10 GiB ext4 source file using Python 3.11 and a 1 MiB
>   anonymous mmap buffer. Source reads use O_DIRECT; destination writes
>   are buffered. Handle short writes, then fsync and verify SHA-256.
> 
>   systemd-run --unit=cifs-repro --wait --pipe --collect \
>     -p MemoryMax=4G -p MemorySwapMax=4G \
>     python3 -u /root/cifs-repro/copy-repro-validate.py direct
> 
> After failure and close/drain, the still-mapped user buffer was readable
> and matched its source chunk. This does not establish its residency at
> the failing write. The 7.4-rc5 run took 110.2 seconds including drain and
> validation, used about 5 MiB of swap, and left the server healthy.
> 
> Originally observed in LXC copying to a slow SMB disk: 6.8.12-43-pve
> passed; 6.14.11-9-pve and 7.0.14-24/-25-pve failed. The isolated test
> requires neither LXC nor that disk. cache=none and locking the application
> buffer allowed full copies in the original setup.
> 
> The version boundary aligns with 3ee1a1fc3981 ("cifs: Cut over to using
> netfslib"), but this is not a same-config source bisect and the commit
> is not a confirmed culprit. Relevant CIFS/netfs, swap, memcg and LRU
> config options match between the 6.9 and 6.10 builds.
> 
> Reproducer/setup scripts, full kernel configs, result logs and traces are
> available on request. The reproducer reports failure in its RESULT JSON;
> its process exits zero even when the copy fails.
> 
> Please feel free to contact me for any additional test data or details on how
> to reproduce it.
> 
> 
> Regards,
> Roman

