Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819303;
	b=ma2QsAOiQmhucX1XGJFn3LkT1Wnff0aWRFzRuAPXDmnYkdCdG/BCuChb0IvXBfgzrQ1/
	 +lCHpxMb1uZ0pLEHw7YC7f+h7EpJk1nS/6V9IO6N9uJu2LSkXpK8CL4WdQx8OO3txREEd
	 LCrBaCbs9C3iRdDoFOie2HVtEx3cazrFsTLMUrcMrgwwQD3A0FEMM/cMTinBsqL2AtzMJ
	 G15tlc1hOXfiq4gMm5jVHYFvItzsPIXfy/HlGIS1028badQOtNp17F4KTwji7dTOva7O8
	 Ad/WC7J+Y72QJkMjd57Rk2jaNImnhxvnRaUg6ZOZInRpyiof70Cf+ew6uwcbR2Cdidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jsLYP3fbOgtEZ6Pcvl8Elu1/fttUXrbBmNDX3bA+KIM=;
	b=2XbdSOyNAgC7LIlZpdnWYUo3VudFV2t5Ki9p35OCExD0xn748rM0NpQFMINI/6R/IwAm
	 GyVBHRqS++6EXmvnXmz4IYUx/xJNUb8wwa+RIkpRuwPj5odmWFlYVTFkPDSDoZh42zY1j
	 5bZYX1kMKZ7Xjy+i8Jb0VVMJ7J9j3b/vSAjlKoyCAuSl7iBCelaBiMoM6ik4V3CeWGc5x
	 8k5FBHV6lmRaYZg+dXxviDNtV7mP3xSkS+qw9obb/mlRBuNmVaHVyI8ucLGmO3QiWhFzL
	 EHoJNW/0MCuJM33922EY8IbeQu2FdpF1jQfCKxaX12HsTJrdeb+CLjHuBF8aSbmH85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkXRJCDL;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1991E606A69A
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1991E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkXRJCDL
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efc8c9ba9fso3410935ad.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819301; x=1797424101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsLYP3fbOgtEZ6Pcvl8Elu1/fttUXrbBmNDX3bA+KIM=;
        b=wkXRJCDLWG52OJQZ0DcJWKi4ic9JQQ+DLIPfPNgv5lfyjyZU8bqjONCOY8nAfq76Ue
         ULbsZaKNRwHtBE88R/ywaQkSlhxS+sApi7tTzHx3DpFrmL/oUFkO8rKaZ15q47+l3IqX
         vLxhWkbDWMvBN6Dx7BdXa91yXN36JstNfZKMpgr1f9zUeWxRHxtKivytEu0M5wL93+o0
         JOaOUxNUEW7uhlmmQEw9yAGQ6hhdm5PQ20YeWwwyCgfqJ7n7tVZEPj5FhVdRLE2NwRn6
         L1NQpLKsIlsKaoLVNvslHoqScV0rE2hNjpzSKsm0ooiegC8g1qQ8+pvZEjvvD6dJFefp
         FxLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819301; x=1797424101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsLYP3fbOgtEZ6Pcvl8Elu1/fttUXrbBmNDX3bA+KIM=;
        b=Pd8h6hdutgXK4jP1Rwxy9bXawJVSPBlaf+wD/sK976hFQcHy4rPesBcYdk/iN/AtyZ
         mfIXASrO4NKNiNd2TLg7HsCjYPTCWOQcuGZz1/eyRZ5FqTJQGo0BII6xPdz8puG9Drib
         LSenApEQhKn8BZLCYzryBYQlnhKpEkdETDI9QiwxGYrwCQpGBhEz1vCoYKqaz29waeTt
         QseE+3eriiKT3JZ68Vz7qWEyGsZ5kGsOgPYDYtc0fVx/Y/mt0RGB0+LTn9FTOlg6tAIs
         OyzOwTE8pTiJQGKShZKL+hTDIh+vCjT2ySSyQfO9F/oUbe/K0LaNM2D4X0YqVgMOp3gA
         +0ng==
