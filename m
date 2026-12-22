Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940517;
	b=1igsYR1LCxW9Maqvy29xbVdsIWjcp3BzAOb2H1Ve8WF8urqpH4i8VO4F2bttQsaBhzWt
	 3nrXesw6FbDyxtgvjj8bTJWNEmKix2VIduFrUMixWVbEO+7tMC6AKyERZWoK92Y1kfJvW
	 2949wy/wu0mupfz5sKcUS5m/YZpKnahfj1O9t/jKTfm5r8z4Pe0Uu6weYsHVKvC5Rrne5
	 5kDkl8W3TcTfZBdWnyTuBX5gwrMNotk3n+2wn8ULRnPPIDmSgP1lRu/nCMZgs6toakiNe
	 2dturjY3uUjBQ9mGG5XQdWVDdv39xwJQ5zSf/nAsKpKNKXp6Yifqs1GAlPlX8Q/htfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1AmtcjZB1ZSOS5GuwgVxE/UTigtmkNqMxiWZIbj1CK8=;
	b=VAo3T9QDaNMzvbFytc7SkgL+QP7K/75zAuX4WsW635L0gaVRPy2Gy1xrR2smOLP9Bgj2
	 qzo7L+uqeUtO1JokE4fWrYwZsOCn5UJV5lemtlYIWqkyCHqQZlM7zJ9ZwFfbwlGdTxGnu
	 UPZr4HZAAmRZur6PXQoTAh6aNnibumFW2a2QMV1IlArkZQhtqFrWJav4mrld8PAURd7PW
	 f6mPZ6EpCWswCUK+wMcz1s5AfxgDe4hdqbTSxgcx4i3uTAblfMUdDIlyF2rVP9eVepN2x
	 ruw1S2sCTW3qoErAzx4N89BlUFPkpOeOFxHxe8x40+4dJLl2PC+4iSDH29VZ0drwExg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzqAXBL4;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E181606A33A
	for <netfs@lists.linux.dev>; Tue, 22 Dec 2026 11:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E181606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzqAXBL4
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d1aec63541so281938b3a.3
        for <netfs@lists.linux.dev>; Tue, 22 Dec 2026 03:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940516; x=1798545316; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AmtcjZB1ZSOS5GuwgVxE/UTigtmkNqMxiWZIbj1CK8=;
        b=IzqAXBL4gjyxZUrmvnDQAym0etC5PyzNaP4aPhgKawabxeuvOOXQ7PownGJh6I0cUr
         4W8BgE5BWwgC52KdgLPYWHSh7Tywj/uxEqmkE0MzjENGMHkHc/BdohCtb9sApXf8Xm/v
         CwO3IQN3RJbuiUpBanhxfVMaqHyOGeznmEMJcJI5CgJFzeu8XASwwtO2g2riJ5gcbeMO
         CShRgJPsF+tYcpX8jRs5HHAm2rsayHpkksl0cEEYk3T82AXJ6kKfuAE51HUIDzlCAQPl
         aBUwJfBTKnEbDbpRVHhUgf2ey2+GkSDSRFntxptt2IaCZqWIKhgnxVvXZtG+i0dyV0K9
         BqFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940516; x=1798545316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AmtcjZB1ZSOS5GuwgVxE/UTigtmkNqMxiWZIbj1CK8=;
        b=dmvvW2l8udc8nGzpZqjc2nsIMxi+mW+YuNtSse9CtYwH8RhRdo69vHhX+0mC0vmmkb
         Pz0gQh94CMV14NsHohGc5Z1Jj1NsmWoQuT2c4mQ+6EweVd89JcpRTQjpNBUjih/b+81a
         skKgyLiDn2/5IcwgVa8IC0rems7VOthsp1REg+Xqu0KeWrbgr5x4tte+f8T6mVV+SKUK
         nvAGFlIBp/6bDwxu5taUa0tbQxBXhhBuMwirvAZjnIXBWzMdPGFxv0G9x9V5cDT5sI45
         lJMz6LSfSgZX2M43tzXQMwl4Rz6570yN63V6YaiHlN5pPziRBNRG3Y5yv+lqQWY22YTY
         m1tg==
