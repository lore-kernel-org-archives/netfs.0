Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868704;
	b=yn8ZenrPRexASOccd4owvz8d8dwAvhTWYLLi1rpL+Rw5t9+Lfahy4+fB2VnLzhMwOdqu
	 cYqCmmUdlWWBxQc2U4cC/8RHEwLahhpFsi8aygPNt61pSEiFjBYjcxkVoxCv/wcEsD6Jp
	 4wXQromg8+ezLO3FBPeLUMmZikKh5DQ8SR6NS2zmqC1XUoWJYLAJujn57FzRVpzr6sU7l
	 uTuCKH+UUtxxksRHHuCNRk9OoUuAnvE7m9Jz6a9hGwIzaQPqPuiPOuW4w6izMHqobtY67
	 9sG/OJlFSIpdJC8vq4dkiP+rgL3G58uyVSfTRcmww1mI3dERYa3z33rOje8mu10tckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
	b=1hWBlGGASkVHRY4wHANQha1LSXl4b5xg/KhygaO3y24+XoCr3D3rSNBARRsOPj6U2BHl
	 R2w8XQcQBuW7bmuvsEceaq/j543bK+7cSegwtJXAAixfSGo45rCbGVjwp2hz4+iN+8c3z
	 jWmJNmYNY5KLUP2uSaiXpBzOmtno6KzhZK98zTiC7Eit6bXRjg7nAarTTaSwrf3DKkvyk
	 NgxeH5+2bVYbObZzdoTNskUuObEJV+iEeda3Z65fwyEwHjnwUzhMwtiXp94dOik14HtAZ
	 c2y+iE/zgfc6M+3vuq+hv5KfvmgX3IiI/mbAQwqwmg9peQCOTzm8jLZxv/SJhePNdHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig8NYopz;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643E6606A339
	for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 15:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643E6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig8NYopz
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56c646b924so389701666b.3
        for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 07:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868703; x=1798473503; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
        b=ig8NYopzDmtMVLhAwInzBsm/B07+9tttZLazri0SHKtD2HhfKmCnpyWIGn3jGEz2pb
         0DU/48NAPKSEIpBs25c9e5HWDpkJEk2Lec8wbP3+bN/8k42H7KyHyzCHquFlxr5qChdc
         W4v8INWo6bpdcHGigXrWAw/fqZ7BZ9Gse4StYYl+YP2BYPpr7hzKzxCcuJcniDWi+EtC
         ktbdcQwyuroAvSv9lJGAdEagWIi4BgkbkRF/uJz1Pwst4O8gsXFEA4zRekiJEsd4G1G8
         Bg9uaSu7YUmSwhQgC84nyAmSyCbSF5w9kUaKr9YUGaePGJ5WENELwNeFjm7EKA76Si8g
         Wx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868703; x=1798473503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
        b=bjRybZG3aXRyDUVxgPlGXO+FN1G5a7tiqt43F+cMKHXHOc3vBxExod1TrK+g9S4OFm
         g0FMJ+99Zugux3FE5z4ceTmPYZFWkUsR4RpZMsQI63fsID+j1SScRAdadZBi5vsQFzWj
         AD+Lo88lZTTkJazKDKa5eSp3icVty1mwSG/7ff/mV9MC1o6301fn3XFIZh4h+vFY5BYj
         FQ7+Tz4pY8UduRNsy2cwlmvz8evxMSAih+AomvhSAS+rpUIGOw29zx0uNMe/af+4I7A5
         GW0hAzhh0C538i5Wk0htFgaXSB7EmAgxG+duZwAueLwyh61u/AJgzxxAlvkhVVowqp+P
         PvKQ==
X-Forwarded-Encrypted: i=1; AL+hErHl/BCxZTL78o+NLjEDyTTPElPy0AFEH8QCUJT/fAoKjT6NgI+IDq4hM5XKE6rnRQzIP9JG4Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHuedIL/BaIc/JyEJ/t9v6FIwVkLKbbGLI/gsQ11ATlpDzRen+1
	r6BOMHIivDVaJFp0MGrsNo0zTWoIRmfqVBgRgT7JDCiPpqgbuZCJpWeo
