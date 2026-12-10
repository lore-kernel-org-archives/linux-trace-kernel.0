Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946090;
	b=kXIICoclE9mNNS1FH4yEVoj36vkhilOH4x5AtgitYdD+qg9YuF+c77K9Fu7oUwpSoVR0
	 HOisc5ceMxPqMhx1YK/D9XyUPbm6QXYbcdGIKGv/1FSL5msb67+9Omk6vYX16CuPbl/JQ
	 m0PTUwJjaK51XX1sAdS0yVsNjY3EuznsAa0aUxNtKKv6f+1AGkD+6GRC4HjWDoRFKBssw
	 C5O5VqqCyLQIras3ceKwHldoqIaRXEq/AxsBeIObI9w8nOiS2w4RTUtth09XgUKK18WLx
	 s/YaBOfYy/Xi0MsxDBszBagcFvaVdb8h22/VR67/w7x1cgRPWZG+OQk0FjWjXfkLiOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
	b=tfiAVssJVO/6NSwvkULNXudPGPH9LVejOR/KMKe3LExD7SOJ4D26fhAaWAnAj3d028th
	 G/RxEHaHI7qqttXK1V7xKej8BtUb2BhZpaC4vtQvcxVZwprkWMfCVmT/dzHfOTvP6RpNU
	 iRiOLsnMpKefpX57e96qTpcV9i7kqH1SvW6DalSZOJlsCBAoaBGa8zAV8pQHKOL0gPvlP
	 eW4jdSv+X/rPlVacGr0WdNd475JDXv9ZhgjEh2BMGXTmr8o31nWgakXV2v+924nYK3pfq
	 g/PzVyMTDGYBXqs5c6gtLl84rZFF+cFfrBz3YBvaUkJ5zmzGXoNXLq+DrgiUoYy2j9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH1WLTpB;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16FD606A681
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F16FD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH1WLTpB
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so59444eec.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946089; x=1797550889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
        b=cH1WLTpBaZABgzcNb2ypRw2KfvqaikbLplVUNbld6ihNZDM+YHHEUbl9P1MTZE6v8Y
         KYfx8suiMuKorpp7qru2ha0QBtxK1cJLG3ldon7Cg61s8nHEdLaty7VgVDzqT4WzvFDV
         HFkpMj8pj2JXQt4Oyjvbhccsn8S2GC9MNJ/GyUtxCEneRcRCqrUWf/So1xLZK5iAlgBu
         4NnXF8EtNNBgEgv/eUHe9K7ABcBYn8DlIjfUZZqMS6UuzibPh7eTsBfmq8NvmtTBHfxe
         tWGlr5CVlY+CZC+JphT82MqCYx1us4xYZAwV5BpptgJPpUdunkegaj/n+A06lVLOHDRH
         xo0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946089; x=1797550889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=akP6uw+Tknft6PEBQ0WTgp7JiLgGWnu6KJ/Sjt4A8ZE=;
        b=FDDRnTUP9ACuQp/DpkibT3PTRVSKE65jv5L3e3qW3K+s9yMX3dbq7yZbV9kkyweyLk
         pPDNWm6ffiPeGsa4xY3VdY7FVaPk+b9KeIYojuv0DPoMDa5x19VM9vpBwl2bBFO3H0U1
         V1/Ls1nQQqrG4GYMXsp8F5PJlj4/hQ+C5PVq7Ax4NM2sixeIiRnlI8PeFPAAIF7N/7Qo
         rzfRzr8KOq9Lxcc0U4bgFnZI2lacvo2sKInZiASHX+1yNvfTj5cmt+jEzay3Hhj16cHQ
         eey7QWx8KJg6lLHN6W2FC00QlQeYWXF0GxEo1BpJSd4c2ZRQL2iZLY7g4iJwloljYkSq
         Aejw==
X-Forwarded-Encrypted: i=1; AL+hErGB2Zh4IGsA0cPj/v9iVQDgIkUHNCn34JzbUCiFvh5EY8iunca0U3PmCSAaawiLCvX10oL1lfxh6uHSswS2DInp/iU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEavAxa2PCnGs/q9E8vME0JYbNkE9JuInssKr0tzim9dHvIYfuZ
	bQYj8NktuPO0fH8cveTTxEDzX1l6c4Aldl+XMywzrE9D2/gFEYhPzh2D
X-Gm-Gg: AZFdTZcxrhjEjsYHLibKJF3tMP0Xsd/XXkWj9wDcjeDD+Dm80fN34oueiQshMQecO+b
	Lgpn6KB1CbEenq5bFu3zU3nrta1bBWjboRdAmj7dezBqvQi9d3nSmVGWejq137cQOUs6L93nFdf
	fBdpoAI4P+Jk1EVdQVmwHIV9upShYlguhac5cicddQ0QOF81ySGvfNI26s+6PgT3csIjAEWt/yj
	KzMC0Yp0b2uitcmoc2Ds6L6Zm1sBjJ9Crx1/4/8o0O+GkJtmo23MITjPFnQ2lAHZjh1yHVec9u1
	09cK5haJxieHrOINJA1Kaqzjg4nat5b9y52IMqnb8uVSsRtOTnFg7FNsANNeurntKj2pDrLQTzI
	IlJKEg1K9Jg3qPw4CuEh/es9vnXv69nx/jMPkNlWUaysex+rR5tytMef82tc8sUQYrZFzg86nLC
	mXhgkRbQ+ZC7scWU9YHd3vzPvSV63WYTBcfgUQB9p3jNj6z0mCWq6iG8pYu64oV6IBeUpKP9flm
	4rVSHGUi//fHWyo/Jb71IddWfIqC/Bz6n/pOsanfGXW8NT1VJ0mmbG3a5S1vUDbpbqP+YWuAe/G
	xePgovk9sjaD4oCtCt19UIjEX8muwFLLQIjRAfRlEo6XJMWpKMHMyVxOfAC0nRZyk7J57/mEGBB
	x5NkEbgZe7o2C2EbZAXPOBOQR93Dpb6HLhPe1Unh4
X-Received: by 2002:a05:7300:7c18:b0:387:49fa:acd with SMTP id 5a478bee46e88-389e36e3976mr724273eec.41.1796946089006;
        Thu, 10 Dec 2026 15:41:29 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4dedsm1384339eec.24.2026.12.10.15.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:28 -0800 (PST)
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
Subject: [PATCH v4 2/2] filelock: add a tracepoint for refused delegations
Date: Thu, 10 Dec 2026 23:41:08 +0000
Message-ID: <20261210234108.29596-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210234108.29596-1-dennylin0707@gmail.com>
References: <20261210234108.29596-1-dennylin0707@gmail.com>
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
index c6c5558e7e49..2436dd2814e2 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -762,8 +762,10 @@ deleg_open_conflict(struct file *filp, const int arg)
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