X-Forwarded-Encrypted: i=1; AL+hErFBzgy648v1YAS+txHp6dk+8LPLzHpkqgqYqb1Xo36XamE8lurrvajE7xkTtzvzlSf/rau5pQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHHY6IZcUnzdb+ZvrUYti5loNM0JoqIB4ITXz5uLKWI/BQFWffK
	47tdMpYgcrgsBEl4nm+w/9YnqfKMh9OW/T9N/eYzVXLMgeuQ0WFhzigqy5WVM9fd
X-Gm-Gg: AZFdTZd5xCVjjwI+8XFJEyYBI4HfRoePCm2dS27CcvYnPNCZWEZxt0eoe3wXuDpp1/Z
	s9lfsJHSNv+zuyilufAeaKsHwemSYHlcb/rdZFsB1X4Kn/OGjBJSamzrnNM4MlqBE2dmPsT7b0r
	K3zN8SESi/GpEvrB0K6QWsPF0QOytozX3DMwJ57b2j8ocTG+BWLEVfpjp/qGGAq3t8FvUbH2tTe
	agbvbsG7LrknDKdtBHA7SEiD0iGADQFZ35eDuFYykX2VVnkT6oAALi2ul79RFGZbEhcXCo5e0Et
	WwJCH26Zn27A7uq6ud+HIjJHf1dvbPsdBJmIvwtSxT41GJ3smiDYD87M89IV0jk29BTgJKRoLcu
	G4TResoa+BVUqamFJo5EzimZQp9VlLJDEhcCFRx6MquUgIbosuDQ6xyWlXdvNO/GY1rMvDWzTUz
	jd53pl9M8SSitl2Duz39NRkNqLnTsE13kwxFd5QU/wBrhdVG+TD/jOo/pe4ycCYYHkKsXUTCAx6
	WX7X46DOkqPugd2XtGp4FzB2ozzI/dQmlqJafvORE+/6q9CvP5r+D2lWXb292GtAH+tA/1NjSFx
	1OC7op3hMfhT+rjtE+NSRbybEOSZvZqBCJypg33UM6xcmfVpsE3qqa/zIo37kqiMLwhdJ0PhR4l
	hFDb5/ACNI+2vgpZjfD4P
X-Received: by 2002:a05:6a00:189a:b0:8e9:c1da:be4f with SMTP id d2e1a72fcca58-8f274e006a9mr1559695b3a.33.1797940516082;
        Tue, 22 Dec 2026 03:55:16 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm8093229b3a.46.2026.12.22.03.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:55:15 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Christian Schoenebeck <linux_oss@crudebyte.com>
Cc: David Howells <dhowells@redhat.com>,
	v9fs@lists.linux.dev,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] 9p: serialize setattr size updates against stat and writeback
Date: Tue, 22 Dec 2026 19:55:10 +0800
Message-ID: <20261222115510.83592-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

v9fs_vfs_setattr() and v9fs_vfs_setattr_dotl() hold inode->i_rwsem
exclusively (via notify_change()) when handling ATTR_SIZE, but call
truncate_setsize() and netfs_resize_file() without holding inode->i_lock
and without serializing against concurrent v9fs_stat2inode[_dotl]() or
v9fs_issue_write() updates.

This causes three problems across all 9p cache modes:

