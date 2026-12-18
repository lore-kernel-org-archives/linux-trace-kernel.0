Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590653;
	b=1NNYPPszyhFaPPRyAlJ1a8ALyy5QGsQqv++8pkMY8bZ4YvUkDrm8YclmkyfE0aQzNWRi
	 6OWildrg9Sbb/n40zSF7qpWogido94LsWJDdJKxqM5g6H4anNYz/iC+djIK3VxhlJpqxP
	 0GIPlfZLBHh4X5HTm5u5jC7Eecz1x+d1JSe8kcGsmaIQL0zNl+Mdy6yRXL87mISskN2VN
	 Aghnkwt+2CmxjJa7huy96+jOSaoMQDH5V9SICeZa5R7lg5Vj5qg83/M5DnIY2LsVEeoBk
	 2JmPLGbAUUA9YpvPNrBneAjXra3+wa6V8lwTIcF89DsGr8COUCSeURfFg7dx/uL4/Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=x0XGh2o1vdQvrQylwezQq3xTopxd6jtlBc9u/UOHPD3a2GmgKfyzKFpyKkYnS0gfqRaB
	 H8JR30DYhDXkgwsjLr7ABHWfEybq2+neU/LdUMIpOxbxMMXjf17zDXYRXoIh+r0/R+QS6
	 4xtbF5/qpZmUkzropRAGWH+i0VmKohFslCkWpKglw4R6S7zg1331eMuv0K2YXQXipErWD
	 yVvTNagBOiYdigtB74SX9jOcf+TpcdXKUr8RtGgEvjV55P+hljubjjnI+2PmlzIc7T0Gx
	 fx3Hf7JIF2pMy9o1icLjhxhwmPNYhc2F5twCnlxaNMLPXfEMISJv0mbLUsmNIxzfVYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B08B606A689
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B08B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472024eec.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590652; x=1798195452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=uBrSeVhDzADdoPnaoIBjnGqkWwbhkWGsniChQoyTLVeHv5XXJRDXQ1IW6J11jdJeVC
         DKYH4u01eLq2vwSrJnTL3qwZLD5Ew+P2y1f9+OAbF/pDVCGTbXfOJqxg2d5nhVOdoABH
         hpcLPrs6O4SWR4NHvb3BYBjNEvB9y3aaFkzgOlX0MwuCcog+CNtoqwGM7S13QXq5okGG
         mZtd5CmIlrF4whpgPBzyETxVPDWQnGr5r5cp6e53DQ0WSufzVoSaD2DM1kRf9TyLWY0M
         7UgQuiCLo8djxyHWvBDn7LpKGci7qdKti11eUmT2cp3hYV5Tj8YsJwDvIlE1ebiT1tFv
         irHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590652; x=1798195452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=r0Das6kouOC2qBz0kkri6oKQKTKAPlgVM+9sDLGGVBhuWJujF/IqUVVThIg7BuZCrj
         2tQejiAtulj43GoKDiRTozdGsLsA8bzs4HcobQlXwq5NtEGSgC1F+FcPPGMJhxNg9xEH
         wi2kPp+Nvpr40s1uFY7qKxcDuIv/Vb0Tjp5ZTe/hE+U/e+xeWWQnMfKI8d+Jf8PlrCMp
         jXP0w7b5oCBnxjLjPWvG20cRKN34WQLmGpsbw/aPrCDnZbOlQkisPMhkLHc93C0/SQyM
         AT/PnNrcZRERjpvOjLAxDNslQCYv7s80Pkl6EGMmJ5EdLGUvBcozYv39+hUgFNPre+MZ
         KABw==
X-Forwarded-Encrypted: i=1; AL+hErEDg/qLG6KyPFhCTBGGkW+ru5YQFJ6slO+vqjiWsg24KSweQSys2X97KaDtJZeJCVEu+49/bRdG1xArNcAsplUlsy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMWhrBnMbp9r3mzNcjcdqoTrgevfaNx/qMYx400T+Le91gOHwe
	SkIjakojg5dFrDKQ3QCykoobkT07yubqbMRqfp8b/SwTcw89ZQ+Svlut
X-Gm-Gg: AZFdTZd1y0xrhSFR8sUofJk0ttAeK3II5mtKsNgNw4mjhwxIJp2FlpnlrpQSbVj9aI/
	V+duW6nLxOPRRQRLtLrf3TB8pKs+VB/9JDLhvcHVrG0VGXPF/xM9pJd5/4wStxEpodgkVTg+m90
	1RMgGxLizNwmZFFEhVHR3hdmXbj0RJOdhtYqSMJe9B8MApvspDO4rN1yWamMAVwmGIEZNu3stE1
	+DMYdKYOhFZAqMtgY9JUYnRVbDsO/zBjRB8Fg7BNFBwbGjiOYIvK57sB/XB+715DEBwMZQ384i5
	p0GMLHbVm3AQpQCx+TvX7ehF80W6znllmCWTmzgT9xO4bGW5svyxssW6LO4LISC1IIg6gFU4V0H
	G/f+ljMeGWt76HOlAYLTWScSTttnxIX2okHbq5oeuYu/qUDF+rNRE9swcDS830+8m1AmosBHII7
	qu7c3z5eYaZpOVlL4YhX0ni4UqdUCbqqAVAENt1lvEsn8T9ISN/lXcts7tL+tvukShGJ+y4lOYE
	8vnB079OoKa32AYXzASGpy/rdKVmaMPCOIP790hvv2mMaU2nCdqdCb1rQulVcwiEZWvhMg3S1YP
	L+N5P5H4RTVwyBoWTy2msLqvIEYsQhWxkdTBAYXsIfbQgRLSRC4kngaeTQ1YR0v5Y7GCUZNYEoN
	9egZnXIKsQOKv0IKnxOEDnsX8DxThDxr2v5WXDRGsq45ihZ+ZqOmpVDMAwd0=
X-Received: by 2002:a05:7300:a59a:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a725ca4c7mr5505992eec.12.1797590652096;
        Fri, 18 Dec 2026 02:44:12 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:11 -0800 (PST)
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
Subject: [PATCH v7 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:52 +0000
Message-ID: <20261218104355.47010-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

