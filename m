Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891725;
	b=CcSswKbZxLRwhaW9cydUaPrT1gbm0EhYaFzZY+aMrXFXjhdUsxaKx3Hmpqj0JSmcNj4V
	 3YRjgsKZhWB7VafYzHM6v/0mVXdIAJqnDadmii3MdG0dUfvTb1nPL1ntZtrVbmQdByQEm
	 q3+hmsfTXPtNXYoNZJkk6DfZTrwGHPx0fzeBt7NmwH6eJLpWg1eoJWlkHd+nSENj09EXz
	 N8y7C6gZssNWCrVLXSTXl9eM4PwWAgJHkI9fBYny7/gXcDKmZYBOqesSXIHzf+EUdS9ij
	 AajOYRkFJbkesSRs7k6R3RRMbPWgndzipquoeY8U+gzp1Yas9TBKKLdHBdzkVxJfY7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
	b=XD0KKNwNnZgRvUEH3ThmlFAvlYJ3261QfKhaMSqg+p9u6zcSt6Ej23HgToo0CxEUm9Bv
	 w6H8OBLU/s/NlI1Uq/pft5hnxH/MFVqUWnbbfj2HkCWQP49PxtAuvS4AVOlL9apuBR1SK
	 k/JVFZauKEWUqBqoa+f+8goNPhVxTPxVqZimNgvBUKeM6/L+wrohCtAlyFvTnYwzNoLPA
	 IBm9p+9Svqoq8P+SO+QqDZn+1fMkiiznSpvUvJp0d+G+Afyu29MGC28gaSlBlAMGiyGJ5
	 UbWTMsDw0WHc8L8Y7cvvalQ49evPzMU6EZjrhA8oATUTWBaW9eQfzMmCAnhvhL0xPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUp+ZnmY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269A6606A323
	for <netfs@lists.linux.dev>; Sat, 28 Nov 2026 18:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269A6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUp+ZnmY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so60527025e9.0
        for <netfs@lists.linux.dev>; Sat, 28 Nov 2026 10:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795891723; x=1796496523; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
        b=GUp+ZnmYf0OHMwRvoqDoyPRNhH1DJMlnTZg6VOnLKHqInddQPe0z/XRODRQcVX3cUn
         aWHXrn6iQ3U6/0VHeKG6gTuqNM8gCupafyYlUC+LXER8Q80MC+nfE+GFgCW72hcZra5I
         Tf9XoyJ0XbkdaZ/MPE9gFqEgIh8aX0LQvgxVkLCV4A6Ev4/io5Zp1+TXA71u6+NvQfJ4
         hCwsZ0B3+gS4eUrx23JI5xCCgF2yD+8L7i3Z86mqeIMoG108pVdYPtgQ+1+xxYFJsj63
         coogyFrmvL7Z+31jbcqEtZuj5HEmTZNUg31n1oUp5uKiQXROULrfgdeea9aDi5Mg5XDS
         YwYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795891723; x=1796496523;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tP8QKRJpZigGHJKGRqvFEzv+St6vv1COCqEtNwoaz7I=;
        b=oiYYprCwhwpnxPm7y52ZlK8aXk/rQpb3jl6Bmi2tqvUep/S58/vjLZwQtVLONH7oZd
         4SoVXYdtSOxZMUYa+xoMW6AgnYC+Jz1gscVv9OJTumtRqkz2rpCwLX6AVL/pvWpeVtPi
         sX23LkGbhm//WJxHDTgWhpfWjVcDKsrOhu9qxMTzEBIyVXQuRNsWCvWDkQEPzao78pQv
         16vgMNdmeDl0kAoZLvXBC5XD20pO93ByZOgWuJNca6NBwM6R13jIiyXzXOe/WewPfddr
         rPPSxWkqQT+N5cu3rxOXaKT0JPte45s5If+wEst5rVgsxkqg+S27HV3OU6TPlzSxMoPI
         BYAA==
X-Forwarded-Encrypted: i=1; AL+hErHJJ+HN2tmrLl5sMhJR80mej9Nwa8CvQ+J/eLuvXvq2GwirJFVO6s0TQtmyY1T3Dp7t0zWkDw==@lists.linux.dev
X-Gm-Message-State: APuU4Z88hH8P/z4qR69WuhaOn2J01G1jZgA4LlZimA4uaXJ5f+vB0imb
	6ry0l/O4swZ86tqyf6xXZ85JoobJuDRMWHOU2ZVYOff3CRh5dUhIFiP/
X-Gm-Gg: AZFdTZcSD5gnyo4T+GNbiIT9ZcYjUi6gfaHyx5RcjTGcAJS8dHqpj8COnA/rF2YeZj8
	wm7CviaRnmOOVi7f9hGqmOb4FMbMZ04+LbeRx0sL8P9NIECXpeP18m+VXJ8XHN/zgFgsnraaPqE
	aw4S+KdlE0i9q0euZoGixCXt0/H6O2knIZUf7lSNM03ibGvGTPEQVZfAG4SDdhBCuuzlFFkGx+J
	P/WPq/l0Er2xWA+6JoYnu7HVuFOWwCwGUdpJY3zSsYCO+GxYllLrZp9S9Qy7d6bDR0nDSX+UwR7
	GLWsCTNIkQN5BDowqh1DP6O1KC+JKPu+NXtCekBLrzrFOhQ835bz0x40kAMBicxlDiYoH1OB79f
	8oUjNBXiNCtfRNGhzCdaQP0X/s8xugVZMMNSxpFSTheIebbT5BlO9fyWE9wsTkNXGh3a9vNpiaC
	xv2hw1blIBr/ByXMm3kVZdAJZDI+Q2V5kkc7dgWuUH4oSxmoBV4R/HSh6PtKu9Q6a8e6KqKi68T
	+NFMR1+x0rG4YH6l9yg0EFK5+zlye+05+huw8CD7XMSqBVGPtiLbtg3DbTFWr36j6O73rNx/wX5
	UtMafeccPp/2CSel5f3DoKG6UPKcRRQ3lHfdA83zNDOCoakg94NKR67neqVB86ja4fU/wV2VtLs
	Z/RGd6u3NKCLxVDSUlJdsahAgaCoZuVrilRYGZBNv7hm3haE=
X-Received: by 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id 5b1f17b1804b1-4bb88816b2bmr611845555e9.27.1795891723301;
        Sat, 28 Nov 2026 10:48:43 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.97.33.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm725115145e9.1.2026.11.28.10.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:48:43 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: brauner@kernel.org
Cc: dhowells@redhat.com,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfs@lists.linux.dev
Subject: Re: cachefiles: cache objects get created on a frozen cache filesystem
Date: Sat, 28 Nov 2026 19:48:40 +0100
Message-ID: <20261128184841.4728-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261114-hingen-unannehmbar-gelage-7397ef6d8e33@brauner>
References: <20261114-hingen-unannehmbar-gelage-7397ef6d8e33@brauner>
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, I’d like to take this one unless one of you is already working
on it.
Cordially,
