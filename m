Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818402;
	b=YWQpI/05/K70H99lTgbWlx8tfGfPl+GyIfZ8T2fPDdLa3dA7eoo2Ek3F/XmwEr02qWNH
	 HYCY09FQzKsTjpAPC7p6BaRuDH0pzIT8IyqatEKgKs/jbqbHETwii9i25nEz0pUqcdJMC
	 cxAuHXeGqDMamgPT8Tl+jB0ejNjQpA9wtrDi3Rzyp4rfboA1/LX2Z3q8eueATKkonwxBM
	 U+3SKzCrk8OPYVwxXIHI9szf6aHXVNzVaKqj4aOxUG6AahiWpzg70pg0xovOpvI9ARok2
	 V/wkkGaXZmEVCYzs3/yJTrqmJEqHwygf75hgoDQG2n3D//d7FSD5TsDv0NZiEXp97NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mor1CRGWROgIfDgluLYqUgElwm4Kg8vlW9Uyfd36GP8=;
	b=2FZQA0rSywToK8W5yWKPqGB72G41APiW9DvN22YortfeUCvLB2gEViZi+qmB9cZ1ufEq
	 jz/OXWdsHOcq/iDTR/2spm5C//4nJeHf6fdukJJ5wNYET3WIsxCZUyoysPAOPtywr9A2Q
	 9lvhKG7YrkyKHSKQwTshjBJweN4c2yrrY52Z4aUQl4JsVZu9nCfdvx7/g1dsfh1nAYBg6
	 mfq66sdcSfbfTYIiFnoR9peUyXHo12PHpsXWCQ+ykibJyaEVF7EWOhjJyplt5qdA6Cb4e
	 ILfPhgy/rMVcdDawUYwiEFhjnW/X0Nx5uSG0GW7H69HJjPe0lUYMW2d8XZMmvGyX6jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8UXbc+y;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA265606A336
	for <netfs@lists.linux.dev>; Mon, 21 Dec 2026 02:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA265606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8UXbc+y
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f7349faabeso2104875ad.0
        for <netfs@lists.linux.dev>; Sun, 20 Dec 2026 18:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797818400; x=1798423200; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mor1CRGWROgIfDgluLYqUgElwm4Kg8vlW9Uyfd36GP8=;
        b=i8UXbc+yNQPgdhXllbwLk5jwbyR3vUhjVF16lhYHB/W3yOszRcXeTNvbt4TNy/y3hw
         i8oLkqIsRorxNgPIOhgqzBmZ56BTS8k40n6zFYUAbk903dxd4wE7FYqEA8d8It8rBFcl
         /uQB2DO+llI5vEBVzeOM/iTI6c8jqI/bXPArVtqffwptFyHBM7Xxn8jyY2Dz+ANrSrm3
         ZZiI1+x9lg4j3qhzUrH4BsiFsHK0GahiWA7RgaMlAnN8y1ULfPax0TMsLlbAFvJ7V4yV
         dzVz098+SP9DaBrhrhwUkUCgi8kx8sC0cy+PIJ+uGRDnJdid8hfvfiXkkxAFtoNN+cdh
         41KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797818400; x=1798423200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mor1CRGWROgIfDgluLYqUgElwm4Kg8vlW9Uyfd36GP8=;
        b=ol06KxoX7/ZOlmhhwTw5onE2CcnvbktOXkQmuTQ1msrqdbh/i40Xz2wIW58qXAOf0S
         Ex0bhaVW8nqOwtnJ62vH+dboMiraN362cDQckwKlJRAN0yzNYv4+vl3eM8lByBAyEv6C
         NiLZqEvlhMuN97CYxJ1i0ip6bOUlXi5ZJce5dQHJPRz7H7VxSxb4xUJGOu679DEgHdcx
         M9VXK0tvk5/u7YGwrtrOo6ZUxLPzdLWOVu8hHLQ2jM4R5ZjMkzSxGVTZCtIOS6vk5PIa
         A/weadSZ02hufR+LbFQ5SXQms1K/7KusPt14C1/yzghY5lpesB7nO60fJm25yhxV5jUh
         ORhg==
X-Forwarded-Encrypted: i=1; AL+hErFnCaOg0Qe/Ocdu2HQUWenKE1lc66iGpOCodHDag9tA2/aK0Q4nmYw21b02i3jsg70UkLCqqQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGBLN2jVjXbCF0dWyqxQC7rdlaU5kVxAjhp++N0c7A6bolPPhvn
	8/gv8Bpb2UqTr/VWL6S0A8ldnEwYDClYsHl5o/JOxupdDwUPQ/VJPO4O
X-Gm-Gg: AZFdTZdQQT/vH07ua7xU/VW6sPKk+Pw9VOgyAhoEelyJW+tWKTGH0ATG3RKYRcokWfw
	0D/76kI15kDSLp6hRiSpMR5eP4SBXmbe4gFrJjuM/31g3SKBbS5hmy7SJqBr8IpfgCVs2oE0rEU
	aV+QFmq5h/oCQ/qsTISV6Mn3KH/ZUK1aUlTmK1yZyBcJaHOSlpQH5O6cyKhL1PyoZgv8yRodt+h
	AIvuliQRggrVfPVDi6qHiD311gAydEWWsPHvI3IXRpqQc/FGeVkzbSqWTyG8Zyt7xnys6UEuQZx
	qa0wtcgTCOOj0rwehlPbSKFsGJNsQ4jXqO5qpvo5zq9Jj+i3OigifFEW1tXpAGDeo3fvfQQZe/x
	L2C6vgo+gBSHGOCK2NYc/JwpSCNxEgxege97WKXSIgs+9bRqbkf/TVELVss+phU4Q+eGvz6SyIq
	dKa3YXo20anPMgGwJwGUBhHcdIBRL4uLRbXP+3CzXE4c0NydUc74mmp6eP6qGgBWExjKQnIuVJE
	hQqc20bJVxM4OIaT4XBBuSVDdc7h6hrbdwPqzrtqfZTx29GtRDx6oVVO9NJvswZmbVQRwaCWRQh
	yAT3BWY2qRIlHIBxNoVFLXeXHivpfHtQHoFOL4rgNzMvPwBSlMT16UvKC6M=
