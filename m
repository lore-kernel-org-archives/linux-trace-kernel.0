Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433672;
	b=uu4xMU+bLgiwr4MQhaBecTI2B6U8jmdvsGEr6BljX62YKh7DJkz60aBixuM4Olg1d5jk
	 gCoL9o7n2k2eF3XpUX4rWMWnKCo+/pBJJsBQgak7SISWA+mVUNM9SsQ69tTPApQUvADNC
	 3R8l+FzF2kFzkBLpqi9viuWK5U5K75sCx+ya6CdHHJsMeFFjXW+1/2gKSw/H1MK4ftaTw
	 K+JOTu8SVaVH5j0ePGQsdu2zyFay3+SAn9wwGbbp1ycMYVulks9T0w5p+szgHSpWrVlNJ
	 3ub4Vpz/2k0feelqSbl9VdOCfOhsNiV0oX73vGvIb0mlw6Cd5JwYkDdNYZPK/RuOa6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=FbYyWJo9JpwekwLmcF73oi38ceE3FAnxCuqoHYwUfCs6K9EgyQGkYGCCDKFLMEmSCjkW
	 h9lKQXi7DtBi7g6MtPDDcKUU9eGc77lFvLPlI+Hu2djiXDhgg9TqttSh7a6OfmuGMWRxi
	 U4Vs5uIf2yz43LsodED4MxNqDEPXJAD0+UDiM9JJmIMqkFOcPFqacQj17j6Sndkhttbyv
	 16xpFvlX7aYdrV0nM1KmGS49dMPVF+HIbkJcGu2l11z/1fry2c/1K3veHD2PNRZCSMNkm
	 bbPnp2+ABQYh0KKIlBEACfzStWGUxt03+fZmKqRH1C7yjMSztue8BiP1+KZAzgDXmYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F223260A3815
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F223260A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1744607eec.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433671; x=1798038471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=LP2Ik8RCGbJJoTNp/MXFEuyEeYDfO2e3CJVLfNL2+2LIjZ1JXawut8/9CWX9KDOT/2
         8sEpMlztDgKTjDiwlgSYg3SA3FyW84f3XnJTAEwBr0Mw6QECOg5JBRvYQnIesUoSCllo
         PFOd9K6sWuP/HdDijd7saBAl9jmzHdyyt/UM4x3DY3R5sofWTQaPcMrOuSve/T9qcxPT
         YymWy6hbMn79xeIJ6QhmVSUEgyAOrX6n5/LR5frwKxUNiijACBDrsK896YLfpvWlILIK
         QxY55e4Qn2wCrPMe3vzfD6olYNCF+wBkUatqb1fsJTwAO0yXBcbkNxpnIbNcYiw4AFIG
         kvjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433671; x=1798038471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=EdTNufHE1O4+2Fn05Ol29/xu/moE6NEAwcARAV7gMYukVRgS5u55mzohs9ZQ8UXcjP
         cbHE5LDeek7UcfIaLo+awbeXXD9p6WHjrOuArPsQNDI2pFnOaqoGM5GaUgkIQc8WAMvZ
         OTsBYwKje+D5gWHu4iuiyNPiRA6uZE/20tulXLfl91dWQwJosLIjXcsUNZIav9/p4dul
         LWR6DONgKKtc4o4YlTHyTUb38La+N0df5WaAr+zpJ4J46w4EpJlvz6lyOuWkpyfWSYDh
         G0EGJKfISsXR58SGyzpH/MR8TvBMbAMt+CJu0AmSlK0ZK97Z6YwZ+ClaKKBWU8ipZyNW
         fkcg==
X-Forwarded-Encrypted: i=1; AL+hErGp1/NQTFQbh5KyY86XMs81RmsQw+cbv3eFHIYyaApR72z7jxvDcaphtvMuouCy7uqTbq8qnbS2XPOalgBRDxdfF5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Cl1SbSyUK0/3qkn9P8Ch2caeT269ek+9I/D0TAgC1vWU+ErO
	QrgzXWZgyxl2EFBv/vV0Dp7thmRJ1ORR8TjkB51Mdo1UhKd7MxISFWiK
X-Gm-Gg: AZFdTZcpOHf4uzKz7wYmCdVeZO/KM5rRe6lYmAY7KCAYriPv9WGC4YiAhGfMPKVW2Xa
	S8qvSNl5jjbfVeockqYr5YnVioJBlyuGJKlCud8HbzdJxrHInO5bgtgUI1579/JimrKJQ4TBRa+
	oVSfxY9Kh2UqOFlwuMsACVhMsgmSKW49NtujCZUVs/FdrbZqdmShrv7iqFw15N9ChLZLjWWUigK
	ipzCvkT7saG8RWHBKejouXju6Z4+/JeACvQxy66o6SEZv7TsKLwmK9OzdNjn1Ju91OpyoDUdZrs
	WjI2XoVBN0yGz+f2Zxxfr+i+xmIzfB7JYhbyp9/5uMbu+Qgsm9jw2QcVwoNwjT/sIxYDp6XEKFA
	1tBcc2pOduoQ9olZvszrMarafFhxVp6cGhX28xb45UkBUn6h+/yScwwvZ9v16T1BMzXnhVcHq2i
	7yzYDngsZ7k053rDyMVw4xov73OP8joyi03rcjYgVBd0bZloCYofe4ZHKydAc3rkVX4OIedAuc8
	J17PFWUWWQruUg5pp6b91HCy+BjkmRDy7Ce3P9TEeN9KaOxxDfOPwPiAhLfLs7VHODfa3c7rloF
	CKY2aRD2I8sVsxxv65ukkWkfOxhpkRpKXxsyUFNb07EeftgoXpLEEhzenyPPBp7hgz7fpoxyqiS
	I4fPflgKW4zJ7jNsGHHKUbSB/+se6+XcCW1e+SOzvqn0gGmQ0aUAt/pB0sG8=
X-Received: by 2002:a05:693c:65c5:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a576638c2mr2373563eec.15.1797433671020;
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:50 -0800 (PST)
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
Subject: [PATCH v6 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:28 +0000
Message-ID: <20261216150730.96063-9-dennylin0707@gmail.com>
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

Without metadata_csum, EXT4_IOC_SETVERSION lets the owner of a file
change i_generation, which is part of the key of the delegation bloom
filters. Set it with inode_set_generation(), so that an inode that is
blocked from new delegations after a recall stays blocked under its new
generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext4/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..86870fbcd216 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -14,6 +14,7 @@
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/file.h>
+#include <linux/filelock.h>
 #include <linux/quotaops.h>
 #include <linux/random.h>
 #include <linux/uaccess.h>
@@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (err == 0) {
 			inode_set_ctime_current(inode);
 			inode_inc_iversion(inode);
-			inode->i_generation = generation;
+			inode_set_generation(inode, generation);
 			err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 		}
 		ext4_journal_stop(handle);
-- 
2.43.0

