Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248238;
	b=o7lWGLCDcrMeqyNqNp0eRple/TS8PHUouu632eJSfi5Een0GilNvm498o7jqKweRy3md
	 q6WaLtnkUgPlxjkztXIyUNM7W+//KV5jYikIwTlt4i87Td093yZuCt7Uy+Loj81D6rdhn
	 SaGytAJyJYCXB7rSR7vm9sL5lxYuqbxHCRVRj7WEkT9bkyNHRV4uTa4W5Rf+Ur9269D5i
	 KfBljXHt+YuYzI8sSNHSWQ6f5tmUYq73aetx2QiI3YIwRBHF9lQu5HeUtKIZPDfNsr9sw
	 B3lDxHELwqqWoCmKrZpTI6r5kmWC7IpiZeQC3xZSudiOO7pQmxkq3nZtPV0DgO9iI8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
	b=yBghrHG1lwqZ+WtKe9D9AwBnHkaxob5V0Q332Ja29+Bu8vArc6unDOvELiBMHlHTDb/i
	 0smHT+3+xWNiiwo1mzvt/MVxH9VSLHjcDSJgdl8RLqKQ1VXoEEgpwIk00mgMjkPC0xJJS
	 il/aPEUG7SjPJH/aDUzyQvf3ZcaBMYyyzGxmziZ2sI534dtT1pRVsD5hD2n4OzCPtVV5k
	 h4TRe52xez87J46yfB/PUdnF2SDf7t9eTTQ7Vpkk4C7vDlRl1q3fXIUeusn4pFe0nP9Av
	 oBtX3m/EhjlL7EnYPxdbEZFrp0jxG8CXXyPso6mWyLxlKOzvbrZsEZakWBtUGTOPrjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MYAf3iyY;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433E1606A322
	for <netfs@lists.linux.dev>; Sat, 26 Dec 2026 01:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 433E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MYAf3iyY
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd84544573so26301225e9.0
        for <netfs@lists.linux.dev>; Fri, 25 Dec 2026 17:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248235; x=1798853035; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=MYAf3iyYPCrlhVj8M2vqA5FOMwzIdXxD5QOMfHUqZnce0Ldj8FkXncMX+YnMEy0E8V
         +/wdQliZwWg/kGLPHzBplHTD9e/uSvnyrX3w62CHTt3Ln/Qr6AgWw13C6hK11ZD9wry0
         XzZJMPe7nrt0SdYsWy2AkiVDpTJE9e0CfCIxQFGm0YupSTXJM7LW26JQCRYkq3fYvDgl
         JIoQxtUStcxlzEIVMV5cRhOsQS5s4ldMspklc7h9Wthb63ibYUcESr4XtGBmcRN2sT/k
         EyOTD3BzVCTn137Pqp3w3ajQCOswJ2h1Rw3oHEwwAcX4qjwGIISrzhhkijjNR2mCft/r
         tBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248235; x=1798853035;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=sPf72p/eaV2h93PkgwznE4kZ7POSt3nmLQOj1VxzcgBsd6TZJBaIAg0m/TDicKBvfK
         LARpuB+zhk1yMmlvIEnvNFY0DH7IeXs542w4RdEoKbKhIIJJUm/d4jV0aBdgRtzxaXQd
         NxGhtxcWp9al7fa1wWAywmDZ8W+v/2a40KWay5SCKHbf/23WVwOPRyKz1gNLpgaQuuEj
         RYzMtdiLTTvfGA6AqIQrNGhz4YzcCAoXvzOAdW6Gkxz06SlkwTAN7w8Aw8pD/2C4x232
         J9j3JHy/4/yC2Xz4tjEtgUy6MLLOUHnqLeHfED6dIYx5StodO7JV7xgv8DJq711j0Xz+
         d8AQ==
X-Forwarded-Encrypted: i=1; AL+hErEzEM9jHZPQH5B5sRy9jzcdnSknfY7V9RedGaW1Eq29FF+wi9BzxdXiXWS7Xe7hXFOVWXSLMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHCu6ytyZqMCt2O0EQwOBscRYCiURsM+E/sAgGEYQMLfaYo4hit
	jsq0BKYE+cRI/PTUlxC+vpOGSSSqT2khmykpVRAuYTXs7A+gJ49+gsTOf01bIKUOUgg=
X-Gm-Gg: AZFdTZdWkEKyMt7bQVs09K+kZToowduRZ8He7vhQaCyjSNYJhsgVhHCcrHqUGZfKjfz
	z+cjFyXuXXRllcm/1VRXhho0KesUGSFTpKr1YVK9XG19kEoUyAywVKZJQw7sT560+UIxuUU7ZA/
	XXqZxfypr9OHTGcO8QS3zq2uPaDGHf3hq9HmN4LerJnxKJSUTQdKEEuc5L10qMn/RZRWAmX0Lw1
	5qLDlXQJKnzacmBVFKoOMtq4TOqiOX8JVFlW79lSMP3e/1EnA1vtcNf/RtMpdARtr9aaQSaHUb9
	FE3xxEHNcIOfxnAyYo5jtxH5sRETIQQulmdwK3k1zesttSX4pqm7bXFgk3jAoFvfUWnvjLAaJ00
	GaBhC+/UnvV346C6o7r/T76qoiVLOGs6Q8tBEPUENO6QsgdbGof7OBkRxDJMdLCkqVwvoAWq2fh
	EQymRa7FBbg9w6Wd6f7w6JvDX1keACOhOj0r6wfb1541Bzm/3zQGpWoC/l5uPlctHlCmNC+/hIO
	maG/o6UKP8atTsDOdrenlWik6nc7bwvK/UBVwhha0TBYWJp7ZJ/3dUwG81ubY93pAHaT/UAUppv
	ez4YXbduZMsRPHQMapJKdmJHSKAHUlumwwGcLts5ft32UGigxj4Nw7BIhkPfLRwFXFEL3JZIpOW
	DFdCLXXf9E9Gg/GgqeyB7Me4mZd7AnQs+1QHidzH8sTSEOvTQ53ehWsSQ8TEzU/p32ONcSObfSi
	6FTwP/HEJJ6o2X+e0xmvAupvjKdA==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr231439795e9.19.1798248235106;
        Fri, 25 Dec 2026 17:23:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm132417575ad.70.2026.12.25.17.23.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:23:53 -0800 (PST)
Message-ID: <790426ed-e323-457c-b8e2-4704cb74897e@clyso.com>
Date: Sat, 26 Dec 2026 02:23:47 +0100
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
Subject: Re: [PATCH 00/11] cachefiles, fscache, netfs: fix wrong data read
 back from the cache
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
 <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

On 12/25/26 4:01 PM, Markus Elfring wrote:
> …
>> ---
>> Xiubo Li (11):
> …
>>        cachefiles: fix the accounting of parallel copies of read data
>>        fscache: mark an object dirty that is opened for writing during lookup
>>        cachefiles: record on disk that the backing file got a hole
>>        fscache: report that a write to the cache failed for lack of memory
>>        netfs: read from the server if the cache can't be queried
> …
> 
> How do you think about to sort (and group) desired adjustments by subsystem specifications?
> 

The patches are ordered by dependency, not by directory.  For example
06/11 (cachefiles) skips the xattr update for a cookie that is in use
for writing, because that object is marked dirty on disk, and that only
holds in all cases after 05/11 (fscache).  They all go through the same
tree, so I'd like to keep the order.

Thanks,
Xiubo


> Regards,
> Markus

