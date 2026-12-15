Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351710;
	b=j3PK8dOUDAScU0O5nvB2tEY3D8NHKFA7gx2dnwmfnLXLZTlnHf5RYogWKrNQe8denpmu
	 3BkyJcEZP0ZlNs4wL+AduEJipgZ1bwIbv2F5f2MZy3qJ9VbzG9gtUG98EiifPbfZ37yrk
	 Qy5/S7uIp1q3GER5Lc78v5gT7mDys4SALM7KvIYPNUMxMMSm2mGp2l2ZAzwMCE5vP5RsM
	 rmTXQw5N8TMR2RRN8QsWgcK5Kz+2aeZY9QjXNJog4WV0XCPSabZWX+MCrY1a6dg/ECoAB
	 xKTLLCInPpVJLih34z3fuOi+Nsq1ld7V3B0AAGp0NuWgQD+0czAGUaALCqR9HYZoZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351710;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Vttw6zB/NKoPwSN6tgRPKQNVIrYaOqB0RSurxg+NarQ=;
	b=SNb+eyaXF0BlOhOj+h0SY/KAlYz4eyUiXB4sm/DyMh2YwmYBv9XcIbTTMYI/LuttJAsK
	 /lH5JE/+h2g9bIYdJ0Y+hEhQQMrvLWrpYjRaNzxSKiqw8IL5AsQGD77p4ykiSxxW/TFhe
	 xuBFSHjS1NvZzZNan9ZFYe4CdNvjkHvQz912z5CGrHCYOpStkdeqrHAlA0gKFTk8sNs66
	 4rjRay2gflDZYVts9ilExZefyVJeYbmh/6yDCfwyb2k4w6wLQuc/dGAibmCU//3JPuhp6
	 F9izOpJWVQCucCDHk1y9qr/zQamIzO5Arf4WNI1UA+iy9bJZAhwe0gcyHCEOxLJMzYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FafyCwMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EBD606A681;
	Tue, 15 Dec 2026 16:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FafyCwMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C071F00936;
	Tue, 15 Dec 2026 16:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351709;
	bh=Vttw6zB/NKoPwSN6tgRPKQNVIrYaOqB0RSurxg+NarQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FafyCwMHNYt1HcKFE/0zch7Y3WS4+6QO7WAefy27TqSyXO592fB9ftYek7FFS1Yh8
	 jOh7PD6eimBdR1a4IFOkoLstT2tpyU8xHghdKLm7XWJqSqv2LGzIpK4B3QMMZuxwLw
	 cVOLe54yJTnwVEmUI/jSlamCHlh4jc3hF/zfjbcX2N5Jtf+ZE/BAkGPY5tscvENr22
	 oAIDIgmjTSctbguVCIypCA6znMnToIkCpDqiAoJ/oAsQmSLLukIEphZe5wTi70ZsT+
	 LT29HXQnA2DPvfMVlz4PNW3Q1CaENhF6HXNyiORhbM1i9rnUApS0fpTEgQ7F+GhYu8
	 bMoOfV4jndR0g==
From: Christian Brauner <brauner@kernel.org>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 Xiubo Li <xiubo.li@clyso.com>
Cc: netfs@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-cachefiles-collect-tail-pad-v1-1-5e80812f4af0@clyso.com>
References: <20261214-cachefiles-collect-tail-pad-v1-1-5e80812f4af0@clyso.com>
Subject: Re: [PATCH] cachefiles: only clear the partial tail block when
 collecting a write
Message-Id: <20261215-erfragen-gangart-eiskalt-8e7503a79c7d@brauner>
Date: Tue, 15 Dec 2026 17:21:48 +0100
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Mon, 14 Dec 2026 12:14:12 +0100, Xiubo Li wrote:
> When a write to the cache is collected and it does not continue from the
> current end of the backing file, cachefiles_collect_write() zeroes the
> range from the object size to the size of the backing file.  That range
> is assumed to be the padding of the block holding the EOF.
> 
> But the backing file size is sampled when the cache operation begins and
> the object size only grows when a write is collected, so the range also
> covers data that another write to the same cache object has stored and
> not collected yet.  With CephFS and fscache, a single read() of a file
> larger than 64MiB is split into two readahead requests, each with its own
> copy-to-cache request.  The small one for the tail finishes first, finds
> object_size == 0 and the backing file already 32MiB long, and zeroes the
> data the large one has just written:
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] cachefiles: only clear the partial tail block when collecting a write
      https://git.kernel.org/vfs/vfs/c/a92aefc4ccbc

