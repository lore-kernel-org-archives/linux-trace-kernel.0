Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=W5scWthkoTpi0vUgPeGgK09f1Ct6EIuGmiMCV8cuOfbJCFEVqkPZlZmRQSYrykOxt/lp
	 ceEmlJ89FoB+N+Ei5xctEXequIGqno+bykWGJ+BDeQUXrDEAamWrVjnLw/a+9z1+xb+Jk
	 y7u5bK05x0SAprKyk79M7wKgxY+p30r/hA6Omrwe4RXGOYF2H+RvBMXrd8rUnyw1URQ/2
	 8od1LIqYm79DQxmr0riEv1QIIDrCy7xQUpR8JlkF5gurWtpbVmoXIYTunJAeDz4hLwM60
	 a0gnrRLKeK+S+BmzYapqfnql+3Njmx3yz6/5Pn3rjWR1looA0csRE7omGoPuIAhCxAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=BwDuJ3hS8t/nJ/yOjMUtTnSi7Y/bZj1BNjK72A1Hi4r+TYVrBYBPSVckIfBjOBiEC4JD
	 u7odGiajjTU6KuSuyKI+K4cE/ri9DTjyjidzBXHsYIPO+lI8IbRnkrzRA1G7hv6cEt4RW
	 w1lE/YUr1gZBqD25bTHMU6oG8+OJdNW9JA0B67ZqCapLPcoBitda2D0bUIKchkoo7MWCT
	 T/G0ZbW47loHNE2hHCJAryx9bf+Ss3dgjAHssmLqNRNqWbZpzZU0q3gGVQpK2LmnM6Kdm
	 tmPEOMc/S7pQyHBZtoaTfn/sDnSDFiz5jT2KgNf9BPe2JO4Sl1DPo9mKuscT6k9fr8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8C360A2633
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8C360A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389b4de3b08so279192eec.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433670; x=1798038470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=FfTTTxCb8wK37GPLfIY/aoPFbBySuho4fuWr5Q35OmnkkYL+BZY1RonrCzjyypB1BG
         R8imAqEGEYPLMr2+qEl907pomfBSTpUV4jW0x+TCDRsRmApCUUm1UnFv4K7ay9SSzneC
         xLiskT+wZkxMoQmEMcjnCVoLsgm71HbqM1rD4XGyFkVwToLxi0ityXDDnwnAdyFODvkq
         BWuWXHEkM87SpXmcYDpb2QxJLNdKe5yvdeUwgP1q4vh4pwHJDB/zXXgfj/EzmwJCiL+b
         IFT6b5oelDEGhb3GR3pSUOSgXKy6NkcEnkfO2zUjivYRGViz53tkmMXupqu5n9Bgrdyp
         ig6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433670; x=1798038470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=Y+04Ct4867a+Z5yVLqkjKzqq/Wbmry6KBUP5sj6DiDbueosYwnnZ4jlxsWADx7qLJc
         fp3u8LoKeMVEtegKNUWnSFykNZGspvUSSJcAEasH8UUKm0fkSJZGCGIji2gZ8Wl2AzSx
         +jfTTFWSdOhofKmBZF2TKVPtvmlJMwfM+Y9u8oC6aoaAgLaQZ95+V1sF0dq9isdfs5Tw
         sUqIl2jZ5BOBhOX7aaXqDBYIi1GRbcTIhgWHKImO9WLPs9jRa+/20OYown3ZYKMAUXrk
         K/qlPwiQCvrmi0ubIC/PXbDWNMjyTG1rXTO2OFJJWbAu1TNxhQsCwMus+EjwBG1AchvD
         60qQ==
X-Forwarded-Encrypted: i=1; AL+hErFreARWiyAoQ+8+kHCLJg0+FBvSV3DTYaALkXwa5mHXIt9Z4sEZmarBDr//yxGKmoPoX3h7Bk8vygenoOfzYm3Dih8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE52OPdEuA/agUkLN8Pj0kETwKxddI7POXcAz1NC/pMY5r6BsgB
	2TltrabAJMUTQuZyaEKAGKft+De7mvcPuD3IshExmehnGh4zsBC4t0Z9
X-Gm-Gg: AZFdTZdVLw6daLxyYVeKYmiAEDZIs8Ue7zeHVo9d1BU6huzMdER7AZa5+gjfepPnfDM
	skOSdHqbB8LH6aXiGccG457OEYUHH1iForIM20DV9CeU0x3a+1GL8CaxrE6zs0gF+PoXC7Khc81
	YIKkuTCTRxD3Cu1rp2qoCsfi2FQTdwxp4mKJOSfjlZNyPXUV95ry0HrNyCNT1wn4x4k4kIzBarZ
	cfokqVCEWHY+O2u/Cdj/4n9tlqFkbcOyak+l4QV7B6AJm6a0as/mciXsHPAysg7HGP4/0syvKwb
	DuReroM9kJP6Zo2wEAILwC1I70vgj/wURqc+w2Vl2lnQd24xd+ZAAjEcplMS+mPh8+gJBcjU/e+
	0gDa+hD3L5W4vCqgyh+Ecc5ZQxHGHhGmgGFcacBVyUkv46v3qKmW2nyeNINMCoANI2JDR+JKiNO
	zc+dovFqiibIpcKHWDFv1wo8T6PI4ucIVTwV/mX27sEPd+3VL+RLPajI+5HZHvej69ztShMfsA/
	Z2CbeJQXkSXGafdUkbX6eNuTq3X96Urmg+561WjEg+7bUekPHXKLknegwNM0Pcnh4Y4bj3qrz7V
	GDt43psm5SR9Khtg+tFbfVJdbDVdSiyAW1HuEid/rXHuFtd9UD57n4/+TJ3GjhWZGSEZ1Mh4J2Z
	AevBDKJ0/ID2gyRXf3yuLP01DqpPxvV3u/pyRteE1F3WIOesh64u0wF/5mzxI
X-Received: by 2002:a05:7300:72cd:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38a542e7b44mr4916948eec.20.1797433669644;
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:27 +0000
Message-ID: <20261216150730.96063-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

