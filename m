Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808075;
	b=W8wVAvlR7LCgB2b4q9GdZdCKT7+JKuIb0ungk9sz5oXIlfT10HvXoT5lq8ezAL261HI9
	 d+B/FqxuSn3dsfMHb1TKMRxkLBSQE7n+u31mCbcDRGmfCMqHZUW9mkyfSKsxC8XnqSXyc
	 pGxmFOhL6dbYXD6QiMaCwJxbCf65/MBIL0hDHgFXVr4H1MiaPgkftUITmrM1aKdUK9HpR
	 +4w7b4S4QxXMKZSqmz+QTSzs8mSYl5OZNRY3BG/xjkYGt9fMiOB/iA3/hVyZOWbCmshOs
	 turlaaYE9sLfvIwywhgISzFjWBNdC38TLMZw0OL7v1xWI4JBoglDuruEZlktCSqAfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ovaDaBgjBTUSl4+cgC4r1ckgZeIoFJOnRkAhvtVboMY=;
	b=BI07pScBptGxEk0WYak7/wNbPbAPFrmqzh5IqmoN6uK6oi5YoabtdimK+yYAdt8N+j0T
	 SxdCS68vUb0wxK0AAIpJCFj4ASv25AwmCLAOUm1tSPQ0XdhPZ6GyYs+zTuxivioSpjiy6
	 46Gqdo/udORkBWhY/m70/NU744cmU/ZRgo/GHbLVUxjCtE43yV0TB3bfIPKoUKfAaZwy1
	 9WuYEJQEESpmlyJcVs/OZjAuO81MYOJbicXbWfl7I8tqQlFe2bc1mTSmpPgSEExi2d1go
	 poucCcs+17u+ooZlKJD6dZ3FsqGtFZyy1iAVeIsUiqiiIHo+wTzMnt4Sm702ljHwuMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="ixNw0g5/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42223606A31D
	for <netfs@lists.linux.dev>; Wed,  9 Dec 2026 09:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42223606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ixNw0g5/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso4765025e9.1
        for <netfs@lists.linux.dev>; Wed, 09 Dec 2026 01:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1796808072; x=1797412872; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ovaDaBgjBTUSl4+cgC4r1ckgZeIoFJOnRkAhvtVboMY=;
        b=ixNw0g5/wv0f6axjdiTobkZ0Hpum9PL6HuLW+c6edpnuCkgra2syWwDdEop2+g1Om3
         2YHhJVaaCM609B52v2wHfEtiFtDyQauAeZU04yLU8le5HVFIO+7YAZMUGh8VQfo8poDB
         oOL/x2cHwXirk6Wazgvce9ChaAaHCgmoHuJR6UH8InO7sqdgFwIUCFyEvaJG28BTJSvf
         DUaWa8LoKq8wO1Q/kRYCjB0Y8jOtPhEXJ+Xz8qM1PfhGc2NHqht+tv82zhQPv+W09RDx
         2BFrRIM9gdHU2xTXRj7mYfiC+tXElx7UXQw8NH8x44kKK914MSRgq9otXvuRUfN0wrb5
         6SMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808072; x=1797412872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ovaDaBgjBTUSl4+cgC4r1ckgZeIoFJOnRkAhvtVboMY=;
        b=b+Iny8EF6rxre3qwSQMThwIM7cD631uog41b866dlAd5rpKbzcJ3NJj+3OG+zLPTzn
         lfd0GhSIXc/6/kZOf3sVnjxTkmxwmZ7eJUD6hazNVm99JBHueEux9/z1ar8bvpwGt36C
         9Cn7dgIUhM9TY69148NXNir++QauMcSQuP489/tcHIyXJVA26Rk6pIKabX5NMFQKvU6B
         YsLtBxTJzraTNNcZm3P0mV3/Sj/ZkUOI7feZnjeau9+l4q94NrGLDvvvWM2ayByBZcV7
         j4FUONILZ+VAaBfcWziwKI4QEwO+Da46cfGYn/aJu8D5usoHCqsY3BJAUbNMNYfoHto3
         YCGA==
X-Forwarded-Encrypted: i=1; AL+hErH8qGO/OeCsNQSepqhm2v2yShXW7wNdBOJMTrqzp/gfTQkYphXsRT3AHCqV63YDBUUkoyIRfg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/iZ/1w/CMSznBfsClM1VtgMfAc75K39PLunaItwWSxNVqdQUXH
	e+isp1cpqPLvyBy8+b3NDd/9+u5/CZ3xs2kjyiJMB9x9thP5+VWzci1DYnVaQxw8zRM=
