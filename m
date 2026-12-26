Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248252;
	b=XlocL2gWDisfSLeMo8d1pI0bbVOtarqJkL1HTaDa2He8MGpBhHec6QsYfcOepSi0mSa0
	 dBcAIKZRhZym5pidZF3a7OlglaY9QjoBeQ4b0+pM+/HsZVQn18NHdeYP0VsgEDJ9LTpCp
	 RtUR5+yCMwLG0sZb5zDMkTRttj43ZUwwvKXPdmbPfrf8Wlxx0W/BvaUO7wRGwwycX8dEJ
	 4wDjtNF9M7/YHOBwBwwtMABlmTTC8Q/828ayMb4q2yCzWH85A3c2U8AIzESw+FTWu7DTl
	 8npoNuKTO8hC26khDK2ttmwH3XkDd9UV+ow1SCXKIGqkIA+4NN91/EqmCw2si+HKWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
	b=I7k2C86M44/PY9GhXM+7Z0qzFeTLaQ7mScELBVTjWrA/+WyxtdavVPGHyjnO2ykbADTR
	 u/FRYgeDXedgIF/BaaJX1rknj19lzV6ZMy1VUqTbs0ePOsghgwnW0PF7MihSMMtQMThCI
	 24uP4+wwDg0At2Ig67Gw3VUwtYQCNczXCcf0pyQTrfnMPCZJtwuB+fLjz+V+g7kbKm9hm
	 XzM39jD39v1ai4nJMfSVkWrGAx7aRu9BMxuMnLDXAuY86CZmZf9ushuBgJ4VnI3kXRF92
	 vVgRMiM/LpsiPtHrLM2Rd9H9keipALxD82INALgJiK2/xjOl2Vi8BBMExHMt7BSDjlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=HP+1loHX;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDE6606A31F
	for <netfs@lists.linux.dev>; Sat, 26 Dec 2026 01:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=HP+1loHX
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so27879975e9.2
        for <netfs@lists.linux.dev>; Fri, 25 Dec 2026 17:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248250; x=1798853050; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=HP+1loHX4ae5pzX4nSb61Q+MDvOaauSU1tw+9Ap4jDpN3WHt9ow0DZOQmSL/XHEBo1
         /AlAb+7kXceof8hg/bsBm+ZUNclD1rSVtFwbLE7M3oDzdoLxHdORK3OvTVZmpSxBvcS/
         1wyP+Gwpb+3FqNS1zMGgs/ikGyGV8nLPnhqcI2AN+lubC4U9e2Wv0QQO+NofEY5xsWIS
         1vJUtpEaRkzC5K1FxA8r8jpqZr15HiqbVqjwbcakFSwb5wmaHe1vxW/mpdRpZqUTAmz3
         gGjmqXZpbjJ5p08UFGhdj4IKPYy+8P/ZmpY6Pn9MPwt0lJwY/fn9obtimNWKyekfyNAn
         Ku/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248250; x=1798853050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=LL/Ka9EidHtHePzWrPjE0/NcvPPaE4dSP+H/whuORbZmLzYN9CLZyvp+xIL/nQkZ6S
         GCGQfJlEQrH2dfsI1Rs0pm+nPt7SkWYTuIgNLN5fFMXchgYk8r4dYsclOyK2cG81FRdL
         J4/eVX1IOc1oP4fBf+o58giuvmdJ8fYbeLITIcOgtayxG6KmMU6XD9l4sIp8USf2ObCK
         Vq+EMVe+nJO0wDc/eITv3vUIQqqChF39LMKfxDl/b7PbxKlC+YDFVU4d8aWvWw50245/
         OXcR0ynUdoITyeI+5wLnV9tZP2SjfcVJK9umIVYety8KvmMoD61LLR2N9j/Wy4gE+ajF
         C3Fw==
X-Forwarded-Encrypted: i=1; AL+hErFSlcW4uVE+SQpcCZOS84Ds0q3GQri+W3SWkfGJBvp2nfrC4KV4siJg9X8QUoWvou5ER1NQfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEcgp5JuAJ7ddzeKUeMqNRA9DmcXntCY/zUTQsYgxai24pB5k3R
	zPvW/ldmcG1amXcObZtthxcwsq/IfX1hGfrAtYJKfkPwOceaHGiCzOwi6bbSprC8ygo=
X-Gm-Gg: AZFdTZffzqfwn1rWwbNWCmJWl0GCEaObS1hLNTUOT31npgVIX9kaMnt3x8dM0poED2e
	q81oOTPkfw00XwbFivABcAV4xaoG3U7solBgcFLVQBuL2tQy5xbFWQyNAQ6sE49+UiCaiVEteYS
	1DqNpPDnFX4FdGhKxwf/Cwumj52onbq6P3MGStk81kWLuBJZulPetQgZo/q74BflA++t6WKcomI
	G0sx+1vxqN1AJ4oNdjcWwCD3q3AxK3zQYi2I8hrGaYveqFFhXzuEztfCJXuYUKrv7nTVNb3d2Dn
	sxh88pAkoEJKBCs6FuwGucHLPnF2lKH0mzlvB42afKFCyx/Uj+NcF6hCe+2zLyD40SV3T1bOgm7
	63k0F5v5HQZPm8osdWnlj09+o2ds8Uy+BDBNcRV4Wg+ZRAkMBCSTthWtosR2MP7BIRFEjJjxVM3
	FExbuvUie26V5YnDGf9yimPXJwiJ1a/RstEaPVFF8/sY+Dk4k+B+OwmhPH23QYPI1m+e+zguRy+
	xDnK/Ilw3wJdBFbIn8fgIBl6yNLhPnm0CEFk/1K+w64ByKGwS4meB2519DOPfZPs5cL0AC9/pYw
	mJDY2SXI7iGApdmxNQ5qS1RIIHwdcWJkVRTpzugzo2zD5CfTnLOlhb+yWcJ8Ir82F4of4LNY4+A
	TgFf5sIC3Qlb1NrXSOKe3j6vJrMd02CImjETWKG1WZBsNy7TS6lkdq0u7Hcl/3m8gHGt2MeF+9e
	kSiKgKGMBqsxzArmxGL9iPXqyoqw==
X-Received: by 2002:a05:600c:3b8b:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdcf8913cdmr198171125e9.5.1798248249995;
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17714248a91.1.2026.12.25.17.24.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Message-ID: <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
Date: Sat, 26 Dec 2026 02:24:02 +0100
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
Subject: Re: [PATCH 06/11] cachefiles: record on disk that the backing file
 got a hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for your feedback so quickly.

On 12/25/26 3:10 PM, Markus Elfring wrote:
> …
>> +++ b/fs/cachefiles/xattr.c
> …
>> @@ -264,14 +265,20 @@ void cachefiles_prepare_to_write(struct fscache_cookie *cookie)
> …
>>   	_enter("c=%08x", object->cookie->debug_id);
>>   
>> +	/* Don't let cachefiles_note_hole() replace the marker. */
>> +	nofs_flags = memalloc_nofs_save();
>> +	mutex_lock(&object->size_lock);
>>   	if (!test_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags)) {
> …
>>   	}
>> +	mutex_unlock(&object->size_lock);
>> +	memalloc_nofs_restore(nofs_flags);
>> +}
> …
> 
> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
> 

I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
exit, so there is no unlock path that a guard would save, and the
memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
scoped_guard() anywhere today, and the other four users of size_lock
take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
shouldn't be the place to start a different style.

What do you think ?

Thanks,
Xiubo



> Regards,
> Markus

