Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615771;
	b=EMlSe7BLwxh0b4BykUTVnCkaetKDpcCSaoA7pb7rfS6fsqjdiTrZhEsbxl/bZtlipI5m
	 0Ttlz0XCxtZrcELMxRi9XtLrbQ/QXYJCV1fpceFDBCvqPaj3l2TOSZeJB9JvEzcpYDPmi
	 p5OBu/J86nV3svFBfYV4vE8sVKW6OzJL3OWBLbfQOCNo79If80czN78K1rQtXWPTJ05Rk
	 kmT2x4xpu/LythfLGl2SZbmO3UAw+6lzMDY0XPTR2af9iPsTb0iJ3l2UvDecTvZ52z1CM
	 1CZAa9g85Tnsie6v9rfLAbeZ7pm/mz8/1AB9xXC2sNYF4xN5hzyzs9BfF0hmsnFHN2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615771;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=3owsSOJxPv1UAXPkjl0zDZ11Z3Z76QgP24uoKPE72FwAh99gnrF2VNHNrffcLA1eAs/a
	 P1xVf+f0p3LU+GOKf4u9/Ke5r9cy4ySrmGqhpQJsvBsbZGIBGlRh45DY8D/5a+9Ig18fC
	 dK9ZJHfhYcZQp+Se8wpd28uvigoH7VSX7T46rexu9Lwtkit8oCmgxB3HzNQEA06zrf64x
	 XMGW17ljGOpcVeDATEDR0gVquIUKVTGrKgDpakFxJCIcUHZt/YeCIe4OZZxu+4wnK/SiJ
	 /GTlV664cUQeLF6inAoGWID0rZ3wYPijIOSIj8dxHcdAr4Hn7jeemL0y0ZKPqut898Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XHESzmUr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B069606A338
	for <netfs@lists.linux.dev>; Fri, 18 Dec 2026 17:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B069606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XHESzmUr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797615770;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
	b=XHESzmUrjHUY8gcWmf0BVOss3uhdq0sD6yiEgwJj1p373f+P8hcf4iv3TMpJFi8A2dkdyH
	U2Sh3DzWvMmYVTFR6sFfxhmjrKw/76yxJmEIWftNTnV3yJGfIA1LSIo698sKZknl/axJKS
	wvTWtTOHvCYTjYRfIP4yy304jffPbJU=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-180-73H9wKCFPH2NFcUwoRCOgQ-1; Fri, 18 Dec 2026 17:42:48 +0000
X-MC-Unique: 73H9wKCFPH2NFcUwoRCOgQ-1
X-Mimecast-MFC-AGG-ID: 73H9wKCFPH2NFcUwoRCOgQ_1797615767
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c56be92aaabso92157866b.0
        for <netfs@lists.linux.dev>; Fri, 18 Dec 2026 09:42:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615767; x=1798220567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HLg7uqxcbypa63QYt1ksyAQq78agwOyX8mNB2vj32Zc=;
        b=b9OAZy6EQ/17NFH3V4INg27bU4vVJBfbhTrcpWMvuzgF/YKYRL2xxYf0/X3zLim14h
         VbchYDNaUVFvsWN6KrO74g0V+37TDjC7Udkcne/lRCNNugyC6p8lk+VdQZxVwI1Tka02
         D9cCo4G5lpTJrpy9/TOAb7bLSOCr59eqX/7KhZvk1y23UCuDXpe3Wbhodx1ly9AYOmEU
         5oYIKQ3As6qKNLAuLCoqGjlKK4jZGGj1aY20t64g8kUjikQRT/piVOgbrQEenE9S+RXb
         KMMyCu/nvQ1jYX1QsVhUqHJee/J9z9KMamZdpKEMi6zTy12M5KEsoaMW+SCPDTF/xwwl
         Hz1g==
X-Forwarded-Encrypted: i=1; AL+hErFyDADCgfUB6ieNhY0fRZAJkwZaTtY1hi0Uum/SYv29y/jO011AppWYb3NCR3cke99EZngbEw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEycQr4W8qyI7kG/NgywDh+E0bt6yTmuEPC/it5phVGve0VIUaI
	+mfzeD33YxuSbnqexeFSwBUVWwld9tu5OnZhkRLW1Mcs+KXfZWErCMEfCjbSOn+fpLIkMkz9lPU
	6eh6Li4dc7nGqErreZkoUgjWF1m1OozVV6dnwcrVQM8SS0drWKCMDtA+y
X-Gm-Gg: AZFdTZdZLAx9WbXDfUBrWbNDzjFyH01Onc30pPkTvylImbnNSSW+Z6kMY2fauTxiKcY
	9ZVoFn5drlMrvIgKJ7LamUVilTFGh8BNMZaYN6vVNVSTbZf1qgfjTM5ra9DTj8S5S1dIHeSNQvC
	boctB3JfHTAmagMwqX2e6nY5LE1KaqTUvomON9IbX70sN2y+xKMNmS7ckdELsBQhzfTylzLtW9i
	/jIzobB/+PTOIo+lfqFbRnB1pJMvXcFipeiCExQiF9O3ACt1syqbTYei9XNuTxpp9lZN7f3OxRq
	ruXo4/qzqHX5jsinZpkIfUsBSWsoQZX4lASGYu2ikEpIg3m1JEH9fPg9lt7LeH34k4+5hszFp1I
	0fhk9/RQeEcGlPtcGP/CVnGNid7oIXTOf1bbfDHWAlLpqrh10ury0yqqMecKuUmw7BIYkmZHsdQ
	qs/HfeN+k68bgkLrihSIAJqH2cgVtJluy0urYFAldZ3CZw/QShU5INh9QsPI+qi67/OzawtBNEI
	79aegZn83mr6RkwycxYCVIvqZYSpdNU69/8qWMI8HQGUOkD7MaG1txDPGpR2Ls=
X-Received: by 2002:a17:907:d27:b0:c52:6fa0:5f1d with SMTP id a640c23a62f3a-c56a3782577mr465340066b.35.1797615767323;
        Fri, 18 Dec 2026 09:42:47 -0800 (PST)
X-Received: by 2002:a17:907:d27:b0:c52:6fa0:5f1d with SMTP id a640c23a62f3a-c56a3782577mr465338966b.35.1797615766968;
        Fri, 18 Dec 2026 09:42:46 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm149257666b.58.2026.12.18.09.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:42:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	netfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: continue a retried netfs read from where it stopped
Date: Fri, 18 Dec 2026 17:42:44 +0000
Message-Id: <20261218174244.4044342-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214-ceph-netfs-retry-transferred-v1-1-d254a4a71bbc@clyso.com>
References: <20261214-ceph-netfs-retry-transferred-v1-1-d254a4a71bbc@clyso.com>
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TEW1qQ7oNale8cPai6tbhXdxMbEVivu5cOWKcF0SFr4_1797615767
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
