Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709683;
	b=U0QvTZfQB+I6Qf6m+9Pdu0CBpZK21PL3uhKxUEoU4UEDSZdUV0ZY0c5bV7jbvt9MAKOY
	 pm9FWmerPqDV+kzXZQ3NlgkETwdtxMKxadFgb9WvSg8tstEppllTbl2kUfEIS4NTDDpa7
	 kdOTt57k01uah4Mi14oebQbFlyaf+K+fN6E4OXfQBdPs2FWiyJo9jqGyeugLkuau1Az2I
	 MBhO2vPDfxj4E1uL7YuW7KfYc93zC0jpwuSBI2UYkuy/YSaFgXIwGScn4krNuey0vuH98
	 Gf0bx9CT2VgxXRwclHoKGCVOvDp18z6PNSk1raPteqoSMg2mHR8WjuG67mT0mV+oYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=SxaTuSRX9H83h3XBsBLFaSx9kr7AwgS0JHvuINpemz4=;
	b=vdfL2oc2cxm2KQUqaUnC8Nxv/kprz5T8oyQUXVM4uEkrgrDIe/ickPs1+2ea2AmDVc0P
	 Kpaf+OebDB93AZh6zzfFHTO0aWUjgbuMa/oSDIDPh/9NLE/U4958r3/ciVV4PhsQvK2LF
	 O6DSolsuAPJ80VfIDRaD6ZjkqfinSVthfqnXVaYcEpBqcst6VTLYHMZpEmEfXL4s0ryRF
	 iI5PVy1dzc9IcaBYGQLoTtWCp/mgixrXTtwEh4H77dGuniYjAIbR26Mnhf4eOZYqWPGL0
	 R9Zgz+b3s/ycbWzYLNsfldHGU2dk7lMl7mq8aS8JU7rETOMrCV7NrZlycMJrhz0MfPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="dT/wxsja";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B17C606A683
	for <netfs@lists.linux.dev>; Thu, 31 Dec 2026 09:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B17C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=dT/wxsja
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so54187855e9.2
        for <netfs@lists.linux.dev>; Thu, 31 Dec 2026 01:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709681; x=1799314481; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SxaTuSRX9H83h3XBsBLFaSx9kr7AwgS0JHvuINpemz4=;
        b=dT/wxsjamo/sVVA4GtlhqRa2mN/iyuA52ucgngBbLO/tTth4aHwhXAb7ijGo7dgJjK
         jlTspEzbx6rmmvZFICFUqtqoIEoaV8zFi4F+YHnM83MJJ6WXz7onMUmjNmtQv78kmxeF
         XB8DIRDWGxRFsSQOwCNG43xg19tdPO4EOrQG6xVuLFEtPlMu9LbtL5yIWRdNWjC/yQYh
         NoJ1q6vJqd5DDlp61HZUGev3KkU8rkacqOmKKFkHiJ7vPMqx+mmjM+Ap9/TyYg2xbSzC
         7vnKJleOwmWcIQnep+99tIY15wLohfZn710RCQ9YpKjDXYpCl/t6A0sov+1dyP9p+ap7
         iIow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709681; x=1799314481;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxaTuSRX9H83h3XBsBLFaSx9kr7AwgS0JHvuINpemz4=;
        b=gFzyzbPZmrDcI2S6sysZ3TQ7+SfULKqlAQq9RON0OnnpwZ/YnNyHrxM1FB9kxRv/UC
         cOKsZt9EZKwCs9XKhBFRhdsh/GoLXsUa4r7o2ileJhnOewRj8cH7nvHmG7ZOVrMZuIS2
         s6c7CGh/AGUSbB7x+HHJODaJZu3cgiCuIY78nDMIXxbLTNpOQU8YNhQlyqg08BSPWgGq
         WuvH1a8X8FuoGulmMkpGsOKYHfgRlfh1W3QUq0NJ1u2hBXRJjehgSPCVvgIm0ofLCGNI
         5THn2T0x+7/8Kjx4ACDrI38TsIPqxxfP+5aswROS63Fd/PeFPc3YQRhpHq+0n6wSZkXO
         J62w==
X-Forwarded-Encrypted: i=1; AL+hErF6E0WKy+sMZZ5c/GdEwDdpqhPOmhgrj0N0+BHjvtD+7ZnfjA1GoDqOg6UjOuB1va2GpXJIPA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvoJCVcfUdBb8hMPmEdOyYXcloKG1ZmprAypM4v9QiHmZx8hQ5
	O7q+lkQLmE1VfF1iNaN/auo7LRgp92Q2aZ4fffO6D9xwcPFrp+cDfVSZGDxP3Uz7Y0I=
