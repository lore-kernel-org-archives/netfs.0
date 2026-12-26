Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283425;
	b=vJJ/VLWkriwqn8miEUJUtKDKSYrz2tbUxlZWgw9yxNOpfihwXd6QsUAUPf1UGmU9hDvO
	 LslyMQ4eN+VfytbnVFOEYF9HjY7dqgUdZKfR2k5W0XPo6Nb/S8BZByR9/3CIPdtENZ8Z3
	 aAADIXwr4CbqV/feeT+/e8BIv+XggSKdgDdaoZRsSDdOvb6UCN0zbjBPtdrDDwAgAr1Ko
	 AqafWecFptEx08Xu+CVYiE38cm69KluMlPjLFVeRDIktFFRIBzIOByBWsr0N26bxqv3yz
	 nPtEeNaSf9CLOIZal/4vuadIPBwm700hNLRnIARQDl21jhNGiWvnCZQ5X/OgdIlER5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
	b=dPTBBkHBlbNrAoVQnP1/O0N0g2gRr9w6jaNx6eUZbQAUmzYl+QhcDNyKDq9ls/q85Zy5
	 gjRQ8ybM/pD8wetCT7Yln4tgKJkE/p0/jW9dummy5vSYlenC7i2zJxAR5sx7XAryFNjxs
	 THCxfoNZtKkI/VFxpcI3pLflKy+Vf1oJqPJOJZli05K7fMn3xKzzSyVTGbGVWZGxiN0hQ
	 POZs56sPE8QA2fS0OpUHhuUGDTm70/14tFDgmeO3AZRyPyIqe68qy+1ixsqjmIDgZ5NaS
	 1XWfJvkKpkRf/HKlFh0nls8BqnyhjQMhIMfEF62puuYcnc6Ched5Prl+B9CFDVqjl0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AC9606A321
	for <netfs@lists.linux.dev>; Sat, 26 Dec 2026 11:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AC9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so5236266a12.0
        for <netfs@lists.linux.dev>; Sat, 26 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798283417; x=1798888217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=b8LKgJ1HM9PF+G/ztS57MHZnW9MmYZ1h6Exs272tF5JitWnFe81Nf8lBvivVGIy1JV
         b63A8XjzVKZ+BjaJ56Lgojb/SMRckuk0u05JFUHv4xkTsEdxB6Y5IREGbLTrrrW27k+O
         HVf5oAqg/dcyMzmbaBLy51aJKPPztKEPA4YatUKemM3tBbPHDLPblPN+k87IJCc784UT
         OjP8vxX3QBPWutMEwlz3Gy8VqAfy4ewGBPCKKucHcb34Rp6U/+4y8MRcoEIn9Zxuo0U5
         I+WGho96xfqo3DYvjoeXxNcbx3a1k/qZCuWhX1mQ8qmHECrfvaLGHQmMb8rMDPrxpskG
         R0pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798283417; x=1798888217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=Ql8nSC7rAe5UqZnH3IEikxGakOr3K6BEDkSpiFliIbzNf0BHN5TfUmP3tCxKatapQ7
         AOLikUsHj6IezQSzpfeghp2TyLoEHWeWSQQGdqrFr9fkM0ZihFEzO6xrnp1/Qopm7lfG
         uMy4plTtuCAPYKYvSqNM10XsxiIk4jpaf1oJ4qb/oehiW8DMDBs3l8ZIr7ZzCSvPXNxM
         q7fQXr7qMzTUZQjE36EgovQDpxykwKcFzZaAh6/h8ccEuxqUuaBSz90rsogIqbxIN1M5
         yUwdxoOvrIUzNMTHyuCJRkuPvidayDt/Qkkr/Czj2Q/2g55Ay91euINm8HJD8tQlAmA6
         3MhA==
X-Forwarded-Encrypted: i=1; AL+hErGSIOQgbpu7jMiBGreD/e1EUR6lIMGpJPEFIp5CAciWSuGYMccDT3STWRfDcfVwPiLjLoaXuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxMdBq83QsnvnYO8HMv/4MHQ1+AYiQXHd6AKBtuuuNWHNMzf+8
	01ArH1HkJXxPWBxgPfdRcY3kTIIZtGcZO8/qEpRMeTJ6100F8JRrwq4KPq0r91bPkso=
X-Gm-Gg: AZFdTZf86398xW9ceuBrFG/4+oJnx74mlouIQ5LC4KWh7e2qUnbfcalPhPT27IelvLY
	fiIEPH2o2eUE7Bt7UfDTWeXTScNdVXo5kl5r/zES/z2FF/ejmn236aWVI6wrSeSBEUQgSnfRPTR
	g4CQ4E/TcYLvQ7bu9dMfPQorxBQb0JsSdln5so/x3GOPuUQ5MB7TJEXH8HwpiG9ItqODzyaqZ7E
	lMJZW1FvbD+Ff+P8kRw6YOOYTej8tKo6ztstJIAQlThOTSIX46aExs4CMP2oEcIM/XlHMheBdSA
	fkBM+Q46kUPK+M27gbayKf0I3qldZmgl260CMrFGRSn/ucVlNvHgn9El0944PLILhDtugD8bDFV
	SHDNpu6XxnBHPGU7Duj2W3NqaxaiAtGO3w4Be6rSe0T+8nOOWssqV22vzv7g0BCprwvbAnoD97O
	jmMUiaQqz+Izxt22z2dMUcDdm5nrfeJNdBKHy19TXgUp3u7/yTiR8iWQx6b7fUQUR70WQJwOGk5
	zPWv0At1Nq4yfsu3AbNnAHIJ2DLe+ym1RnwRJwRVK9WB7Z7F3O6RURej4n3CgR1V81iATNz5Bul
	AiIvrpZT4C+6KN8gNd/y8D1njf3WtVKS9olyY4AwtMaWwwVwBaTv0TLGR9jF/gkfVukEwjtdA9H
	TAcCiaCt0FCp3D+QBokbl+/FtuEE/mFKo8v+FghuLiEDPHpbBZWSVkBg/fyYGmY9xadaBzFUQlv
	mT+hXx
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr7074335a12.40.1798283416837;
        Sat, 26 Dec 2026 03:10:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm16562033b3a.26.2026.12.26.03.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:10:15 -0800 (PST)
Message-ID: <bc20bce1-33da-43ec-819d-051b5b2ec79a@clyso.com>
Date: Sat, 26 Dec 2026 12:10:07 +0100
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
Subject: Re: [6/11] cachefiles: record on disk that the backing file got a
 hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
 <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
 <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/26/26 10:00 AM, Markus Elfring wrote:
>>> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
>>> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
>>>
>>
>> I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
>> exit, so there is no unlock path that a guard would save, and the
>> memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
>> open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
>> scoped_guard() anywhere today, and the other four users of size_lock
>> take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
>> shouldn't be the place to start a different style.
> 
> I hope that development interests can grow also for further applications
> of scope-based resource management.
> 

Sure, possibly this could be fixed in a patch followed in late future.

Thanks
- Xiubo

> Regards,
> Markus