X-Gm-Gg: AZFdTZe6MQrtHQ5fQwYXHsNqgP1DbsVT8kz81lbJMz2jve1v6O9zyqR3uF5m/+Kukoc
	LrA7HjAX61YICdJQFBqjdeNM9++A83ghRXq2ZK7pU4HRExDnSax46DonfhRKOSmVVTfSlRqAwWG
	DHBZYqDcPlzs7I+2810bj54OoAVoOEfycV6FI9BAvzg1lzp5sfJ2qxA4H4DWAeMwLffsRLM5tsX
	VRGPOGHthcKmSe1218qwBjCjEdFoMFeJSgdd68LcKq0ovKTzup4XDBfFG+pE3Z1RCShG+Eb4wO1
	PakNUZ1pbwCzR+yrimyZwZu+9/8lx4oZYE9weGa0uonsLoRG3+ZqozWtJU8NdmD2n7upx7ySavs
	PBDnwr7O52mPrTDx7U1RFpEJ/5Asl2c1x2zkODKUDHY98qhQBmLHRctioHRzdS7R/8pq3uUxFq+
	C+x/Gpneg5VzFO1HfosDF99+jsTzRX/lPmH0/uXnWc+kzKWSHdpudgbz1gYu+o1ohfi6LIuwWf1
	xY/y/eCSKYyUYRZ01+y/5r2V2Snyfmb0Kv9jYFhA/zyJlOGd53WcERdI+sDCT+xG62MHuzzYVWj
	FMwdtI5XYYpb7/g0fZMBCGegchZBUYbjpzy1UOj5xmYO1j1kHGKLRzStFUvUnHPgauSQcOpHwXi
	Suu1OtIVAKBRlatzG6dExBskmw/1jirQ=
X-Received: by 2002:a05:600c:81c9:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bc0ed52ca2mr37386485e9.23.1796808072511;
        Wed, 09 Dec 2026 01:21:12 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5affsm5096072f8f.13.2026.12.09.01.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:21:11 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: David Howells <dhowells@redhat.com>,
	Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Max Kellermann <max.kellermann@ionos.com>
Cc: stable@vger.kernel.org,
	netfs@lists.linux.dev
Subject: [PATCH] cachefiles: don't stop the cache when a truncate is interrupted
Date: Wed,  9 Dec 2026 10:21:03 +0100
Message-ID: <20261209092105.2271710-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

Since commit d68687564280 ("fs/open: make do_truncate() killable"),
vfs_truncate() takes the inode lock with inode_lock_killable(), so it
fails with -EINTR if the calling task has a fatal signal pending while
another task holds the lock, e.g. for a DIO read or write on the same
backing file.  Filesystems may also bail out with -EINTR when a fatal
signal is pending, e.g. in iomap_write_begin().

cachefiles_resize_cookie() runs in the context of the task that
shrinks the network file, so killing that task at the wrong moment
makes cachefiles_shorten_object() fail.  It treats every error as an
I/O error and stops the whole cache:

 CacheFiles: I/O Error: Trunc-to-size failed -4 [o=57f40c8b]
 netfs: Cache 'mycache' stopped due to I/O error

The cache then remains unused until the daemon rebinds it.

If a fatal signal is pending, invalidate only the cookie instead,
which makes fscache replace the backing file with an empty one.

Fixes: 7623ed6772de ("cachefiles: Implement cookie resize for truncate")
Fixes: d68687564280 ("fs/open: make do_truncate() killable")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/cachefiles/interface.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/fs/cachefiles/interface.c b/fs/cachefiles/interface.c
index 4a31904aaf0e..44f925ba3ac5 100644
--- a/fs/cachefiles/interface.c
+++ b/fs/cachefiles/interface.c
@@ -11,6 +11,7 @@
 #include <linux/file.h>
 #include <linux/namei.h>
 #include <linux/falloc.h>
+#include <linux/sched/signal.h>
 #include <trace/events/fscache.h>
 #include "internal.h"
 
@@ -152,6 +153,23 @@ static bool cachefiles_lookup_cookie(struct fscache_cookie *cookie)
 	return false;
 }
 
+/*
+ * Handle a failure to shorten the backing object.
+ */
+static void cachefiles_shorten_failed(struct cachefiles_object *object,
+				      struct file *file, loff_t new_size,
+				      const char *what, int ret)
+{
+	cachefiles_remove_object_xattr(object->volume->cache, object,
+				       file->f_path.dentry);
+
+	if (fatal_signal_pending(current))
+		/* not the cache's fault: discard only this object */
+		fscache_invalidate(object->cookie, NULL, new_size, 0);
+	else
+		cachefiles_io_error_obj(object, "%s failed %d", what, ret);
+}
+
 /*
  * Shorten the backing object to discard any dirty data and free up
  * any unused granules.
@@ -175,8 +193,8 @@ static bool cachefiles_shorten_object(struct cachefiles_object *object,
 	if (ret < 0) {
 		trace_cachefiles_io_error(object, file_inode(file), ret,
 					  cachefiles_trace_trunc_error);
-		cachefiles_io_error_obj(object, "Trunc-to-size failed %d", ret);
-		cachefiles_remove_object_xattr(cache, object, file->f_path.dentry);
+		cachefiles_shorten_failed(object, file, new_size,
+					  "Trunc-to-size", ret);
 		return false;
 	}
 
@@ -190,8 +208,8 @@ static bool cachefiles_shorten_object(struct cachefiles_object *object,
 		if (ret < 0) {
 			trace_cachefiles_io_error(object, file_inode(file), ret,
 						  cachefiles_trace_fallocate_error);
-			cachefiles_io_error_obj(object, "Trunc-to-dio-size failed %d", ret);
-			cachefiles_remove_object_xattr(cache, object, file->f_path.dentry);
+			cachefiles_shorten_failed(object, file, new_size,
+						  "Trunc-to-dio-size", ret);
 			return false;
 		}
 	}
-- 
2.53.0