1. Concurrent v9fs_vfs_getattr[_dotl]() or v9fs_refresh_inode[_dotl]()
   (e.g. from lookup revalidation on open()) can receive a pre-truncate
   server size and write it to inode->i_size under inode->i_lock while
   v9fs_vfs_setattr[_dotl]() is inside truncate_setsize().  If that
   lands between i_size_write() and pagecache_isize_extended(), the
   inode size shrinks beneath the extension and hits
   WARN_ON(to > inode->i_size) at mm/truncate.c:902:

     WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x22e/0x370
     Call Trace:
      truncate_setsize+0x8d/0xb0
      v9fs_vfs_setattr_dotl+0x581/0x970
      notify_change+0x5ca/0x1340
      do_truncate+0x1b5/0x210
      do_ftruncate+0x386/0x680

   A stale stat reply arriving after setattr also regresses i_size and
   remote_i_size, while an early stat reply observing the new size during
   the setattr RPC can make the iattr->ia_size != i_size_read(inode)
   check skip truncate_pagecache(), netfs_resize_file(), and
   fscache_resize_cookie().

2. Commit 2c8f4742bb76 ("netfs: Fix potential for tearing in
   ->remote_i_size and ->zero_point") requires all netfs filesystems to
   hold inode->i_lock while updating i_size, _remote_i_size, or
   _zero_point, because all three share inode->i_size_seqcount on 32-bit
   SMP.  v9fs_stat2inode[_dotl]() and v9fs_issue_write() take
   inode->i_lock, but truncate_setsize() and netfs_resize_file() in
   v9fs_vfs_setattr[_dotl]() do not.

3. v9fs_vfs_setattr[_dotl]() only starts writeback with
   filemap_fdatawrite() instead of waiting for in-flight writeback to
   complete, so an asynchronous v9fs_issue_write() completion can race
   with a shrinking truncate and raise i_size and remote_i_size back
   past the truncated size.

Add an i_lock-protected odd/even sequence counter (size_seq) to
struct v9fs_inode.  v9fs_vfs_setattr() and v9fs_vfs_setattr_dotl() wait
for pending writeback via filemap_write_and_wait(), bump size_seq to odd
before issuing the size-changing RPC, and on success call a shared
v9fs_resize_inode() helper that updates i_size, _remote_i_size, and
_zero_point atomically via netfs_write_sizes() under inode->i_lock,
runs pagecache_isize_extended(), truncate_pagecache(), and
fscache_resize_cookie(), and finally bumps size_seq back to even (or
back to even on RPC failure).  v9fs_vfs_getattr[_dotl](),
v9fs_refresh_inode[_dotl](), and v9fs_issue_write() snapshot size_seq
before their RPC and skip updating the size fields if a resize was in
flight or intervened.

Observed on v7.4-rc7 during concurrent ftruncate(), open()/pread(), and
mmap() on a 9p2000.L mount.  Compile-tested with KASAN and -Werror, and
regression-tested over virtio-9p across cache=none, cache=readahead,
cache=mmap, and cache=loose.

Fixes: 059c138bc793 ("fs/9p: Use truncate_setsize instead of vmtruncate")
Fixes: 2c8f4742bb76 ("netfs: Fix potential for tearing in ->remote_i_size and ->zero_point")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Note: this complements the 2026-12-14 series
'9p: fix i_size corruption with cached mounts' (which targets
CACHE_WRITEBACK getattr/writeback ordering); the setattr vs stat
and i_lock/i_size_seqcount races fixed here affect all 9p cache
modes (including cache=none and cache=readahead) as well as
v9fs_refresh_inode[_dotl]() from lookup revalidation.

 fs/9p/v9fs.h           |  1 +
 fs/9p/v9fs_vfs.h       | 22 +++++++++-
 fs/9p/vfs_addr.c       | 34 ++++++++--------
 fs/9p/vfs_inode.c      | 91 ++++++++++++++++++++++++++++--------------
 fs/9p/vfs_inode_dotl.c | 65 +++++++++++++++---------------
 5 files changed, 133 insertions(+), 80 deletions(-)

diff --git a/fs/9p/v9fs.h b/fs/9p/v9fs.h
index 7603d0960689..46d081ca7d22 100644
--- a/fs/9p/v9fs.h
+++ b/fs/9p/v9fs.h
@@ -159,6 +159,7 @@ struct v9fs_inode {
 	struct netfs_inode netfs; /* Netfslib context and vfs inode */
 	struct p9_qid qid;
 	unsigned int cache_validity;
+	u64 size_seq; /* odd while setattr(ATTR_SIZE) is in flight; protected by i_lock */
 	struct mutex v_mutex;
 };
 
diff --git a/fs/9p/v9fs_vfs.h b/fs/9p/v9fs_vfs.h
index 5e7b60042498..4d2be6f5db40 100644
--- a/fs/9p/v9fs_vfs.h
+++ b/fs/9p/v9fs_vfs.h
@@ -66,9 +66,10 @@ void v9fs_evict_inode(struct inode *inode);
 #endif
 
 void v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
-		      struct super_block *sb, unsigned int flags);
+		      struct super_block *sb, unsigned int flags, u64 size_seq);
 void v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