X-Gm-Gg: AZFdTZfBeowdMtJEFlkK5k3wXnl62DWAXBwTjKgOCajLWpxP2CyfM3KzMbmR1QWQKN9
	hhd9ku8byI7nR/T67mbjiMOq+cZjPeP8g++Qi6RAL54owq5u84TUWT2THOA+WbvETmtosab0mUs
	LC0pLPGt8/e2VjLpOtMJdpX8SUSxyYJe8iOcSQfguCtwnHr+/gXvEC/NnO8syKMZTSxmYkKQ0Rd
	0kwXffjQjhu9VVUoKWojhKvEwjCR6wqyPrkim5ZHoRdWrzoER6f7iW0CwE2hL9LTHCg2ssO2mWA
	Ct9nA0b71/Z5dX5yKIj6YMzZzirbtWuZZzAyil5oWCvq2OF3xXW3IxMshjdx8JXkw4mL3MP4go2
	XhRCidTmSLB3TXdpQxdUEKbnVfbXkHmyKsMkY5OEZmWApiJ8udeitHHXEMa1x1h6uITED79y+3q
	0jOqMa2ACSmq82vUmm4G7K0oOfv5i2InS1vFJkkP/sJsKah2j8SDkV1grx/RRnvSbhgJE/bBnbq
	T8tTUnqqsJxXU1s2kLyvKcHrg0TVytis1ojBGMzhj4WcXvoilVDk5Mh8NSme0w3Y7DtLnCibZYy
	YcEEkTKtn5dVGWUiCA4fmbPb79UknjDRgu9ENik0ag==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr465912725e9.24.1798709681230;
        Thu, 31 Dec 2026 01:34:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm23073218f8f.22.2026.12.31.01.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:40 -0800 (PST)
Date: Thu, 31 Dec 2026 12:34:36 +0300
From: Dan Carpenter <dan@pereq.eu>
To: David Howells <dhowells@redhat.com>
Cc: Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev
Subject: [bug report] netfs: New writeback implementation
Message-ID: <azYhrI-Ghms--Zug@stanley.mountain>
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello David Howells,

Commit 288ace2f57c9 ("netfs: New writeback implementation") from Mar
18, 2024 (linux-next), leads to the following Smatch static checker
warning:

	fs/netfs/write_issue.c:335 netfs_advance_write()
	error: we previously assumed 'subreq' could be null (see line 331)

fs/netfs/write_issue.c
    312 size_t netfs_advance_write(struct netfs_io_request *wreq,
    313 			   struct netfs_io_stream *stream,
    314 			   uoff_t start, size_t len, bool to_eof)
    315 {
    316 	struct netfs_io_subrequest *subreq = stream->construct;
    317 	size_t part;
    318 
    319 	if (!stream->avail) {
    320 		_leave("no write");
    321 		return len;
    322 	}
    323 
    324 	_enter("R=%x[%x]", wreq->debug_id, subreq ? subreq->debug_index : 0);
    325 
    326 	if (subreq && start != subreq->start + subreq->len) {
    327 		netfs_issue_write(wreq, stream);
    328 		subreq = NULL;
    329 	}
    330 
    331 	if (!stream->construct)
    332 		netfs_prepare_write(wreq, stream, start);
                                                  ^^^^^^^
netfs_prepare_write() leaves stream->construct NULL when
netfs_alloc_subrequest() fails.

    333 	subreq = stream->construct;
    334 
--> 335 	part = umin(stream->sreq_max_len - subreq->len, len);
                                                   ^^^^^^^^^^^
NULL dereference.

    336 	_debug("part %zx/%zx %zx/%zx", subreq->len, stream->sreq_max_len, part, len);
    337 	subreq->len += part;
    338 	subreq->nr_segs++;
    339 	stream->submit_extendable_to -= part;
    340 

Commit 8fb45a934661 ("netfs: break unbuffered write when
netfs_alloc_subrequest() fails") made netfs_prepare_write() return
early on allocation failure and fixed the caller in direct_write.c,
but netfs_advance_write() still dereferences stream->construct.  It
returns a size_t, so I wasn't sure how the error should be passed
back.

regards,
dan carpenter