X-Received: by 2002:a17:902:fc47:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f5a03b218bmr37953555ad.58.1797818399748;
        Sun, 20 Dec 2026 17:59:59 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm32869065ad.55.2026.12.20.17.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:59:59 -0800 (PST)
From: l1za0.sec@gmail.com
To: dhowells@redhat.com
Cc: pc@manguebit.org,
	brauner@kernel.org,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] netfs: clear dirty state before write-through writeback
Date: Mon, 21 Dec 2026 09:59:46 +0800
Message-Id: <20261221015946.1694760-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Write-through can submit a dirty streaming folio without clearing its
dirty bit. Completion releases the streaming range, so later writeback
can upload the whole non-uptodate folio. Clear dirty state while the
folio is locked before starting write-through writeback.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b6a4ae1634b3 ("netfs: Fix potential deadlock in write-through mode")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

---
Testing:
Validated on Linux 6.12.122 (base commit
d55bde4653692400e0cbb40c5400b295da34bf82) in a QEMU x86_64 guest with
CONFIG_NETFS_SUPPORT=y, CONFIG_9P_FS=y, CONFIG_NET_9P=y and
CONFIG_NET_9P_FD=y; CONFIG_FSCACHE is not set. The guest runs a minimal
9P2000.L server on its own loopback backed by a tmpfs file, mounts that
filesystem through the kernel 9p client, and writes 32 bytes at offset
4196 of an 8192-byte file with pwritev2(..., RWF_DSYNC) while the folio
is not resident. The backing file is then read directly from tmpfs and
compared byte by byte with the original content.

In five fresh boots before the patch, the 32-byte write succeeded but
the same page outside the requested range was replaced: 4064 of the
4096 bytes in that page changed from the original 0xa5 fill value, and
the server received a second TWRITE of 4096 bytes at offset 4096. With
this patch applied, all ten fresh boots changed only the requested 32
bytes and the server received only the single 32-byte TWRITE. A
separate diagnostic build (not part of this patch) printed
WT_PATH_PROBE from the added NETFS_WRITETHROUGH branch, confirming that
the same reproducer reaches the new dirty-state clearing path. The
reproducer below is self-contained and is not part of the commit.

 fs/netfs/write_issue.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/netfs/write_issue.c b/fs/netfs/write_issue.c
