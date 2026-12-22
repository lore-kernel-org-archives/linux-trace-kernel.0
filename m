Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933270;
	b=MqN6feNJBJ+WNTQOqlq0d8e7gybUBysv/85F0/1SdJSVTM3VxCWtebzuRCBREv+vHZG4
	 9yQ+sIwb8QfpxBmvr+el+mJU6QP6JsX42qZVD/M77d3cBVZLguttJD6IXFvHDGcpVoFTu
	 skRH9v0QvQaihTUpgCCGrS8fmYhokuf+h3K/TQ08Ti+O4lzq7dVIpTySSzyTFLqvkKg+q
	 N11ZJiguDVt2a7wPHnWV3yU/8JPCB5xi1JOm1gFZO6aMJKrd1HPOhnp7g8DewXv4vK/u7
	 cE4l+04dwb44dFcsC4YFOwkuWAdoAqzYv8P+ZNd0c2gODux0+tUOyjya35NZq+CvAxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=awDqvIDekXSowHrleW/+BxDjAIgJC9wu84u8+MpA/BA=;
	b=FhX4Vnyvh5BY/Arr0RkCyPqZBrgEJRp8MQ5DtRwdFPaa1yMH8O2ZhSlM9zCzG2qq/Enw
	 L3XXCW4Oqga8qZRDdpv82ciWr+GQ01aypiTSPgUWihh0WEBspSuOomN9EHOtwOZubuMAN
	 FnRgg001+QzIiQ6nVZLbFHIENdJNVQwOrWfHXRtaAihEw1mSDQ24VgyHxCAKJBS2opcXQ
	 Pbji6DwEyXVCXwzXxyj6JBorirjMoCVNJVF5hNS93StLG3xnM9/DXICxh2ggQrwi2m2nO
	 tm9JECMsosYx5M3DTa5OE/3Ff/brQIxHu71M8XKygxqgvocilJGyA6P0niEO0jcCZSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYiVfvSx;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E72606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYiVfvSx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so6795465e9.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933269; x=1798538069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=awDqvIDekXSowHrleW/+BxDjAIgJC9wu84u8+MpA/BA=;
        b=hYiVfvSxrGrmybvmliPoUSw1pygXUJWhvMRC7wieA/z6ngXmFyce8gVBABZWLl3sv5
         6OSvt2bb/BIefd3lqr54SKhbAbo++MGycWs3nveBwdge9yweKTrheHFp/7ogmWWsLQxd
         9+JqVYXcg6z3ZdwHBBaQ+0XT1eNTpT4DRtvp8074LAvA2ru5J/HepFmiogDJmGL1zYkX
         gQX8A/Tz5/1S/kgu8PfWPDGgM2ysZPm9/RpWKnoBI+luU43cWTY4FvcIYPZwsYXm9pg1
         Oo9Yy3TZfX4DaaGFXPHseCz3R6mQky/NdwQRwy1d3rBhuwxcSObH4ckHNVv+7q1QOuMt
         WoOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933269; x=1798538069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awDqvIDekXSowHrleW/+BxDjAIgJC9wu84u8+MpA/BA=;
        b=CEgAiLcJfSWDiMfH9GlavOzxNpdcgkLkQw1+dy1qVArM1BzvuO5aL2t9I+XnUDTL7E
         w2Fl+v+WkyUpAXmcIRQQW7v+SsLqRFDOCPibxhzBFIR20IZLiKHTDwm3o8i+1F3D+g5u
         8h8h9vDlZ1yfxQOLEQiXHrkhUoBV6MqvivOUjRIs0TLosmu6jJKMgjatSM7/IABOyWDj
         YGaIOhFkj8BJ3FfdXhVm1XmluyXpbrpM4MgZXKoaXd9fWY6kMmr9K64HuShkZJsGa/mF
         Q1rgqOAvlXfwaCL33obvkZs8EVEOKbbAZOxmGthx6S6K9iWNQIaUUHlWBWZ3m0PVQpEH
         rxbw==
X-Forwarded-Encrypted: i=1; AL+hErE8sTlGYYto9709CeJcaBFRKvm0lYLYcslyQU96Pger0UC0AFwIMlxwIE0S6Xc4IfjK9iSINy9heoozkOTyOeRbqkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOwZ7jW5eV3nVI+dTqg7MLeNoT2ntfH8O//e7i/8qTXIJQ4NAT
	3sP5VL4zzbpHAUUMXOsTErmi1cN1ItR92jJLEwQfwALfanX1KSw1tx0x