X-Gm-Gg: AZFdTZet1vHiCDOCHJiriOWr1COOLg1aU0tEmjpyHKCwAbFrw/jIJ8QtzKI2poRMoXM
	Lr2O7P6avo3pE7MdVhvMRLtvrj28sHX/SS9yYWUsuRAknH6JtP2vCG2p/XcK/8weehrZwj68wxm
	uYjSRnuNPxDIw2CP5sJhfFeIERpeg582NEm+M6dvPhwM2Vm9yBttItYbd/MKig97ZvKTIZfx0eV
	RHFynvtz4clzm8dJVu6KtEVd+MaRoxdOjJCjvFDltI5JivHG5GbQTKu/JwYOaVBb9Oap8m9t8by
	tkQuxdTkVd2kdbQcJCZs0vNN9V5kMqvOFpmWVa6I4QjACEekqMWieu1yk5sXIhymPMotOFjL7cl
	G8sgRsWr5hLrnMqv0dlqQrqGuj5syojv0NZmVKiUYUXPm+vA2VyrBHQlaDw8YNTH9U+o+8MFFCi
	HB0qGTh9/5AByY8la/XVuz+AySPaKkP5PTomaKK2ROitIHM9UY8xC8hPg/rqCFFX3+/Cl75nBzZ
	tYGoqfxcO2TxObgrhFALeTj6DTkvXAZ0+cA/nIN2PegATq/AZYmgdmvylZrl4ntWrUcP1WQrKXi
	Cht6BJ/4rdVz1ffbFtLiOCgE8GzkOUbdvkasod+vqVT18CA01J/uYPY9Jt9ck3T4mMKWvfpnJuN
	NMDR0nujPzJKclBFZEbx4AQHQQ9f+GAfB0jyyA60qXRMwKfwqtrqAHalEX7cPLJnlXQUHmX+Szb
	qnZ+I8wR37+G2jem816YRLPKPeBr0FHzcvzEuY5t8Y79arJlTSyCXNQUE0QA3zTu8Z/jqkHCGK3
	8LvI/t8/+6OCCTNxDTz
X-Received: by 2002:a17:907:72c5:b0:c52:55ed:709f with SMTP id a640c23a62f3a-c599c20a6d9mr468689866b.5.1797868702655;
        Mon, 21 Dec 2026 07:58:22 -0800 (PST)
Received: from localhost.localdomain ([181.116.95.254])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm182512166b.5.2026.12.21.07.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:58:22 -0800 (PST)
From: Taras Yanchuk <fotofiles@gmail.com>
To: dhowells@redhat.com,
	pc@manguebit.org,
	ndokutovich@gmail.com
Cc: rus.roman@gmail.com,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH] netfs: Retry a buffered write if the source page was unmapped
Date: Mon, 21 Dec 2026 12:57:41 -0300
Message-ID: <20261221155741.58242-1-fotofiles@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
In-Reply-To: <20261221153947.57381-1-fotofiles@gmail.com>
References: <20261221153947.57381-1-fotofiles@gmail.com>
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

Please drop this patch. Nikolai Dokutovich posted a fix for the same bug two
days earlier, and I missed it:

https://lore.kernel.org/netfs/20261219023133.45-1-ndokutovich@gmail.com/

That patch also reduces the chunk size on a retry, as
generic_perform_write() does. Mine does not, and the Sashiko review of it
rightly points out that it could livelock under memory pressure.

One more data point for it: reclaim is not the only trigger. On mainline
64d0b2eb8742, automatic NUMA balancing alone made write() on a CIFS mount
return -EFAULT with plain anonymous memory (6 of 8.9 million writes in 60 s
with a shortened scan period, 0 of 10 million with balancing off). The
numbers for "patched" in my mail are for my patch; I have not tested
Nikolai's.

Thanks,
Taras
