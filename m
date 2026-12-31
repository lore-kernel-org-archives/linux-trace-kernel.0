Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682393;
	b=DWaRDIG0k8Nux5vw0Xfzptmz54H5vL8WglYe6PvLs3uxBrVNvVqY+iHCMDJaYEKJ1hbb
	 Q9cOpDd6YIW+uDjf38OlgZQ2M7jiXZ6RDrInugOd2F2mGRbguybjKlRjo1T64k3qhQ5LS
	 3iLABpC+sOV+iueixx4Dd5NxOln7qCh8wpc6TbpbUFMXwlhsK5IvNkqTpN3G1NKljqtzX
	 houfi2RD5LrUWP877a7svDqQbTQbr3pN4pNzu6uJ5P1EjaUdK3Sl0lVRjSq+Hb5zui/JE
	 1MemqL/R0yjNBkgsCD9KeEw8Z6TxpRR9JMZn52umVQpcKhTuHa3qj5fkvU2YsglrN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
	b=Vr8Pj1tLYXo67wFkiAVCcAm5aXrbgfUbDiRnOgNgdGZLeBwpwF4oP6U/HYazbry29UcD
	 QDzj6fxy/92GTL76irKV/uOtMXhRnvmr1nAbN+xrpzYEeOeWJ+gTwLZItHl11uj+F3JbH
	 KWaOm0T7WANQjiKeU3oqN4v77lGLi7DblmcWDHTeyrWJtOtXfMitEvT9i0VwHKAqPTcxH
	 nU3Jc6qWf8EkuCHgmLVYlBG0R+PbOCzvAYSgI8ZiYqpuv+iaXXOJormbJEhNRspxliNPH
	 9xNWi1f53POUaji8ByF1ZPbihvA2Uqm8ThGZSxij7YBERIBvv8k+kC+av0kwONqC3mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F4TmqD/B";
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6B5606A31F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4TmqD/B
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5624bc0023fso25046211cf.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798682391; x=1799287191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
        b=F4TmqD/BUO66daNy+wWCD4E/L6fME90vfRM3KjkYav6dYBYhYA0ImBWHwBwxovEwBt
         NUMwMQLok5v0jH5if1TZJyznXO3hs2CHCqqqv3gicvcGDZdafFH40pJhP6KwPUK1CJoS
         8Ct9LVaYY59QkgSUNSfJH1yI+GGIKJEaiTkJzUyz+xyBPuIbE0NmnfEDvGl3A1Fc2HEA
         raa+fsZp79J4ELgeEQ54j41C6vG/+GHj2Ko+xCsHUakMdhOV/CGF7Smkki5VcD5GUnem
         Opfd4ahDDv9ZwIOXrlAPg+EelLsotmXMzr9fKZyB7EAfcBQBJc2VgGiKMdB9ioas8iws
         pZhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798682391; x=1799287191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
        b=Wm13K1Qn1B4LVfFR80iIXxhaUr80l0Zjxtu0PLPlURtZaIf9lBRW7Z7PyRfEtlUjmW
         WwPdYfMlDOkCWRS5Q7Ha55CXzBUoDUzw1gP4n6eJC6i0V2zQ8S855GLHBHPcfg1a/pRN
         75dhUx7NfIlY2lDoHEbi1KG1DTWweYhCYPbupKkDCOO6neH+L23DmaBJBUIoI3fJuv5y
         KOZbJ+DDQP3BCgKID3K7dieJxRMpLoiqxvqL9TsFutW+35S6gIuiQx8JnqlctOoSd66s
         8e5SL10Xp555XBZu9h29TmzjCuiDSaSoNdSgoIQGUjpyf0xIZ3tsKWZske5e4eaycFIU
         Kh6Q==
X-Forwarded-Encrypted: i=1; AL+hErEcRnJYcbKQHqZFcQ6yh7lfYk8v93vIwUeJbX7C2WWh9gsA9/gL1wuNHbw87aUesE9AOSIE9nBkbCXwE0ISLgzfOxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiT/6zn085qb93uEGXU5fJCekfjWnutQJQrdWW4jVi588G7er+
	XX7HnIQFOuoC315i0q2nPQ/ElsGnkQ4hliIqr0CbeKPmyA19VK76DIs=
X-Gm-Gg: AZFdTZc17VzlUB55yNRhn9cVqqavztaiSTiRHF2IPxx3JNmXeYAsnfyi53ZDQ/5Tx1v
	Rj1PgcWjeEn+H4LnCUxkjdN/gA2bGzb2U3B4GzLp0slozhlaMMq/bZ/vhnWQ78qZBKCeNZYK8CC
	LcPjzzodLcOwb1y9mMbemOkpxq2Q7X2juh3sY7jUhBufJziuqofG2Brpq/IoETY+ra+8fpzMkjs
	ItQ/fogrKAMcToie8ZmwKJonf9LPyeb+l3YsMZPeDkkR3uZfDXdvNAdTYR+gCk8EoIdLGsFTNi5
	se5MNFUWHc9VGSSQNJrZrCJ7KWg4nrZuy7y7+yACd+niX1YnSPESQcsow+CpUh+73F7LsKlkfrM
	Cw8B/Q+/+u6c1dVVQsxLHc6MKwuJdMwQwRCWbCB9RPYc19LweZAtwEcpGxzVQxndJ7fUAiwDvwQ
	Bh9TwD2tnodNJcedMXJb28zYEdUDCo36bp2eckAaBzPyNb0FFwzvMRlqlRx5N24d/hQjkjU4L2n
	LP8SUJTeeEQNyb1Vg0Yj90wqkG2S16joAL2I6umDSP9yrXymYRlHR+0zul2CnEVeu8uuGamDecw
	nDpqWMZEdSLZdRLaCqrRlkNAaLqDJSXjhuChFAbjPDtASf2vTb/6zMG3lEFiZpYnX0mG6RPhxNq
	oFc0E3q5drzPbcJm0hZJohEEjAgKYOXGz/2TRr7fxFWmZB64CRvqV4U8HheaG1dDLwUGdOYzV2h
	amJgQUfNykjy8=
