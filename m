Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023386;
	b=dtu++G4g8SbBwCAB/ztzF43ehWZwlmQcYc/mTmwcHwtCrkpxEXOiL5InAVwpSVb1Fs08
	 WGqUwWlXRWXugSBesF3iipnc8TfXgs6L303XgWb6DkYij+MhrEjI15r8O4KH0DqUI4AWI
	 cvyv/+WVd0oLH0qywBe08mEOIM2HdMrFQhXgXEIT9QcDQWadi7/YENyQlSE2BZvZSsxn7
	 6lHcRhlGdemGVPUtpimgYu/Ml/PTNuxPg1EtWpBj4V1S5h56ed95+ycXKqcimx3EmseUp
	 XyWat+76yBh+satW//xFx3/4Wt6ASrpWY3OxQOCz3Y8fgZ7YyUp5IWs0a+HWRKPuZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023386;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=hnxmQagF6jwg/fldTS62X3S+wsEsRA8+lKXlR+9CeCU=;
	b=jRAQFW+QrgMRXOObhX7BOjOwIbcMAomRk6MXix8F3yoTdzS1Qj0bj8GC1sjEI5dysdM8
	 ej7pdkjNCJdPmf2QxOb5pljV8KG39GtI+bEgubhz+De+Uvh3UO1AqC8l6BQPQU243jVFK
	 bnuQHzVOBzcbwTe3t+CJvavfttUxFCZxAvWNX/c2dy0tbrTQ5gh7BsAtWreXR0h08MCen
	 PPGpRIwDKj22fVIWt5Y39R5OHdaQmfYtZ/MXkpbu0b+iA5fg0GAMmHTPJw+t2AiY8TMot
	 EWjx5wtLjjMeNhPlkStbasLFvc0+Ga5VKOR2LpDu5W9lZ88CqzB0LvV23z3Qe/V0TgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVDKsOe+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261AD606A31A;
	Fri, 11 Dec 2026 21:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVDKsOe+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027531F01562;
	Fri, 11 Dec 2026 21:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023385;
	bh=hnxmQagF6jwg/fldTS62X3S+wsEsRA8+lKXlR+9CeCU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jVDKsOe+mji0tJF4WLY1yr2IPGhhm2rb/o34bXvDLM+EVPsPha2hug8WO2+YZalG+
	 +dNS0JI/+WUXzIVB/hxw5ndZIa0ET2iH7NisMqeq3np+NEwTwBaTHs/61vQkSDfF5p
	 o4/pVkYjdkt313rMyDHpRM1ixUq8HjzZ6rD8lIpKzGBjCQa4RBeTUcYSalPrKV6whp
	 HMJHmEE5iJ9XM5ds78gmlUIW0aWGdwbexTIBrNqJmIVEmCMF2BfKf5w7x4nGtG7Jzq
	 9lzUjF8RlpH4UHBq2dhuA9PKbxonA2Cr8qyBxSCk4lTGlyuG8vS+Q5P5x0PpHN0BfX
	 SEXE/V+aNfhuw==
From: Christian Brauner <brauner@kernel.org>
To: David Howells <dhowells@redhat.com>, 
 Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
 netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261201194842.10572-1-drifabdelmalekmohamedsaid@gmail.com>
References: <20261201194842.10572-1-drifabdelmalekmohamedsaid@gmail.com>
Subject: Re: [PATCH] cachefiles: Fix missing freeze protection on namespace
 operations
Message-Id: <20261211-entnahmen-wandmalerei-hebamme-29112a7c9cee@brauner>
Date: Fri, 11 Dec 2026 22:09:42 +0100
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

On Tue, 01 Dec 2026 20:48:42 +0100, Drif Abdelmalek Mohamed Said wrote:
> cachefiles only takes freeze protection around its xattr updates since
> 80887f316729 ("cachefiles: Fix non-taking of sb_writers around
> set/removexattr").  The namespace operations on the cache filesystem
> still don't take it, so cachefiles can modify a frozen cache filesystem;
> on ext4 this trips the WARN_ON() in ext4_journal_check_start().
> 
> Fix this by taking mnt_want_write(cache->mnt) around every namespace
> operation.  To match the freeze protection ordering, it must be taken
> before the parent's inode lock is acquired and dropped after that lock
> is released.
> 
> [...]

Applied to the vfs-7.5.netfs branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.netfs branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.netfs

[1/1] cachefiles: Fix missing freeze protection on namespace operations
      https://git.kernel.org/vfs/vfs/c/24a51fddcf1c

