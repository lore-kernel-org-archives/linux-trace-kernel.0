Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068614;
	b=yVAM0gZ3DBvqq4l7aKe0lH2LiFndC5vMkDQxiZX0atc5FINYM3WmQJ49BBJr3DoI3GXh
	 kxUTQhO+r8G0uJ4sdPEn9ZG9sxOQ7IO35z8huy5j6lDuDl5mdlkv1m6lE5RpUxV0DnUVj
	 GpFNvpu23Cz3S8lNomrh1p1ZhbOJO0TB0SH725yPpSZUQLPo5bSHPsSsJDHgbriKkjVUD
	 0jtPGWW5Xg1tKQTKywesIN1qEEjW1IDmi0nzcNF4DIJW2F+QlV4mcBhYMap5VdbZKGoW/
	 H4+jx+fpQa01Q9fXx4O0o6wDKFiOyCTW4wJvwqfLZX6YIUXswm6I7N2arag7dERl+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068614;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=E52L4MCiMEpFkX8iJ7ukYx1hqDE8ivJt9PGxVVPejE0=;
	b=YQmkBMV57t1LpFMW5SfsdzUWG/uVMlwsM0NwgwxYeRq1hQO6wmGeEGnynP90K5oTY87L
	 eXkm9rBjZDEuq/AgWd1c73Y35AKAVr+m8jnOWtPhdH7OlqiWnp1Z/j+0sXuivBmigxdk4
	 iNBvVKxNYmxbOgkb8LLkXqeo/VXiYm66HXCdnKuyExDqsEFESlBYWEduwzkoH68hmB4CY
	 ksFEdCH7Z0Y8VoNPdJUcu8OBeCyIZOwr0W2VxgXdKok4rcW9eaai7sEEraK8+VGnXMMbm
	 OCKcM2ylm25TyJSMEK/vJIIAn14BAxMeepkX2AiT36CnWRFPFuxfsXw5SoQzzLwLWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=g4kxeC5X;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1841F606A320;
	Mon, 30 Nov 2026 19:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1841F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=g4kxeC5X
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jdZXx1zy9z8vFt;
	Mon, 30 Nov 2026 20:56:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796068609;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=E52L4MCiMEpFkX8iJ7ukYx1hqDE8ivJt9PGxVVPejE0=;
	b=g4kxeC5Xgen9kZoNwzy4jAE71jcpWLqd4MIgkaoKGYGLiZH4REghynCrQIZ7Ujw3UmzFYA
	2OGjr5BJopVaPRHliF0qnaq7xJf0lc+yVUKOGIDTqV/iv3AYW8oUxx0F+8Y1TOeD2wl1xr
	GuJ8TxWtB/0euJdxElOGCszjWEPq6PorCkwFFjWDVfPU9UX8W0iHlCXSCS/6E+d8N/D+Ho
	7a00AptVSI/E1Z4nxqlmNBCP+TOmtSjpO4j2Zoz+SJgwsSpaQ2p/sO/etHqCX+7g8seIWf
	MeEqsK+aEatH09cFXAKDpDT/P0rz39SHae9UsRX3I9gG8gQ41UJ9K9RINP4DxQ==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	Anubhav Shelat <ashelat@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracefs: fix kernel-doc
Date: Mon, 30 Nov 2026 20:56:26 +0100
Message-ID: <20261130195627.1893730-1-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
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
X-MBO-RS-ID: 22edc9297c0d0c9edf3
X-MBO-RS-META: obzswqto8g56gystqfgft3jp64798rfm

Update function name, fixing:
  ./scripts/kernel-doc --none fs/tracefs/event_inode.c
  Warning: fs/tracefs/event_inode.c:667 expecting prototype for eventfs_root_lookup(). Prototype was for __eventfs_root_lookup() instead

Fixes: 42ecc8eec338 ("tracefs: Add read-only eventfs filesystem at /sys/kernel/events")
CC: Anubhav Shelat <ashelat@redhat.com>
Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
 fs/tracefs/event_inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/tracefs/event_inode.c b/fs/tracefs/event_inode.c
index e57c962ca4..8c7f94420e 100644
--- a/fs/tracefs/event_inode.c
+++ b/fs/tracefs/event_inode.c
@@ -651,7 +651,7 @@ lookup_file_dentry(struct dentry *dentry,
 }
 
 /**
- * eventfs_root_lookup - lookup routine to create file/dir
+ * __eventfs_root_lookup - lookup routine to create file/dir
  * @dir: in which a lookup is being done
  * @dentry: file/dir dentry
  * @flags: Just passed to simple_lookup()
-- 
2.56.0