X-Gm-Gg: AZFdTZcpef4lmzF1EXOLQCpASvYtb2Ykw0ZU9e/6MJiDaCpfIndKJJixb07IjgzTH6H
	AgcOUI9qtKX4a2M12Z8sQFXTmSrwGuXl2cjDXleRZ3yCvdaKdkNTRJbbaru0886hKDu+ToLwfHL
	EbNEffX3lVqkE+Nh3mSM3w+r/2/SGdDLURwDqYSqNgEs6/5WXTph5TIEzl/A2UNK1NYNCe0lghq
	kNpszaHMbRLmArO7yZx/4fY1DCkkdC8Ayj+rcchm9797F8SsPAL/2voXXKUQajgTpxxrWRZKnKU
	GlCTEaEdme5GSTbyIz7Wy5fjVtHtmb87q2x3qhVMjroSX3GiOoSO16tqss+v7slyWsyvqLcdaLW
	tPPaLnep6icv8SqlIQXgXw6ACBcN1iu2KlqQlxq4uUKsBEB0mpQQI7RtJdxbhGqu2XCSRWOmVWf
	X2zfvDZuE3vomledcMKcZIcY1s1ZhDzseFJoXS7McJ/SFGuThpecvnMt4SFyAHA3X0k44A4MJCm
	67HrSGHsqcLUdNI/8O5RA4upTeikNVGWRZpUCo6TO/ZQNBd9zei6Za+rQwLHqoshSHdtcQDhlCq
	lxZh0K3NhvcnlOBZ72dhWzrWHoAF8KrdHOLPpDBi4PXPm8NSSiTco6GUqQLDSosJWRdFILBJv7j
	VnZY7G/Pr3BR7
X-Received: by 2002:a05:600c:a087:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcf895ad1mr26698425e9.8.1797933268944;
        Tue, 22 Dec 2026 01:54:28 -0800 (PST)
Received: from localhost.localdomain ([176.234.115.77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm271484145e9.5.2026.12.22.01.54.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 01:54:28 -0800 (PST)
From: Eren Sen <contact.sen.eren@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Eren Sen <contact.sen.eren@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracefs: make the root inode a tracefs_inode
Date: Tue, 22 Dec 2026 12:54:23 +0300
Message-ID: <20261222095423.5255-1-contact.sen.eren@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tracefs_fill_super() calls simple_fill_super(), which allocates the
root inode while sb->s_op is still the default, that is from the
generic inode_cache, and only then switches s_op to
tracefs_super_operations. When the superblock is shut down, the root
inode goes through tracefs_drop_inode(), tracefs_destroy_inode() and
tracefs_free_inode(). These treat it as a struct tracefs_inode: they
access ti->flags and unlink ti->list beyond the end of the object, and
free it into tracefs_inode_cachep.

This is normally hidden because tracefs is pinned once the tracing
code creates its files at boot. With lockdown=confidentiality on the
kernel command line, tracing_init_dentry() is refused, nothing pins
tracefs, and mounting and unmounting it as root oopses (arm64, master
at c912c0c963de):

  pc : tracefs_destroy_inode+0x3c/0x5c
  lr : tracefs_destroy_inode+0x24/0x5c
  ...
  evict
  iput
  dentry_unlink_inode
  shrink_dcache_for_umount
  kill_anon_super

Reproducer: boot with lockdown=confidentiality, then as root:

  mount -t tracefs nodev /mnt && umount /mnt

LTP's fanotify25 reaches the same path.

Allocate the root inode with tracefs_get_inode() after s_op is set, so
that it comes from tracefs_alloc_inode() like every other tracefs
inode.

Tested on arm64 with v6.18.70 and with master at c912c0c963de: without
the patch the umount oopses under lockdown=confidentiality; with it,
mount and umount succeed with and without lockdown.

Fixes: ba37ff75e04b ("eventfs: Implement tracefs_inode_cache")
Cc: stable@vger.kernel.org
Signed-off-by: Eren Sen <contact.sen.eren@gmail.com>
---
 fs/tracefs/inode.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
index e0832b2..5d6bc23 100644
--- a/fs/tracefs/inode.c
+++ b/fs/tracefs/inode.c
@@ -464,15 +464,34 @@ static const struct dentry_operations tracefs_dentry_operations = {
 
 static int tracefs_fill_super(struct super_block *sb, struct fs_context *fc)
 {
-	static const struct tree_descr trace_files[] = {{""}};
-	int err;
-
-	err = simple_fill_super(sb, TRACEFS_MAGIC, trace_files);
-	if (err)
-		return err;
+	struct inode *inode;
 
+	sb->s_blocksize = PAGE_SIZE;
+	sb->s_blocksize_bits = PAGE_SHIFT;
+	sb->s_magic = TRACEFS_MAGIC;
+	sb->s_time_gran = 1;
 	sb->s_op = &tracefs_super_operations;
 	sb->s_iflags |= SB_I_NO_ATOMIC_MKDIR;
+
+	/*
+	 * The root inode is dropped, destroyed and freed through
+	 * tracefs_super_operations like every other inode of this
+	 * filesystem, so it must come from tracefs_alloc_inode() too.
+	 * simple_fill_super() would allocate it from the generic inode
+	 * cache before s_op is set.
+	 */
+	inode = tracefs_get_inode(sb);
+	if (!inode)
+		return -ENOMEM;
+	inode->i_ino = 1;
+	inode->i_mode = S_IFDIR | 0755;
+	inode->i_op = &simple_dir_inode_operations;
+	inode->i_fop = &simple_dir_operations;
+	set_nlink(inode, 2);
+	sb->s_root = d_make_root(inode);
+	if (!sb->s_root)
+		return -ENOMEM;
+
 	tracefs_apply_options(sb, false);
 	set_default_d_op(sb, &tracefs_dentry_operations);
 

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c

-- 
2.54.0 (Apple Git-157)