-			   unsigned int flags);
+			   unsigned int flags, u64 size_seq);
+void v9fs_resize_inode(struct inode *inode, loff_t new_size);
 int v9fs_dir_release(struct inode *inode, struct file *filp);
 int v9fs_file_open(struct inode *inode, struct file *file);
 int v9fs_uflags2omode(int uflags, int extended);
@@ -88,6 +89,23 @@ static inline void v9fs_invalidate_inode_attr(struct inode *inode)
 	v9inode->cache_validity |= V9FS_INO_INVALID_ATTR;
 }
 
+static inline u64 v9fs_read_size_seq(struct inode *inode)
+{
+	u64 seq;
+
+	spin_lock(&inode->i_lock);
+	seq = V9FS_I(inode)->size_seq;
+	spin_unlock(&inode->i_lock);
+	return seq;
+}
+
+static inline void v9fs_bump_size_seq(struct inode *inode)
+{
+	spin_lock(&inode->i_lock);
+	V9FS_I(inode)->size_seq++;
+	spin_unlock(&inode->i_lock);
+}
+
 int v9fs_open_to_dotl_flags(int flags);
 
 #endif
diff --git a/fs/9p/vfs_addr.c b/fs/9p/vfs_addr.c
index 90756b2c3fdd..1d706c857513 100644
--- a/fs/9p/vfs_addr.c
+++ b/fs/9p/vfs_addr.c
@@ -56,6 +56,7 @@ static void v9fs_issue_write(struct netfs_io_subrequest *subreq)
 	struct p9_fid *fid = subreq->rreq->netfs_priv;
 	struct inode *inode = subreq->rreq->inode;
 	struct netfs_inode *ictx = netfs_inode(inode);
+	u64 size_seq = v9fs_read_size_seq(inode);
 	int err, len;
 
 	len = p9_client_write(fid, subreq->start, &subreq->io_iter, &err);
@@ -64,23 +65,24 @@ static void v9fs_issue_write(struct netfs_io_subrequest *subreq)
 		bool set = false;
 
 		spin_lock(&inode->i_lock);
-
-		/* We can read the sizes directly as we hold i_lock. */
-		i_size = inode->i_size;
-		remote = ictx->_remote_i_size;
-		zp = ictx->_zero_point;
-
-		if (end > i_size) {
-			i_size = end;
-			set = true;
+		if (!(size_seq & 1) && V9FS_I(inode)->size_seq == size_seq) {
+			/* We can read the sizes directly as we hold i_lock. */
+			i_size = inode->i_size;
+			remote = ictx->_remote_i_size;
+			zp = ictx->_zero_point;
+
+			if (end > i_size) {
+				i_size = end;
+				set = true;
+			}
+			if (end > remote) {
+				remote = end;
+				set = true;
+			}
+
+			if (set)
+				netfs_write_sizes(inode, i_size, remote, zp);
 		}
-		if (end > remote) {
-			remote = end;
-			set = true;
-		}
-
-		if (set)
-			netfs_write_sizes(inode, i_size, remote, zp);
 		spin_unlock(&inode->i_lock);
 
 		__set_bit(NETFS_SREQ_MADE_PROGRESS, &subreq->flags);
diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 73776416902c..cc6aa9fcedfd 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -232,6 +232,7 @@ struct inode *v9fs_alloc_inode(struct super_block *sb)
 	if (!v9inode)
 		return NULL;
 	v9inode->cache_validity = 0;
+	v9inode->size_seq = 0;
 	mutex_init(&v9inode->v_mutex);
 	return &v9inode->netfs.inode;
 }
