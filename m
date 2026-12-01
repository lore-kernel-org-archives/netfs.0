Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124346;
	b=uiN7F9d9oQ3h4iVrExHPFpalbwDbt964qJePM2ljsFIKRBDJXIWJqvgvKyr9MaGV1JXX
	 Vrv0qcoj/heizu4IqexfYMr3TzssvQX9T3EoM+Az3WhlpKaq7KSH8ztEyXlJMN7c6VAgx
	 WOYMZee47cJM/wFqmZ5JjYOoecfjGV8jBV8KHJemJj3TlA1OMaj8z5g0aZX8B2i5mBx8z
	 ielLilFVurDRLIr61SYTAVwf8sWUs2ZN8PHlBGS9uk+ya80rfVGPBouFUOhbaFTdDb4v2
	 yyRxrvLKTa/VLp9EJXCLkcZVMVyAIq2nxJWtfuBSqJwI9gK3+t84/F6qnQIjJUKzSRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124346;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2Pv5c4lhAbT9Y9IOmvtfFqTeOKx1wF/sKq7P5XipGGY=;
	b=0MsbVnuMP1z3c+/iWkjG/rY97g96qSbhU5iVR3tw8SAOvCrWZKGxlmT/tVz9/LNP4dSj
	 lBg6U7mryTX9JlunRhNqBOpRA9+9GanU253441MNfsL1groZpJNfWsUTV7O+BCsu1kaCh
	 0MA45EcnPihbDUAv1qS39DsbrlC21e9NYrAvnBsOuOyaTJTFqoJ8WjmoO3+EwneDjXTMb
	 WS8hZBcfVlrlsQWTwH3I9tD8ImSdVl+hfC//UGgpPIMpbGFLZUjd4klXatQbTwvhPSSKu
	 IiTxod+g9tNrGTFiv2dzQdI7+lJdFDLXXkvTUUWJY+zSwjSc9qnCKjr9NT9M15h71eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8AYrdfY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE519606A329;
	Tue,  1 Dec 2026 11:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8AYrdfY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97AF31F0089A;
	Tue,  1 Dec 2026 11:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124346;
	bh=2Pv5c4lhAbT9Y9IOmvtfFqTeOKx1wF/sKq7P5XipGGY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j8AYrdfYl8dyDBf37l4eCwjh2cQ1FRHsaTrDnpYEl/nGlJ2OH+db5m8dPtzNfUDbl
	 crR5YUh0Q4qzjY4i5rCwWm541RcJ7zAs22dwj/5VdN6S3uOx+ermjQnYimmPxLs79i
	 RdyntLczFbKFi+uQh4gRmjjcnUhWwvwKBF1ySU4inmOzuUXnY6Im+rLqARFEePyK/H
	 tSboP2h8ZztCtXEKMU3eS9XqOWf8yEGK0zkmdjUljkQ3vbikmaKnVMzjP1xQ4eljuR
	 sb42YsVAQtTHJSYDxI3tUVk2n0gzdiVDh5vbnaFBxvjoNgf2maQSid0+4utSRMvpIX
	 7aFkJk37CnJJg==
Date: Tue, 1 Dec 2026 12:25:42 +0100
From: Christian Brauner <brauner@kernel.org>
To: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Cc: dhowells@redhat.com, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfs@lists.linux.dev
Subject: Re: cachefiles: cache objects get created on a frozen cache
 filesystem
Message-ID: <20261201-gebinde-kurzreisen-machwerk-7c9ac263203c@brauner>
References: <20261114-hingen-unannehmbar-gelage-7397ef6d8e33@brauner>
 <20261128184841.4728-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261128184841.4728-1-drifabdelmalekmohamedsaid@gmail.com>

On Sat, Nov 28, 2026 at 07:48:40PM +0100, Drif Abdelmalek Mohamed Said wrote:
> Hello everyone, I'd like to take this one unless one of you is already working
> on it.

Sounds fine. It's the same pattern as for ecryptfs and as the xattr
helpers already do since 80887f316729: take mnt_want_write(cache->mnt)
before the parent's inode lock and drop it after. The call sites I know
of are:

- kernel_tmpfile_open() in cachefiles_create_tmpfile()
- vfs_mkdir() in cachefiles_get_directory()
- vfs_rename() in cachefiles_bury_object()
- vfs_unlink() in cachefiles_unlink()
- vfs_link() in cachefiles_commit_tmpfile()

Please double check that there aren't any others.