X-Received: by 2002:ac8:5984:0:b0:560:288f:bac9 with SMTP id d75a77b69052e-5608f4c3902mr410115341cf.20.1798682391420;
        Wed, 30 Dec 2026 17:59:51 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621f45ad18sm143993041cf.1.2026.12.30.17.59.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 17:59:50 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracefs: Delay adding inode to tracefs_inodes until init succeeds
Date: Wed, 30 Dec 2026 20:59:47 -0500
Message-ID: <20261231015947.81987-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

tracefs_alloc_inode() adds the new inode to the tracefs_inodes list
before alloc_inode() has initialized it. If inode_init_always() then
fails, because security_inode_alloc() returned -ENOMEM, alloc_inode()
calls ->destroy_inode() and then i_callback() directly, without waiting
for an RCU grace period. The VFS assumes that nobody else can see the
inode at this point.

But a remount with uid= or gid= walks tracefs_inodes under
rcu_read_lock() and may still use the inode when it is freed:

  CPU 0                                 CPU 1 (remount uid=)
  -----                                 --------------------
  alloc_inode()
    tracefs_alloc_inode()
      list_add_rcu(&ti->list)
                                        tracefs_apply_options()
                                          rcu_read_lock()
                                          // finds ti on the list
    inode_init_always() // -ENOMEM
    tracefs_destroy_inode()
      list_del_rcu(&ti->list)
    i_callback()
      tracefs_free_inode()
        kmem_cache_free(ti)
                                          ti->flags &= ~...      // UAF
                                          ti->vfs_inode.i_uid =  // UAF

tracefs_free_inode() used call_rcu() and covered this case too, until
commit 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing
freeing") removed it.

Add the inode to the list in tracefs_get_inode() instead, after
new_inode() has succeeded. Initialize the list entry in
tracefs_alloc_inode(), so that the list_del_rcu() in
tracefs_destroy_inode() is safe for an inode that was never added.

Found by fault-injection testing and confirmed by code inspection. The
KASAN report below is from a separate reproducer, which creates tracing
instances while failslab makes allocations from lsm_inode_cache fail,
and remounts tracefs with uid=0 in a loop:

  BUG: KASAN: slab-use-after-free in tracefs_apply_options.isra.0+0x51f/0x590
  Read of size 8 at addr ffff88800a10eb70 by task tfsrace/129
  Call Trace:
   tracefs_apply_options.isra.0+0x51f/0x590
   reconfigure_super+0x1ed/0xa40
   path_mount+0x1822/0x1fc0
   __x64_sys_mount+0x210/0x270
  Freed by task 130:
   kmem_cache_free+0x1d8/0x390
   alloc_inode+0x13a/0x1f0
   new_inode+0x18/0x180
   tracefs_create_file+0x9b/0x6b0
   trace_create_file+0x11/0x40

The reproducer uses a test module to widen the race. It delays the
remount by 2 ms after it loaded the first list entry, and
security_inode_alloc() by 1 ms. With this patch the same test gives no
report. The ftrace selftests in 00basic, instances and event give the
same results with and without the patch.

The patch, the reproducer and this changelog were written with AI
assistance.

Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 fs/tracefs/inode.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
index 5020365ca..29ee1da77 100644
--- a/fs/tracefs/inode.c
+++ b/fs/tracefs/inode.c
@@ -40,15 +40,16 @@ static LIST_HEAD(tracefs_inodes);
 static struct inode *tracefs_alloc_inode(struct super_block *sb)
 {
 	struct tracefs_inode *ti;
-	unsigned long flags;
 
 	ti = alloc_inode_sb(sb, tracefs_inode_cachep, GFP_KERNEL);
 	if (!ti)
 		return NULL;
 
-	spin_lock_irqsave(&tracefs_inode_lock, flags);
-	list_add_rcu(&ti->list, &tracefs_inodes);
-	spin_unlock_irqrestore(&tracefs_inode_lock, flags);
+	/*
+	 * If alloc_inode() fails after this, it frees the inode without
+	 * waiting for RCU readers. tracefs_get_inode() adds it to the list.
+	 */
+	INIT_LIST_HEAD(&ti->list);
 
 	return &ti->vfs_inode;
 }
@@ -248,9 +249,17 @@ static const struct inode_operations tracefs_file_inode_operations = {
 struct inode *tracefs_get_inode(struct super_block *sb)
 {
 	struct inode *inode = new_inode(sb);
+	struct tracefs_inode *ti;
+	unsigned long flags;
+
 	if (inode) {
 		inode->i_ino = get_next_ino();
 		simple_inode_init_ts(inode);
+
+		ti = get_tracefs(inode);
+		spin_lock_irqsave(&tracefs_inode_lock, flags);
+		list_add_rcu(&ti->list, &tracefs_inodes);
+		spin_unlock_irqrestore(&tracefs_inode_lock, flags);
 	}
 	return inode;
 }

base-commit: bc0a931e0dbc577a668a14e7fa02e261e81bb42a
-- 
2.47.1