@@ -437,7 +438,7 @@ static struct inode *v9fs_qid_iget(struct super_block *sb,
 	if (retval)
 		goto error;
 
-	v9fs_stat2inode(st, inode, sb, 0);
+	v9fs_stat2inode(st, inode, sb, 0, 0);
 	v9fs_set_netfs_context(inode);
 	v9fs_cache_inode_get_cookie(inode);
 	unlock_new_inode(inode);
@@ -992,6 +993,7 @@ v9fs_vfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	struct v9fs_session_info *v9ses;
 	struct p9_fid *fid;
 	struct p9_wstat *st;
+	u64 size_seq;
 
 	p9_debug(P9_DEBUG_VFS, "dentry: %p\n", dentry);
 	v9ses = v9fs_dentry2v9ses(dentry);
@@ -1011,19 +1013,54 @@ v9fs_vfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	if (IS_ERR(fid))
 		return PTR_ERR(fid);
 
+	size_seq = v9fs_read_size_seq(inode);
 	st = p9_client_stat(fid);
 	p9_fid_put(fid);
 	if (IS_ERR(st))
 		return PTR_ERR(st);
 
-	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb, 0);
-	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
+	v9fs_stat2inode(st, inode, dentry->d_sb, 0, size_seq);
+	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
 
 	p9stat_free(st);
 	kfree(st);
 	return 0;
 }
 
+/**
+ * v9fs_resize_inode - update local inode sizes and pagecache after setattr
+ * @inode: inode being resized (i_rwsem held exclusively, size_seq odd)
+ * @new_size: new file size applied on the server
+ */
+void v9fs_resize_inode(struct inode *inode, loff_t new_size)
+{
+	struct v9fs_inode *v9inode = V9FS_I(inode);
+	struct netfs_inode *ictx = &v9inode->netfs;
+	loff_t old_size;
+	uoff_t zp;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+
+	spin_lock(&inode->i_lock);
+	old_size = inode->i_size;
+	zp = min_t(uoff_t, ictx->_zero_point, (uoff_t)new_size);
+	netfs_write_sizes(inode, (uoff_t)new_size, (uoff_t)new_size, zp);
+	spin_unlock(&inode->i_lock);
+
+	if (new_size > old_size)
+		pagecache_isize_extended(inode, old_size, new_size);
+	truncate_pagecache(inode, new_size);
+
+#ifdef CONFIG_9P_FSCACHE
+	if (new_size != old_size &&
+	    (v9fs_inode2v9ses(inode)->cache & CACHE_FSCACHE))
+		fscache_resize_cookie(v9fs_inode_cookie(v9inode),
+				      new_size, new_size < old_size);
+#endif
+
+	v9fs_bump_size_seq(inode);
+}
+
 /**
  * v9fs_vfs_setattr - set file metadata
  * @idmap: idmap of the mount
@@ -1040,9 +1077,6 @@ static int v9fs_vfs_setattr(const struct mnt_idmap *idmap,
 	struct v9fs_session_info *v9ses;
 	struct p9_fid *fid = NULL;
 	struct p9_wstat wstat;
-#ifdef CONFIG_9P_FSCACHE
-	uoff_t old_size = i_size_read(inode);
-#endif
 
 	p9_debug(P9_DEBUG_VFS, "\n");
 	retval = setattr_prepare(&nop_mnt_idmap, dentry, iattr);
@@ -1084,35 +1118,29 @@ static int v9fs_vfs_setattr(const struct mnt_idmap *idmap,
 
 	/* Write all dirty data */
 	if (d_is_reg(dentry)) {
-		retval = filemap_fdatawrite(inode->i_mapping);
+		retval = filemap_write_and_wait(inode->i_mapping);
 		if (retval)
 			p9_debug(P9_DEBUG_ERROR,
 			    "flushing writeback during setattr returned %d\n", retval);
 	}
 
