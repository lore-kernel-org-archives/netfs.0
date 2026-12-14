Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278966;
	b=JwZUBFmjydqmm5pmIYZw/iZtWhL7ZBCLqjlXPhUmq4JRGqu0tRYsD/pr9TQhOC5H4mgv
	 YJWdXLbybvffaCIb38RJ8ov6IWszBzDwLCwCe6jZRqIvYN+JBqW8//+u7DP4gH27lCMie
	 s+vmvAO+FOG5MYLX8uvmrT+dUd5zCTsXFuwSFRsKfbZgCmWPnK/eTDr5v9Qno/VaXPcKY
	 27YWu26v2ioGfZlBUz+X07o57lmL3pJSwH2x/tAvF6NaI0Ckla3U8VNrjSqpruKtbkvEI
	 84tjPtlaXVnHsV9x8gZYdD4mhGqc0QNJi3rpmaD5V+dvWsavR7JWJkJuGMA8GeUkgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W7HzfqryGlN+fGqshgmub40zAA38wZc5yRlPVDOaILc=;
	b=kRKpZuaFQtE4dmlZXaMIiDWf4ERkr7Oh7G2xXBL+lq9sSOroccTfXOXnq3K9EBv4Nbxq
	 lsMvK+bspW954xE3jLNgI+UqRcPVN1gUjK5bhyj09oVNp3I2plSi0U5romskG1ujqWNQ1
	 QrgcfvKj1hlf0BZQk0hQFfq2Ry54cLE2y38nzjudtZ4WtUBWLepKPtLork/oTSvpeoXRq
	 uxGHxHtOnUlpZegJod4D5Yxwy5SOiiJDxNKzNtUy9dsU1CY9f6b/2WgUJuYWvur5Rhu2C
	 yR+wEzP8G7G8ivr/PZ6lMC2InyTlSrwaKYAbrvZFdt9gU4oDFBHEisnEthIGuWRNlXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJQINkpK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDC2606A31F;
	Mon, 14 Dec 2026 20:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJQINkpK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972191F01564;
	Mon, 14 Dec 2026 20:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278966;
	bh=W7HzfqryGlN+fGqshgmub40zAA38wZc5yRlPVDOaILc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oJQINkpKYLQsXYDGklyOcCbYeKF2mdwRrSFmWxml2cgB91U8+VLButlc8SA6Y1/Kw
	 jZY0GlNUu88fDMG7nOHX5Co0BcRQmWMMHiGFiB59XL9xsrf5dzgKbi6N3fhvToJm2A
	 PoZ6rPyRW00bccZMgfMSZUrrPEJxp2/Z7OEC5+X/bjXLG04DommKfMC4so2edkuftE
	 oqOcYIIhKJQcWLZfn36q6GKBHD8qU/1m3NPhqkHvdvJRwSwd6tyniUdQ1cMXXCU1Sf
	 dIvktXCSEaVmn+ZSWrre8/geAC5ecvzjN2ZouFxfRc6YikT0NZp6vi21o+FIU0OScP
	 P/srWJbusR4zQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	dhowells@redhat.com,
	pc@manguebit.org,
	brauner@kernel.org,
	netfs@lists.linux.dev,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] netfs: Fix readahead synchronisation issues by loading all folios upfront
Date: Mon, 14 Dec 2026 15:09:08 -0500
Message-ID: <2026-12-14-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213-netfs-618-v1-1-81ea2f7c2a09@certik.com>
References: <20261213-netfs-618-v1-1-81ea2f7c2a09@certik.com>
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

> There are some synchronisation issues that derive from the app thread
> adding more folios to the rolling buffer whilst the collector thread is
> looking at them or trying to clear them,

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