--- a/fs/netfs/write_issue.c
+++ b/fs/netfs/write_issue.c
@@ -342,7 +342,9 @@
 	if (fpos >= i_size) {
 		/* mmap beyond eof. */
 		_debug("beyond eof");
-		folio_start_writeback(folio);
+		if (wreq->origin == NETFS_WRITETHROUGH)
+			folio_clear_dirty_for_io(folio);
+		folio_start_writeback(folio);
 		folio_unlock(folio);
 		wreq->nr_group_rel += netfs_folio_written_back(folio);
 		netfs_put_group_many(wreq->group, wreq->nr_group_rel);
@@ -410,6 +412,8 @@
 	if (streamw)
 		netfs_issue_write(wreq, cache);
 
+	if (wreq->origin == NETFS_WRITETHROUGH)
+		folio_clear_dirty_for_io(folio);
 	folio_start_writeback(folio);
 	folio_unlock(folio);
 

base-commit: d55bde4653692400e0cbb40c5400b295da34bf82
-- 
2.51.0

Reproducer (poc.c, complete and not part of the commit):

/*
 * netfs write-through dirty-state reproducer.
 *
 * This program is the init process of the disposable test initramfs.  It
 * starts a minimal in-guest 9P2000.L server backed by a tmpfs file, mounts
 * the resulting 9p filesystem over loopback, and issues one partial-page
 * write with RWF_DSYNC into a file whose page is not in the page cache.
 *
 * On the vulnerable kernel the write-through completion releases the
 * streaming-write record while leaving the folio dirty.  The synchronous
 * write completion then starts a second writeback that sees no streaming
 * record and uploads the whole page over the server copy.  On a corrected
 * kernel only the requested byte range reaches the server.
 *
 * The test observes the server-side file directly (tmpfs, no page cache of
 * the 9p mount involved) and prints distinct terminal markers.
 */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <endian.h>
#include <errno.h>
#include <fcntl.h>
#include <net/if.h>
#include <netinet/in.h>
#include <signal.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/statvfs.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <sys/uio.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#ifndef RWF_DSYNC
#define RWF_DSYNC 0x00000002
#endif

#define SERVER_ROOT "/p9root"
#define MOUNT_POINT "/p9mnt"
#define FIXTURE_PATH SERVER_ROOT "/stream.bin"
#define FILE_SIZE 8192UL
#define PAGE_BYTES 4096UL
#define WRITE_OFF 4196UL
#define WRITE_LEN 32UL
#define FILL_BYTE 0xA5
#define NEW_BYTE 0x5A
#define SERVER_PORT 5640
#define SERVER_MSIZE 65536U
#define MAX_MSIZE (1U << 20)

/* 9P2000.L message types used by the in-guest server. */
enum {
	P9_RLERROR = 7,
	P9_TSTATFS = 8, P9_RSTATFS = 9,
	P9_TLOPEN = 12, P9_RLOPEN = 13,
	P9_TGETATTR = 24, P9_RGETATTR = 25,
	P9_TSETATTR = 26, P9_RSETATTR = 27,
	P9_TREADDIR = 40, P9_RREADDIR = 41,
	P9_TFSYNC = 50, P9_RFSYNC = 51,
	P9_TUNLINKAT = 76, P9_RUNLINKAT = 77,
	P9_TVERSION = 100, P9_RVERSION = 101,
	P9_TATTACH = 104, P9_RATTACH = 105,
	P9_TFLUSH = 108, P9_RFLUSH = 109,
	P9_TWALK = 110, P9_RWALK = 111,
	P9_TREAD = 116, P9_RREAD = 117,
	P9_TWRITE = 118, P9_RWRITE = 119,
	P9_TCLUNK = 120, P9_RCLUNK = 121,
	P9_TREMOVE = 122, P9_RREMOVE = 123,
};

#define P9_QTDIR 0x80
#define P9_QTSYMLINK 0x02

#define P9_STATS_ALL 0x00003fffULL

#define P9_ATTR_MODE (1U << 0)
#define P9_ATTR_UID (1U << 1)
#define P9_ATTR_GID (1U << 2)
#define P9_ATTR_SIZE (1U << 3)
#define P9_ATTR_ATIME (1U << 4)
#define P9_ATTR_MTIME (1U << 5)
#define P9_ATTR_ATIME_SET (1U << 7)
#define P9_ATTR_MTIME_SET (1U << 8)

static void say(const char *format, ...)
{
	char buffer[1024];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length < 0)
		return;
	if ((size_t)length >= sizeof(buffer))
		length = sizeof(buffer) - 1;
	(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static int read_full(int fd, void *buffer, size_t need)
{
	unsigned char *p = buffer;

	while (need > 0) {
		ssize_t got = read(fd, p, need);

		if (got < 0) {
			if (errno == EINTR)
				continue;
			return -1;
		}
		if (got == 0)
			return -1;
		p += (size_t)got;
		need -= (size_t)got;
	}
	return 0;
}

static int write_full(int fd, const void *buffer, size_t need)
{
	const unsigned char *p = buffer;

	while (need > 0) {
		ssize_t put = write(fd, p, need);

		if (put < 0) {
			if (errno == EINTR)
				continue;
			return -1;
		}
		if (put == 0)
			return -1;
		p += (size_t)put;
		need -= (size_t)put;
	}
	return 0;
}

/* ------------------------------------------------------------------ */
/* Minimal 9P2000.L server                                             */
/* ------------------------------------------------------------------ */

struct p9qid {
	uint8_t type;
	uint32_t version;
	uint64_t path;
};

struct srv_fid {
	char rel[512];
	int fd;
};

static struct srv_fid *fid_table[65536];

static struct srv_fid *fid_get(uint32_t fid)
{
	if (fid >= 65536)
		return NULL;
	return fid_table[fid];
}

static struct srv_fid *fid_new(uint32_t fid)
{
	struct srv_fid *f;

	if (fid >= 65536)
		return NULL;
	f = fid_table[fid];
	if (!f) {
		f = calloc(1, sizeof(*f));
		if (!f)
			return NULL;
		f->fd = -1;
		fid_table[fid] = f;
	}
	return f;
}

static void fid_clear(struct srv_fid *f)
{
	if (!f)
		return;
	if (f->fd >= 0)
		close(f->fd);
	f->fd = -1;
	f->rel[0] = '\0';
}

static void fid_drop(uint32_t fid)
{
	struct srv_fid *f = fid_get(fid);

	if (!f)
		return;
	fid_clear(f);
	free(f);
	fid_table[fid] = NULL;
}

static void fid_drop_all(void)
{
	uint32_t i;

	for (i = 0; i < 65536; i++) {
		if (fid_table[i]) {
			fid_clear(fid_table[i]);
			free(fid_table[i]);
			fid_table[i] = NULL;
		}
	}
}

static void fid_rootpath(const struct srv_fid *f, char *out, size_t outsz)
{
	if (!f->rel[0])
		snprintf(out, outsz, "%s", SERVER_ROOT);
	else
		snprintf(out, outsz, "%s/%s", SERVER_ROOT, f->rel);
}

static int qid_for_path(const char *path, struct p9qid *q)
{
	struct stat st;

	if (lstat(path, &st) < 0)
		return -errno;
	if (S_ISDIR(st.st_mode))
		q->type = P9_QTDIR;
	else if (S_ISLNK(st.st_mode))
		q->type = P9_QTSYMLINK;
	else
		q->type = 0;
	/* Keep the qid version non-zero so the client does not fall back to
	 * uncached direct I/O for this synthetic filesystem.
	 */
	q->version = 1;
	q->path = (uint64_t)st.st_ino;
	return 0;
}

/* Cursor over the payload of a request or response. */
struct cursor {
	const uint8_t *data;
	size_t len;
	size_t off;
};

static int get_u16(struct cursor *c, uint16_t *v)
{
	uint16_t raw;

	if (c->off + 2 > c->len)
		return -1;
	memcpy(&raw, c->data + c->off, 2);
	*v = le16toh(raw);
	c->off += 2;
	return 0;
}

static int get_u32(struct cursor *c, uint32_t *v)
{
	uint32_t raw;

	if (c->off + 4 > c->len)
		return -1;
	memcpy(&raw, c->data + c->off, 4);
	*v = le32toh(raw);
	c->off += 4;
	return 0;
}

static int get_u64(struct cursor *c, uint64_t *v)
{
	uint64_t raw;

	if (c->off + 8 > c->len)
		return -1;
	memcpy(&raw, c->data + c->off, 8);
	*v = le64toh(raw);
	c->off += 8;
	return 0;
}

static int get_str(struct cursor *c, char *out, size_t outsz)
{
	uint16_t slen;

	if (get_u16(c, &slen) < 0)
		return -1;
	if (c->off + slen > c->len)
		return -1;
	if (slen >= outsz)
		return -1;
	memcpy(out, c->data + c->off, slen);
	out[slen] = '\0';
	c->off += slen;
	return 0;
}

/* Builder that reserves the 4-byte size at the front. */
struct reply {
	uint8_t *buf;
	size_t cap;
	size_t off;
};

static void put_u8(struct reply *r, uint8_t v)
{
	if (r->off + 1 <= r->cap)
		r->buf[r->off++] = v;
}

static void put_u16(struct reply *r, uint16_t v)
{
	uint16_t raw = htole16(v);

	if (r->off + 2 <= r->cap) {
		memcpy(r->buf + r->off, &raw, 2);
		r->off += 2;
	}
}

static void put_u32(struct reply *r, uint32_t v)
{
	uint32_t raw = htole32(v);

	if (r->off + 4 <= r->cap) {
		memcpy(r->buf + r->off, &raw, 4);
		r->off += 4;
	}
}

static void put_u64(struct reply *r, uint64_t v)
{
	uint64_t raw = htole64(v);

	if (r->off + 8 <= r->cap) {
		memcpy(r->buf + r->off, &raw, 8);
		r->off += 8;
	}
}

static void put_qid(struct reply *r, const struct p9qid *q)
{
	put_u8(r, q->type);
	put_u32(r, q->version);
	put_u64(r, q->path);
}

static void put_str(struct reply *r, const char *s)
{
	size_t slen = strlen(s);

	put_u16(r, (uint16_t)slen);
	if (r->off + slen <= r->cap) {
		memcpy(r->buf + r->off, s, slen);
		r->off += slen;
	}
}

static void reply_start(struct reply *r, uint8_t type, uint16_t tag)
{
	r->off = 0;
	put_u32(r, 0);	/* patched by reply_send() */
	put_u8(r, type);
	put_u16(r, tag);
}

static int reply_send(int fd, struct reply *r)
{
	uint32_t size = htole32((uint32_t)r->off);

	memcpy(r->buf, &size, 4);
	return write_full(fd, r->buf, r->off);
}

static int reply_error(int fd, uint16_t tag, int err, struct reply *r)
{
	reply_start(r, P9_RLERROR, tag);
	put_u32(r, (uint32_t)(err > 0 ? err : EIO));
	return reply_send(fd, r);
}

static int reply_empty(int fd, uint8_t type, uint16_t tag, struct reply *r)
{
	reply_start(r, type, tag);
	return reply_send(fd, r);
}

static uint8_t *srv_in;
static uint8_t *srv_out;

static int srv_handle(int fd, uint32_t total, uint8_t *in)
{
	uint8_t type = in[4];
	uint16_t tag;
	struct cursor c = { in + 7, (size_t)(total - 7), 0 };
	struct reply r = { srv_out, MAX_MSIZE, 0 };

	memcpy(&tag, in + 5, 2);
	tag = le16toh(tag);

	switch (type) {
	case P9_TVERSION: {
		uint32_t msize;
		char version[64];
		uint32_t use;

		if (get_u32(&c, &msize) < 0 || get_str(&c, version, sizeof(version)) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		say("WT_SERVER_TVERSION msize=%u version=%s\n", msize, version);
		if (strcmp(version, "9P2000.L") != 0)
			return reply_error(fd, tag, EPROTONOSUPPORT, &r);
		use = msize;
		if (use > SERVER_MSIZE)
			use = SERVER_MSIZE;
		if (use < 4096)
			use = 4096;
		fid_drop_all();
		reply_start(&r, P9_RVERSION, tag);
		put_u32(&r, use);
		put_str(&r, "9P2000.L");
		return reply_send(fd, &r);
	}
	case P9_TATTACH: {
		uint32_t fid, afid, n_uname;
		char uname[256], aname[256];
		struct srv_fid *f;
		struct p9qid qid = {0};
		char path[1200];

		if (get_u32(&c, &fid) < 0 || get_u32(&c, &afid) < 0 ||
		    get_str(&c, uname, sizeof(uname)) < 0 ||
		    get_str(&c, aname, sizeof(aname)) < 0 ||
		    get_u32(&c, &n_uname) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_new(fid);
		if (!f)
			return reply_error(fd, tag, ENOMEM, &r);
		fid_clear(f);
		f->rel[0] = '\0';
		fid_rootpath(f, path, sizeof(path));
		if (qid_for_path(path, &qid) < 0)
			return reply_error(fd, tag, errno, &r);
		say("WT_SERVER_ATTACH fid=%u aname=%s qidpath=%llu\n",
		    fid, aname, (unsigned long long)qid.path);
		reply_start(&r, P9_RATTACH, tag);
		put_qid(&r, &qid);
		return reply_send(fd, &r);
	}
	case P9_TWALK: {
		uint32_t oldfid, newfid;
		uint16_t nwname, i;
		struct srv_fid *old, *nw;
		struct p9qid qids[64] = {{0}};
		uint16_t walked = 0;

		if (get_u32(&c, &oldfid) < 0 || get_u32(&c, &newfid) < 0 ||
		    get_u16(&c, &nwname) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		if (nwname > 64)
			return reply_error(fd, tag, EINVAL, &r);
		old = fid_get(oldfid);
		if (!old)
			return reply_error(fd, tag, EBADF, &r);
		if (newfid != oldfid) {
			nw = fid_new(newfid);
			if (!nw)
				return reply_error(fd, tag, ENOMEM, &r);
			fid_clear(nw);
			snprintf(nw->rel, sizeof(nw->rel), "%s", old->rel);
		} else {
			nw = old;
		}
		for (i = 0; i < nwname; i++) {
			char name[256];
			char next[512];
			char path[1200];
			size_t rl;

			if (get_str(&c, name, sizeof(name)) < 0 ||
			    !name[0] || !strcmp(name, ".") || !strcmp(name, "..") ||
			    strchr(name, '/'))
				return reply_error(fd, tag, ENOENT, &r);
			rl = strlen(nw->rel);
			if ((size_t)snprintf(next, sizeof(next), "%s%s%s",
					     nw->rel, rl ? "/" : "", name) >= sizeof(next))
				return reply_error(fd, tag, ENAMETOOLONG, &r);
			fid_rootpath(nw, path, sizeof(path));
			/* path currently reflects the old rel; rebuild for next */
			if (rl)
				snprintf(path, sizeof(path), "%s/%s/%s", SERVER_ROOT, nw->rel, name);
			else
				snprintf(path, sizeof(path), "%s/%s", SERVER_ROOT, name);
			if (qid_for_path(path, &qids[walked]) < 0)
				return reply_error(fd, tag, ENOENT, &r);
			snprintf(nw->rel, sizeof(nw->rel), "%s", next);
			walked++;
		}
		if (!nwname) {
			struct p9qid q;

			if (qid_for_path(SERVER_ROOT, &q) < 0)
				return reply_error(fd, tag, errno, &r);
		}
		say("WT_SERVER_WALK oldfid=%u newfid=%u nwname=%u walked=%u\n",
		    oldfid, newfid, nwname, walked);
		reply_start(&r, P9_RWALK, tag);
		put_u16(&r, walked);
		for (i = 0; i < walked; i++)
			put_qid(&r, &qids[i]);
		return reply_send(fd, &r);
	}
	case P9_TLOPEN: {
		uint32_t fid, flags;
		struct srv_fid *f;
		char path[1200];
		struct stat st;
		struct p9qid q;
		int bfd;

		if (get_u32(&c, &fid) < 0 || get_u32(&c, &flags) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(fid);
		if (!f)
			return reply_error(fd, tag, EBADF, &r);
		fid_rootpath(f, path, sizeof(path));
		bfd = open(path, O_RDWR | O_CLOEXEC);
		if (bfd < 0)
			return reply_error(fd, tag, errno, &r);
		if (fstat(bfd, &st) < 0) {
			int e = errno;

			close(bfd);
			return reply_error(fd, tag, e, &r);
		}
		close(f->fd);
		f->fd = bfd;
		q.type = S_ISDIR(st.st_mode) ? P9_QTDIR : 0;
		q.version = 1;
		q.path = (uint64_t)st.st_ino;
		say("WT_SERVER_LOPEN fid=%u flags=0x%x\n", fid, flags);
		reply_start(&r, P9_RLOPEN, tag);
		put_qid(&r, &q);
		put_u32(&r, 0);	/* iounit: derive from msize */
		return reply_send(fd, &r);
	}
	case P9_TGETATTR: {
		uint32_t fid;
		uint64_t mask;
		struct srv_fid *f;
		char path[1200];
		struct stat st;
		struct p9qid q;

		if (get_u32(&c, &fid) < 0 || get_u64(&c, &mask) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(fid);
		if (!f)
			return reply_error(fd, tag, EBADF, &r);
		fid_rootpath(f, path, sizeof(path));
		if (stat(path, &st) < 0)
			return reply_error(fd, tag, errno, &r);
		q.type = S_ISDIR(st.st_mode) ? P9_QTDIR : 0;
		q.version = 1;
		q.path = (uint64_t)st.st_ino;
		reply_start(&r, P9_RGETATTR, tag);
		put_u64(&r, P9_STATS_ALL);
		put_qid(&r, &q);
		put_u32(&r, (uint32_t)st.st_mode);
		put_u32(&r, (uint32_t)st.st_uid);
		put_u32(&r, (uint32_t)st.st_gid);
		put_u64(&r, (uint64_t)st.st_nlink);
		put_u64(&r, (uint64_t)st.st_rdev);
		put_u64(&r, (uint64_t)st.st_size);
		put_u64(&r, 4096);
		put_u64(&r, (uint64_t)st.st_blocks);
		put_u64(&r, (uint64_t)st.st_atim.tv_sec);
		put_u64(&r, (uint64_t)st.st_atim.tv_nsec);
		put_u64(&r, (uint64_t)st.st_mtim.tv_sec);
		put_u64(&r, (uint64_t)st.st_mtim.tv_nsec);
		put_u64(&r, (uint64_t)st.st_ctim.tv_sec);
		put_u64(&r, (uint64_t)st.st_ctim.tv_nsec);
		put_u64(&r, 0);	/* btime_sec */
		put_u64(&r, 0);	/* btime_nsec */
		put_u64(&r, 0);	/* gen */
		put_u64(&r, 0);	/* data_version */
		return reply_send(fd, &r);
	}
	case P9_TSETATTR: {
		uint32_t fid, valid, mode, uid, gid;
		uint64_t size, atime_sec, atime_nsec, mtime_sec, mtime_nsec;
		struct srv_fid *f;
		char path[1200];

		if (get_u32(&c, &fid) < 0 || get_u32(&c, &valid) < 0 ||
		    get_u32(&c, &mode) < 0 || get_u32(&c, &uid) < 0 ||
		    get_u32(&c, &gid) < 0 || get_u64(&c, &size) < 0 ||
		    get_u64(&c, &atime_sec) < 0 || get_u64(&c, &atime_nsec) < 0 ||
		    get_u64(&c, &mtime_sec) < 0 || get_u64(&c, &mtime_nsec) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(fid);
		if (!f)
			return reply_error(fd, tag, EBADF, &r);
		fid_rootpath(f, path, sizeof(path));
		if (valid & P9_ATTR_MODE) {
			if (chmod(path, (mode_t)(mode & 07777)) < 0)
				return reply_error(fd, tag, errno, &r);
		}
		if (valid & (P9_ATTR_UID | P9_ATTR_GID)) {
			uid_t u = (valid & P9_ATTR_UID) ? (uid_t)uid : (uid_t)-1;
			gid_t g = (valid & P9_ATTR_GID) ? (gid_t)gid : (gid_t)-1;

			if (chown(path, u, g) < 0)
				return reply_error(fd, tag, errno, &r);
		}
		if (valid & P9_ATTR_SIZE) {
			if (truncate(path, (off_t)size) < 0)
				return reply_error(fd, tag, errno, &r);
		}
		if (valid & (P9_ATTR_ATIME | P9_ATTR_MTIME)) {
			struct timespec ts[2];

			if (valid & P9_ATTR_ATIME_SET) {
				ts[0].tv_sec = (time_t)atime_sec;
				ts[0].tv_nsec = (long)atime_nsec;
			} else {
				ts[0].tv_sec = 0;
				ts[0].tv_nsec = UTIME_NOW;
			}
			if (valid & P9_ATTR_MTIME_SET) {
				ts[1].tv_sec = (time_t)mtime_sec;
				ts[1].tv_nsec = (long)mtime_nsec;
			} else {
				ts[1].tv_sec = 0;
				ts[1].tv_nsec = UTIME_NOW;
			}
			if (utimensat(AT_FDCWD, path, ts, 0) < 0)
				return reply_error(fd, tag, errno, &r);
		}
		say("WT_SERVER_SETATTR fid=%u valid=0x%x size=%llu\n",
		    fid, valid, (unsigned long long)size);
		return reply_empty(fd, P9_RSETATTR, tag, &r);
	}
	case P9_TFSYNC: {
		uint32_t fid, datasync;
		struct srv_fid *f;

		if (get_u32(&c, &fid) < 0 || get_u32(&c, &datasync) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(fid);
		if (!f)
			return reply_error(fd, tag, EBADF, &r);
		if (f->fd >= 0)
			(void)fsync(f->fd);
		say("WT_SERVER_FSYNC fid=%u\n", fid);
		return reply_empty(fd, P9_RFSYNC, tag, &r);
	}
	case P9_TREAD: {
		uint32_t fid, count;
		uint64_t offset;
		struct srv_fid *f;
		char path[1200];
		int bfd = -1, using = -1;
		ssize_t got;

		if (get_u32(&c, &fid) < 0 || get_u64(&c, &offset) < 0 ||
		    get_u32(&c, &count) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(fid);
		if (!f)
			return reply_error(fd, tag, EBADF, &r);
		if (f->fd >= 0) {
			using = f->fd;
		} else {
			fid_rootpath(f, path, sizeof(path));
			bfd = open(path, O_RDONLY | O_CLOEXEC);
			if (bfd < 0)
				return reply_error(fd, tag, errno, &r);
			using = bfd;
		}
		if (count > MAX_MSIZE - 200)
			count = MAX_MSIZE - 200;
		got = pread(using, srv_out + 11, count, (off_t)offset);
		if (bfd >= 0)
			close(bfd);
		if (got < 0)
			return reply_error(fd, tag, errno, &r);
		reply_start(&r, P9_RREAD, tag);
		put_u32(&r, (uint32_t)got);
		/* The payload was read directly behind the 11-byte header. */
		if (r.off == 11 && 11 + (size_t)got <= r.cap)
			r.off = 11 + (size_t)got;
		return reply_send(fd, &r);
	}
	case P9_TWRITE: {
		uint32_t fid, count, done = 0;
		uint64_t offset;
		struct srv_fid *f;

		if (get_u32(&c, &fid) < 0 || get_u64(&c, &offset) < 0 ||
		    get_u32(&c, &count) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		if (c.off + count > c.len)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(fid);
		if (!f || f->fd < 0)
			return reply_error(fd, tag, EBADF, &r);
		say("WT_SERVER_WRITE off=%llu count=%u\n",
		    (unsigned long long)offset, count);
		while (done < count) {
			ssize_t put = pwrite(f->fd, c.data + c.off + done,
					     count - done, (off_t)(offset + done));

			if (put < 0) {
				if (errno == EINTR)
					continue;
				return reply_error(fd, tag, errno, &r);
			}
			if (put == 0)
				break;
			done += (uint32_t)put;
		}
		if (fsync(f->fd) < 0)
			(void)0;
		reply_start(&r, P9_RWRITE, tag);
		put_u32(&r, done);
		return reply_send(fd, &r);
	}
	case P9_TCLUNK: {
		uint32_t fid;

		if (get_u32(&c, &fid) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		say("WT_SERVER_CLUNK fid=%u\n", fid);
		fid_drop(fid);
		return reply_empty(fd, P9_RCLUNK, tag, &r);
	}
	case P9_TFLUSH:
		return reply_empty(fd, P9_RFLUSH, tag, &r);
	case P9_TREMOVE: {
		uint32_t fid;
		struct srv_fid *f;
		char path[1200];

		if (get_u32(&c, &fid) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(fid);
		if (!f)
			return reply_error(fd, tag, EBADF, &r);
		fid_rootpath(f, path, sizeof(path));
		if (unlink(path) < 0)
			return reply_error(fd, tag, errno, &r);
		fid_drop(fid);
		return reply_empty(fd, P9_RREMOVE, tag, &r);
	}
	case P9_TUNLINKAT: {
		uint32_t dfid;
		char name[256];
		uint32_t flags;
		struct srv_fid *f;
		char path[1200];

		if (get_u32(&c, &dfid) < 0 || get_str(&c, name, sizeof(name)) < 0 ||
		    get_u32(&c, &flags) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(dfid);
		if (!f)
			return reply_error(fd, tag, EBADF, &r);
		if (f->rel[0])
			snprintf(path, sizeof(path), "%s/%s/%s", SERVER_ROOT, f->rel, name);
		else
			snprintf(path, sizeof(path), "%s/%s", SERVER_ROOT, name);
		if (unlink(path) < 0)
			return reply_error(fd, tag, errno, &r);
		return reply_empty(fd, P9_RUNLINKAT, tag, &r);
	}
	case P9_TSTATFS: {
		uint32_t fid;
		struct srv_fid *f;
		struct statvfs sv;
		char path[1200];

		if (get_u32(&c, &fid) < 0)
			return reply_error(fd, tag, EINVAL, &r);
		f = fid_get(fid);
		if (!f)
			return reply_error(fd, tag, EBADF, &r);
		fid_rootpath(f, path, sizeof(path));
		if (statvfs(path, &sv) < 0)
			return reply_error(fd, tag, errno, &r);
		reply_start(&r, P9_RSTATFS, tag);
		put_u32(&r, 0x01021997);
		put_u32(&r, (uint32_t)sv.f_bsize);
		put_u64(&r, (uint64_t)sv.f_blocks);
		put_u64(&r, (uint64_t)sv.f_bfree);
		put_u64(&r, (uint64_t)sv.f_bavail);
		put_u64(&r, (uint64_t)sv.f_files);
		put_u64(&r, (uint64_t)sv.f_ffree);
		put_u64(&r, (uint64_t)sv.f_fsid);
		put_u32(&r, (uint32_t)sv.f_namemax);
		return reply_send(fd, &r);
	}
	default:
		say("WT_SERVER_UNSUPPORTED type=%u tag=%u\n", type, tag);
		return reply_error(fd, tag, ENOSYS, &r);
	}
}

static void server_handle_connection(int cfd)
{
	for (;;) {
		uint32_t total;
		uint32_t raws;

		if (read_full(cfd, &raws, 4) < 0)
			break;
		total = le32toh(raws);
		if (total < 7 || total > MAX_MSIZE)
			break;
		if (read_full(cfd, srv_in + 4, total - 4) < 0)
			break;
		if (srv_handle(cfd, total, srv_in) < 0)
			break;
	}
}

static void server_loop(int lfd)
{
	for (;;) {
		int cfd = accept(lfd, NULL, NULL);

		if (cfd < 0) {
			if (errno == EINTR)
				continue;
			break;
		}
		say("WT_SERVER_ACCEPT\n");
		server_handle_connection(cfd);
		say("WT_SERVER_DISCONNECT\n");
		close(cfd);
	}
}

static int bring_up_loopback(void)
{
	int s = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
	struct ifreq ifr;

	if (s < 0)
		return -errno;
	memset(&ifr, 0, sizeof(ifr));
	strncpy(ifr.ifr_name, "lo", IFNAMSIZ - 1);
	if (ioctl(s, SIOCGIFFLAGS, &ifr) < 0) {
		int e = errno;

		close(s);
		return -e;
	}
	ifr.ifr_flags |= IFF_UP | IFF_RUNNING;
	if (ioctl(s, SIOCSIFFLAGS, &ifr) < 0) {
		int e = errno;

		close(s);
		return -e;
	}
	close(s);
	return 0;
}

/* ------------------------------------------------------------------ */
/* Test driver                                                         */
/* ------------------------------------------------------------------ */

static int write_all_fd(int fd, const unsigned char *buf, size_t len)
{
	size_t done = 0;

	while (done < len) {
		ssize_t n = write(fd, buf + done, len - done);

		if (n < 0) {
			if (errno == EINTR)
				continue;
			return -errno;
		}
		if (n == 0)
			return -EIO;
		done += (size_t)n;
	}
	return 0;
}

static int read_back(const char *path, unsigned char *buf, size_t len)
{
	int fd = open(path, O_RDONLY | O_CLOEXEC);
	size_t done = 0;

	if (fd < 0)
		return -errno;
	while (done < len) {
		ssize_t n = read(fd, buf + done, len - done);

		if (n < 0) {
			if (errno == EINTR)
				continue;
			close(fd);
			return -errno;
		}
		if (n == 0)
			break;
		done += (size_t)n;
	}
	close(fd);
	if (done != len)
		return -EIO;
	return 0;
}

static uint64_t fnv1a(const unsigned char *p, size_t n)
{
	uint64_t h = 1469598103934665603ULL;
	size_t i;

	for (i = 0; i < n; i++) {
		h ^= p[i];
		h *= 1099511628211ULL;
	}
	return h;
}

static void power_off(void)
{
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
}

int main(void)
{
	unsigned char fixture[FILE_SIZE];
	unsigned char got[FILE_SIZE];
	int listen_fd;
	struct sockaddr_in addr;
	pid_t server;
	int rc;
	int fd;
	struct iovec iov;
	long wrc;
	unsigned long changed_outside = 0;
	unsigned long changed_page0 = 0;
	unsigned long changed_before = 0;
	unsigned long changed_after = 0;
	unsigned long target_bad = 0;
	long first_outside = -1;
	unsigned long i;

	setvbuf(stdout, NULL, _IONBF, 0);
	say("WT_BEGIN reproducer=netfs-writethrough-stream\n");
	say("WT_CONFIG file_size=%lu page=%lu write_off=%lu write_len=%lu fill=0x%02x new=0x%02x\n",
	    FILE_SIZE, PAGE_BYTES, WRITE_OFF, WRITE_LEN, FILL_BYTE, NEW_BYTE);
	srv_in = malloc(MAX_MSIZE);
	srv_out = malloc(MAX_MSIZE);
	if (!srv_in || !srv_out) {
		say("WT_NO_MEMORY\n");
		goto out;
	}

	if (mkdir(SERVER_ROOT, 0777) < 0 && errno != EEXIST)
		say("WT_MKDIR_FAILED path=%s errno=%d\n", SERVER_ROOT, errno);
	if (mount("tmpfs", SERVER_ROOT, "tmpfs", 0, "size=32m") < 0)
		say("WT_TMPFS_MOUNT_FAILED errno=%d\n", errno);
	else
		say("WT_TMPFS_MOUNTED\n");

	memset(fixture, FILL_BYTE, sizeof(fixture));
	fd = open(FIXTURE_PATH, O_CREAT | O_TRUNC | O_RDWR | O_CLOEXEC, 0666);
	if (fd < 0) {
		say("WT_FIXTURE_OPEN_FAILED errno=%d\n", errno);
		goto out;
	}
	rc = write_all_fd(fd, fixture, sizeof(fixture));
	close(fd);
	if (rc < 0) {
		say("WT_FIXTURE_WRITE_FAILED rc=%d\n", rc);
		goto out;
	}
	say("WT_FIXTURE_READY path=%s size=%lu\n", FIXTURE_PATH, FILE_SIZE);

	rc = bring_up_loopback();
	say("WT_LOOPBACK_UP rc=%d\n", rc);
	if (rc < 0)
		goto out;

	listen_fd = socket(AF_INET, SOCK_STREAM | SOCK_CLOEXEC, 0);
	if (listen_fd < 0) {
		say("WT_SOCKET_FAILED errno=%d\n", errno);
		goto out;
	}
	{
		int one = 1;

		setsockopt(listen_fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one));
	}
	memset(&addr, 0, sizeof(addr));
	addr.sin_family = AF_INET;
	addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	addr.sin_port = htons(SERVER_PORT);
	if (bind(listen_fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
		say("WT_BIND_FAILED errno=%d\n", errno);
		goto out;
	}
	if (listen(listen_fd, 8) < 0) {
		say("WT_LISTEN_FAILED errno=%d\n", errno);
		goto out;
	}
	say("WT_SERVER_LISTEN port=%d\n", SERVER_PORT);

	server = fork();
	if (server < 0) {
		say("WT_FORK_FAILED errno=%d\n", errno);
		goto out;
	}
	if (server == 0) {
		close(STDIN_FILENO);
		server_loop(listen_fd);
		_exit(0);
	}

	if (mkdir(MOUNT_POINT, 0777) < 0 && errno != EEXIST)
		say("WT_MKDIR_FAILED path=%s errno=%d\n", MOUNT_POINT, errno);
	rc = mount("127.0.0.1", MOUNT_POINT, "9p", 0,
		   "trans=tcp,port=5640,version=9p2000.L,msize=65536,"
		   "cache=loose,uname=root,aname=/");
	say("WT_MOUNT rc=%d errno=%d\n", rc, rc < 0 ? errno : 0);
	if (rc < 0)
		goto stop_server;

	fd = open(MOUNT_POINT "/stream.bin", O_WRONLY | O_CLOEXEC);
	say("WT_OPEN rc=%d errno=%d\n", fd, fd < 0 ? errno : 0);
	if (fd < 0)
		goto stop_server;

	iov.iov_base = (void *)(fixture + WRITE_OFF);
	iov.iov_len = WRITE_LEN;
	memset(fixture + WRITE_OFF, NEW_BYTE, WRITE_LEN);
	wrc = syscall(SYS_pwritev2, fd, &iov, 1, (unsigned long)WRITE_OFF,
		      0UL, (unsigned long)RWF_DSYNC);
	say("WT_WRITE rc=%ld errno=%d offset=%lu length=%lu\n",
	    wrc, wrc < 0 ? errno : 0, WRITE_OFF, WRITE_LEN);
	close(fd);

	rc = read_back(FIXTURE_PATH, got, sizeof(got));
	say("WT_READBACK rc=%d errno=%d\n", rc, rc < 0 ? -rc : 0);
	if (rc < 0)
		goto stop_server;

	for (i = 0; i < FILE_SIZE; i++) {
		unsigned char expected = FILL_BYTE;

		if (i >= WRITE_OFF && i < WRITE_OFF + WRITE_LEN) {
			expected = NEW_BYTE;
			if (got[i] != expected)
				target_bad++;
			continue;
		}
		if (got[i] != expected) {
			if (i < PAGE_BYTES)
				changed_page0++;
			else if (i < WRITE_OFF)
				changed_before++;
			else
				changed_after++;
			if (first_outside < 0)
				first_outside = (long)i;
		}
	}
	changed_outside = changed_page0 + changed_before + changed_after;
	say("WT_CHECK target_bad=%lu changed_outside=%lu page0_changed=%lu "
	    "same_page_before_changed=%lu same_page_after_changed=%lu "
	    "first_outside=%ld\n",
	    target_bad, changed_outside, changed_page0, changed_before,
	    changed_after, first_outside);
	say("WT_CHECK page0_fnv=0x%016llx page1_fnv=0x%016llx\n",
	    (unsigned long long)fnv1a(got, PAGE_BYTES),
	    (unsigned long long)fnv1a(got + PAGE_BYTES, PAGE_BYTES));
	if (first_outside >= 0 && first_outside + 4 <= (long)FILE_SIZE)
		say("WT_CHECK first_outside_sample=%02x%02x%02x%02x\n",
		    got[first_outside], got[first_outside + 1],
		    got[first_outside + 2], got[first_outside + 3]);

	if (wrc == (long)WRITE_LEN && target_bad == 0 && changed_outside > 0)
		say("WT_RESULT=CORRUPTED changed_outside=%lu\n", changed_outside);
	else if (wrc == (long)WRITE_LEN && target_bad == 0 && changed_outside == 0)
		say("WT_RESULT=CLEAN changed_outside=0\n");
	else
		say("WT_RESULT=UNEXPECTED write_rc=%ld target_bad=%lu changed_outside=%lu\n",
		    wrc, target_bad, changed_outside);

stop_server:
	say("WT_END\n");
	kill(server, SIGTERM);
	(void)waitpid(server, NULL, 0);
	close(listen_fd);
out:
	say("WT_EXIT\n");
	power_off();
	return 0;
}