+	if (iattr->ia_valid & ATTR_SIZE)
+		v9fs_bump_size_seq(inode);
+
 	retval = p9_client_wstat(fid, &wstat);
 
 	if (use_dentry)
 		p9_fid_put(fid);
 
-	if (retval < 0)
+	if (retval < 0) {
+		if (iattr->ia_valid & ATTR_SIZE)
+			v9fs_bump_size_seq(inode);
 		return retval;
-
-	if ((iattr->ia_valid & ATTR_SIZE) &&
-		 iattr->ia_size != i_size_read(inode)) {
-		truncate_setsize(inode, iattr->ia_size);
-		netfs_resize_file(netfs_inode(inode), iattr->ia_size, true);
-
-#ifdef CONFIG_9P_FSCACHE
-		if (v9ses->cache & CACHE_FSCACHE) {
-			struct v9fs_inode *v9inode = V9FS_I(inode);
-
-			fscache_resize_cookie(v9fs_inode_cookie(v9inode),
-					      iattr->ia_size, iattr->ia_size < old_size);
-		}
-#endif
 	}
 
+	if (iattr->ia_valid & ATTR_SIZE)
+		v9fs_resize_inode(inode, iattr->ia_size);
+
 	v9fs_invalidate_inode_attr(inode);
 
 	setattr_copy(&nop_mnt_idmap, inode, iattr);
@@ -1126,12 +1154,13 @@ static int v9fs_vfs_setattr(const struct mnt_idmap *idmap,
  * @inode: inode to populate
  * @sb: superblock of filesystem
  * @flags: control flags (e.g. V9FS_STAT2INODE_KEEP_ISIZE)
+ * @size_seq: size sequence snapshot taken before the stat RPC
  *
  */
 
 void
 v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
-		 struct super_block *sb, unsigned int flags)
+		 struct super_block *sb, unsigned int flags, u64 size_seq)
 {
 	umode_t mode;
 	struct v9fs_session_info *v9ses = sb->s_fs_info;
@@ -1169,11 +1198,13 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 	inode->i_mode = mode;
 
 	spin_lock(&inode->i_lock);
-	netfs_write_remote_i_size(inode, stat->length);
-	if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
-		i_size_write(inode, stat->length);
-	/* not real number of blocks, but 512 byte ones ... */
-	inode->i_blocks = (stat->length + 512 - 1) >> 9;
+	if (!(size_seq & 1) && v9inode->size_seq == size_seq) {
+		netfs_write_remote_i_size(inode, stat->length);
+		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
+			i_size_write(inode, stat->length);
+		/* not real number of blocks, but 512 byte ones ... */
+		inode->i_blocks = (stat->length + 512 - 1) >> 9;
+	}
 	spin_unlock(&inode->i_lock);
 	v9inode->cache_validity &= ~V9FS_INO_INVALID_ATTR;
 }
@@ -1359,8 +1390,10 @@ int v9fs_refresh_inode(struct p9_fid *fid, struct inode *inode)
 	struct p9_wstat *st;
 	struct v9fs_session_info *v9ses;
 	unsigned int flags;
+	u64 size_seq;
 
 	v9ses = v9fs_inode2v9ses(inode);
+	size_seq = v9fs_read_size_seq(inode);
 	st = p9_client_stat(fid);
 	if (IS_ERR(st))
 		return PTR_ERR(st);
@@ -1377,7 +1410,7 @@ int v9fs_refresh_inode(struct p9_fid *fid, struct inode *inode)
 	 */
 	flags = (v9ses->cache & CACHE_LOOSE) ?
 		V9FS_STAT2INODE_KEEP_ISIZE : 0;