X-Forwarded-Encrypted: i=1; AL+hErGu/Dl03j80iruZA2cwhgNBtVC1IU8jreTCmkcnr+j5v6bZiSj9fJlQQYU5+dkxqpJAtNSB3fmAGYRJcF/EcpA4gLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaJjzIWOFq5TQ4p8qNxOIx//rdGuOJnkdmr4uqzdr1E7lR3gBg
	xrAtTnEO0SfK3lJhi8xiMfLcxLtl+Wgq9pa6gx3xhSjJEmcmfbEzuaXg
X-Gm-Gg: AZFdTZegAgtkJMLLwCFrFfAP0gU0k7wpbDoZG2HOsVtbz5Gu5BgK7TW8HSdfF/Aax2V
	U4lnYW8FEHRJTrGe0Y89x5O9xye3Kxd5vyWRNnqQwXOfahnCGvcOQF96g2+MenFQ4EjYMXvCVc+
	tU1Lnghud+bOdIR5PVDMrAkVciAfMbPw8WsVw42itY1CCCQfPXBt0lasaZEernzdLPUvVuXIvdn
	DBeWvqDvptS/o3ZWtFfr5TtO/8uWoO5PbkLoDwfkwnWzzLGIJ30vMDvlgFR1XH7da3CcaCXWV/a
	p93zRo+T1CEuk0NWrZncnZPd4lZiouSR0m7oUdeJIJPajNP9f1/ZnrgNptw3BKuHGVPz5OZZvjZ
	WmCnP5nGgv+WVqmk8BWhy++j2s4dhLy+gxP4bIrOnJ4s1VYhaYMtIXkKpSk0QUqm2XdAt9DoENg
	PDbUgj42CH8F2jSJNQLY0IVX6aGA5e5tH/rngrtB6rF9qP7+xCVKhAa694Ctp0x8tHLafabTXaz
	Z4ug6tDpyGSziPQl7dmatthN+A5DTxr8bkIHcfBYJe0imhW1s/Hdb8Llc7yFzoTXXAcJiWqu8dW
	Yzd75pmXi8O9pGC8N2agyvU3M4BbmhCRKd7ORPZXqaFoLQHfkUu9i99EiPEy+4uK/aeZarWifcS
	6AooOVGNm82Zg2R9xBKIq9N8PeXvACbRyG4eWw8uT
X-Received: by 2002:a17:903:3787:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f42c55f55bmr27547375ad.71.1796819301415;
        Wed, 09 Dec 2026 04:28:21 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5713sm15528725ad.21.2026.12.09.04.28.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:28:21 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mjguzik@gmail.com,
	dai.ngo@oracle.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 2/2] filelock: add a tracepoint for refused delegations
Date: Wed,  9 Dec 2026 12:28:06 +0000
Message-ID: <20261209122806.87651-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209122806.87651-1-dennylin0707@gmail.com>
References: <20261209122806.87651-1-dennylin0707@gmail.com>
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

...to see how often F_SETDELEG is refused because the inode was
recalled recently, or looks like it to the bloom filter.

Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      |  4 +++-
 include/trace/events/filelock.h | 22 ++++++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/fs/locks.c b/fs/locks.c
index 5a3aef8c7519..7d7d0a2bc5b4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -737,8 +737,10 @@ deleg_open_conflict(struct file *filp, const int arg)
 	list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
 		if (fl->c.flc_file == filp)
 			return lease_open_conflict(filp, arg);
-	if (deleg_blocked(inode))
+	if (deleg_blocked(inode)) {
+		trace_deleg_blocked(inode, arg);
 		return -EAGAIN;
+	}
 	return lease_open_conflict(filp, arg);
 }
 
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..4b2099466875 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,28 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode, int type),
+
+	TP_ARGS(inode, type),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+		__field(unsigned char, type)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+		__entry->type = type;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx type=%s",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino, show_fl_type(__entry->type))
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0

