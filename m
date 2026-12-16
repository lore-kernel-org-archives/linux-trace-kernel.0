Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433667;
	b=i8innHT85Op9mF1fw3QdC1hwRyLAG1Wc8ETfmrSLCDgYs0kpF0ejgTg2PXrpo3t4qHS5
	 QLEWqxVasbNWjUgHQ1y3GAy3Zj7f+TwOVXMbTOw+Z10D8VlukBizyMFsJDfrSaccC5Ybj
	 0d1GIj4GhvE3fLzokKSMXN+R1iiKdt0F2f58LkWi3YWbeJ2T9J4qyD+5KmggmdIWnDxHy
	 wR/0Otbzd4wE26+uP2t06hZN8Cd+kbbH/iEi1dHsop3/C/9YWPeoWXsrhrm0TobhOslee
	 GpDFyFUghdsUAVUAFZogGTMZDhbHdUw6Zwp14w5+cUzuPAnv1pGe/bkGYdY/PEEQ81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
	b=hOtFOCLFhN/Uo8SzP7Yu7nX0OG4co4Wi8PF7wYO89NILMFlSk6LORY7gRguxoajX5OHb
	 IDfo84ssfq40BBEUGsZuC72RiyvbfzkYLtZnd/A+H4qHFA1wiEdaSxIz47jUrdxtOG+gn
	 ZkvzMBJYHwITYlioGAqg5QENWr67zMWUdslIfqEFCxe/X4PBhZhEwPLmX54huA5m/FXZa
	 T/K3zqAjasplm62fMmJy+4VvswG2DbzNeXNy598/flgoFu2sopKwrut6fWvcWFf670Jbs
	 goFtU9y/t2aYoQMe/WGH24M9nOkoHDRocYwZg60hT/fDyalFwy79+wn1mMCvHypY9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16D260A2606
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16D260A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso333041eec.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433666; x=1798038466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=fwHwbIClyWBRig6J1yL0LTdQLMF5HWg1vSknC3wr6XsPQEDqUJ12tPUIcqibcj/Lo9
         Bup8g31khWWELalTY2Lght/iPj0F3jqlMLSxWgYY2owe/og/oQBrcAEOXZ+xbaoYK7R8
         0SDgxxR1KK9SYCzu+4glJopX8QNjFUlFkX+OAPbrexSozsx5ozM7P0+LQdxTLmgqEnxs
         tCAc0H79qt97bntktqphuu/0A+tpQkcbGwaxOgdQ6c+ZQnW7HU/ab5MBZHCIJYbmOOsb
         SnpM6L569TvU1VS+ld7hWnT06CTscX8JDKOCl7bjmdUKNLUwOGBYjQWuTW/57fNLCF2F
         rjdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433666; x=1798038466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=rx4uSnzGNIkUhEAmu0kRb68fGVOWZ8BANP9VDXB1K+bvLfhrSdFANZtrxiXWcfLi1i
         /q766/hM3VCex69AfnulEVowD8zNTj8QNOXzwQ/kYTY00A6l4GBjfI2hVzX0xbyDRXfx
         UclwU2K8lvjFno9DBhQxxklcQ/vyvCf071dKkquGRMgGDei5fDh5PXE486DLk1LFaT5J
         hiD1j4we7eNudWfeH3bZG/aZ3JwbAfQ/9DmQe0HwQI/qoEMnJSDsYoBgwz2MNfuzR6+V
         ATAkgSsTMqUVWQw6qEpamVzPlziMsQpe4DBH9q7Zrbg/HuFd1fD+KPtHGnuh8RHZbia8
         QdYg==
X-Forwarded-Encrypted: i=1; AL+hErGYmURnw7TQHs2g7TcavZmJTcV+62++LOBa9Bez+wlM6OcVn1iG8Uz2yBRwRuFjtEjGZg3C5v2ad4FDST55NQ9CVbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtfV+HLGcFGUBpQRzg0txmevzT70NThGZgWXNntsXs4kscV/BD
	8zdshhJY4tuQJ8HlCj+PkPmTKiRJve0ZgV7nAEOkHl0qEMX91QudYKaR
X-Gm-Gg: AZFdTZeHr+wyXqCwOcRb548inJjcWhG0Ujbj8A11cna1qDn4XXWxs0BVHVeQdpzxYkP
	dxJXttszzYTjclKAZnc1GK8Qc012BijqN+r1LVU70+h0ZM83J4wQqUqHwZH+X7Sj6RObxw1yF97
	kYSHOGkXOVpea7MMygyDQLRc8AYKYaJRSaRVSgSQWZVu20WFUSGLDujr8urz0LTqkNYAFUYx4XZ
	ftCVniC+px4LRa8q+vgqdFxLEXs/se+cKRLoAcqoDN81X0q2v0huFRqDNFgbtJ5Vos10B801Jk3
	Mz3yy05MItmefW+mSG38f2NqsGLW5tFVDh+vBxDVLVjuY8XcTmSNpWzWZta4MqOj1HBN7jt63Vl
	Zydl8jbCdC0aQsrHsVkfjQsHy3peBOCf6pu991JAuj/XabRiPHO6Dapc3Sj/AbqOaxwXSejpkAf
	zIJqTjxgEzDdWLLm+V23GwTbIDapEaMPKf19He/nB3PvmX/YQ+6DSGY9dcVOmby/u3kcsln1mJ/
	ysyPXYEUohUyvlhH4kbR/KasfdAxO4h+koXLA2yP3M6vk5ellZbBWEjtndgl/37q+ztyybceieS
	RriUs+KfaoNdF3GjEuxBirxsuPTXtYPK6bv7bKP1y8OViKa+93FrsXqZEU82VFihr6Akwalbk3t
	zZn9VifnFDmfsy0y3DYU4KMsXX/rp8hkdqUMEa/Gd4vs35Q1TRSj3FuE99p0=
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr4279570eec.11.1797433665966;
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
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
Subject: [PATCH v6 04/10] filelock: reject changes to delegations pending unlock
Date: Wed, 16 Dec 2026 15:07:24 +0000
Message-ID: <20261216150730.96063-5-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records its key before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 1ea8a3809004..3f414a72a51f 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2099,6 +2099,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