-	v9fs_stat2inode(st, inode, inode->i_sb, flags);
+	v9fs_stat2inode(st, inode, inode->i_sb, flags, size_seq);
 out:
 	p9stat_free(st);
 	kfree(st);
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index b224a0893177..ba0661f79979 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -125,7 +125,7 @@ static struct inode *v9fs_qid_iget_dotl(struct super_block *sb,
 	if (retval)
 		goto error;
 
-	v9fs_stat2inode_dotl(st, inode, 0);
+	v9fs_stat2inode_dotl(st, inode, 0, 0);
 	v9fs_set_netfs_context(inode);
 	v9fs_cache_inode_get_cookie(inode);
 	retval = v9fs_get_acl(inode, fid);
@@ -443,6 +443,7 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 	struct p9_fid *fid;
 	struct inode *inode = d_inode(dentry);
 	struct p9_stat_dotl *st;
+	u64 size_seq;
 
 	p9_debug(P9_DEBUG_VFS, "dentry: %p\n", dentry);
 	v9ses = v9fs_dentry2v9ses(dentry);
@@ -466,13 +467,14 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 	 * whatever it supports
 	 */
 
+	size_seq = v9fs_read_size_seq(inode);
 	st = p9_client_getattr_dotl(fid, P9_STATS_ALL);
 	p9_fid_put(fid);
 	if (IS_ERR(st))
 		return PTR_ERR(st);
 
-	v9fs_stat2inode_dotl(st, d_inode(dentry), 0);
-	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
+	v9fs_stat2inode_dotl(st, inode, 0, size_seq);
+	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
 	/* Change block size to what the server returned */
 	stat->blksize = st->st_blksize;
 
@@ -533,15 +535,11 @@ int v9fs_vfs_setattr_dotl(const struct mnt_idmap *idmap,
 {
 	int retval, use_dentry = 0;
 	struct inode *inode = d_inode(dentry);
-	struct v9fs_session_info __maybe_unused *v9ses;
 	struct p9_fid *fid = NULL;
 	struct p9_iattr_dotl p9attr = {
 		.uid = INVALID_UID,
 		.gid = INVALID_GID,
 	};
-#ifdef CONFIG_9P_FSCACHE
-	uoff_t old_size = i_size_read(inode);
-#endif
 
 	p9_debug(P9_DEBUG_VFS, "\n");
 
@@ -549,8 +547,6 @@ int v9fs_vfs_setattr_dotl(const struct mnt_idmap *idmap,
 	if (retval)
 		return retval;
 
-	v9ses = v9fs_dentry2v9ses(dentry);
-
 	p9attr.valid = v9fs_mapped_iattr_valid(iattr->ia_valid);
 	if (iattr->ia_valid & ATTR_MODE)
 		p9attr.mode = iattr->ia_mode;
@@ -582,30 +578,26 @@ int v9fs_vfs_setattr_dotl(const struct mnt_idmap *idmap,
 
 	/* Write all dirty data */
 	if (S_ISREG(inode->i_mode)) {
-		retval = filemap_fdatawrite(inode->i_mapping);
+		retval = filemap_write_and_wait(inode->i_mapping);
 		if (retval < 0)
 			p9_debug(P9_DEBUG_ERROR,
 			    "Flushing file prior to setattr failed: %d\n", retval);
 	}
 
+	if (iattr->ia_valid & ATTR_SIZE)
+		v9fs_bump_size_seq(inode);
+
 	retval = p9_client_setattr(fid, &p9attr);
 	if (retval < 0) {
+		if (iattr->ia_valid & ATTR_SIZE)
+			v9fs_bump_size_seq(inode);
 		if (use_dentry)
 			p9_fid_put(fid);
 		return retval;
 	}
 
-	if ((iattr->ia_valid & ATTR_SIZE) && iattr->ia_size !=
-		 i_size_read(inode)) {
-		truncate_setsize(inode, iattr->ia_size);
-		netfs_resize_file(netfs_inode(inode), iattr->ia_size, true);
-
-#ifdef CONFIG_9P_FSCACHE
-		if (v9ses->cache & CACHE_FSCACHE)
-			fscache_resize_cookie(v9fs_inode_cookie(V9FS_I(inode)),
-					      iattr->ia_size, iattr->ia_size < old_size);
-#endif
-	}
+	if (iattr->ia_valid & ATTR_SIZE)
+		v9fs_resize_inode(inode, iattr->ia_size);
 
 	v9fs_invalidate_inode_attr(inode);
 	setattr_copy(&nop_mnt_idmap, inode, iattr);
@@ -630,12 +622,13 @@ int v9fs_vfs_setattr_dotl(const struct mnt_idmap *idmap,
  * @stat: stat structure
  * @inode: inode to populate
  * @flags: ctrl flags (e.g. V9FS_STAT2INODE_KEEP_ISIZE)
+ * @size_seq: size sequence snapshot taken before the getattr RPC
  *
  */
 
 void
 v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
-		      unsigned int flags)
+		      unsigned int flags, u64 size_seq)
 {
 	umode_t mode;
 	struct v9fs_inode *v9inode = V9FS_I(inode);
@@ -656,10 +649,12 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 		inode->i_mode = mode;
 
 		spin_lock(&inode->i_lock);
-		netfs_write_remote_i_size(inode, stat->st_size);
-		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
-			i_size_write(inode, stat->st_size);
-		inode->i_blocks = stat->st_blocks;
+		if (!(size_seq & 1) && v9inode->size_seq == size_seq) {
+			netfs_write_remote_i_size(inode, stat->st_size);
+			if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
+				i_size_write(inode, stat->st_size);
+			inode->i_blocks = stat->st_blocks;
+		}
 		spin_unlock(&inode->i_lock);
 	} else {
 		if (stat->st_result_mask & P9_STATS_ATIME) {
@@ -686,13 +681,15 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 			inode->i_mode = mode;
 		}
 		spin_lock(&inode->i_lock);
-		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE) &&
-		    stat->st_result_mask & P9_STATS_SIZE) {
-			netfs_write_remote_i_size(inode, stat->st_size);
-			i_size_write(inode, stat->st_size);
+		if (!(size_seq & 1) && v9inode->size_seq == size_seq) {
+			if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE) &&
+			    stat->st_result_mask & P9_STATS_SIZE) {
+				netfs_write_remote_i_size(inode, stat->st_size);
+				i_size_write(inode, stat->st_size);
+			}
+			if (stat->st_result_mask & P9_STATS_BLOCKS)
+				inode->i_blocks = stat->st_blocks;
 		}
-		if (stat->st_result_mask & P9_STATS_BLOCKS)
-			inode->i_blocks = stat->st_blocks;
 		spin_unlock(&inode->i_lock);
 	}
 	if (stat->st_result_mask & P9_STATS_GEN)
@@ -958,8 +955,10 @@ int v9fs_refresh_inode_dotl(struct p9_fid *fid, struct inode *inode)
 	struct p9_stat_dotl *st;
 	struct v9fs_session_info *v9ses;
 	unsigned int flags;
+	u64 size_seq;
 
 	v9ses = v9fs_inode2v9ses(inode);
+	size_seq = v9fs_read_size_seq(inode);
 	st = p9_client_getattr_dotl(fid, P9_STATS_ALL);
 	if (IS_ERR(st))
 		return PTR_ERR(st);
@@ -975,7 +974,7 @@ int v9fs_refresh_inode_dotl(struct p9_fid *fid, struct inode *inode)
 	 */
 	flags = (v9ses->cache & CACHE_LOOSE) ?
 		V9FS_STAT2INODE_KEEP_ISIZE : 0;
-	v9fs_stat2inode_dotl(st, inode, flags);
+	v9fs_stat2inode_dotl(st, inode, flags, size_seq);
 out:
 	kfree(st);
 	return 0;

base-commit: 45cf2b26cf260ce66b89c390245579527ae60782
-- 
2.49.0

