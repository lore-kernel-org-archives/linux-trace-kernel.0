Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162356;
	b=ocXcxaPeOmBARoYadsz/23DZJxMV8di5ZtnHtJkf79cNGOef69nZsz0+Oq2R2GJ0TYGI
	 j0Jr423Ya4O8GbccNerPoHwK+JiscLiUeEJocOAZzsAE9YIzw7sdFHaYQblXArgyi3FrI
	 z75aL501iNCu30RhtsDxTUb9qiRG1Gybb7RkLpzcn+DBS7IPotuLsY20/BJJuwwr0wAME
	 O7EmpR96IZXxEgKBe0ak3xp9v9Av/gRs/3t5uAc3yYDkpoEADUrhUEwvlGU0wu86c4srw
	 k+W1JILzQrVyXViksLPuwHaEbCl4Jd0tJbdOhYmYlNr3/T8JQxxRK+HHfd5Ai86r5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
	b=2/FQwfsDU1oa4hjad/28vu6wtVqlDfyYe1Q3CwVQlqCOmc0eHD2lAVp0b2hR+D7FnUyD
	 RJHYAPRHeCxcty2fGDxwNPjWEr2sao6MXGGIyuDA2jWzSMzOVmFfMGMaMQSMlGcmLypst
	 3ta0esM3I/tQxQQmnPDh54uz98FxgmYbcb7wif0qLxJGWHdhringA3/pTcwmgebv1TXaY
	 /NiJuSMaFn7fsC/FshIlOuBWhmNU2e5rwdCkEkVsc9We0dCqp+WLX0RTirBQjOGNBq5+o
	 /ty3prYpnYIgDlPCc/8XiHmMnElM+7sbSIu+SxwJiJ02FbsRCSAwcL//wI92QgW6LzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqhxQLcE;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4476606A322
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4476606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqhxQLcE
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so62776045e9.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162354; x=1796767154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
        b=uqhxQLcE2CG4jYpGPnT9PUaaG16MC3opH6u0h0ENov6VPOTQimLJUx2tx7JrY7Sx/q
         BDmu37EkBEheVMeC012scUSQEGGhcpxaCabWnQWJnBO+qoCuastHIMLF0UYOu1qCWBOF
         5Cqx5oszLZM4UWOMRol8qbLzaVhaPHXBDid1A7e7QUT8HHedsLY3RamfNUr8adbKY43L
         bd6g8T3QNCpvFJuHQmwTzbeJiLoOp1EDBt71cS1eVySCm8Ks0yr0aKJ7+QEzGL3Vxcjo
         OGAMKmfhwQ7qpjBVwy6q9GTs1Ska3FCAHaPWzXDUznvCiJkudiZ0KQGJdXObsdqB5nxD
         oaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162354; x=1796767154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
        b=ZUZy/MxGmuvsfpFCiI06gXk4esxWoYIeXriJVyfMRLfL/BNgarBDQq3gPJDwC2Mto2
         nUWRgCrmMmuWBzQirgGxnzPJLmiJmIaygOXLob1cHGu3FDZfA4jemqWJf6c2K2IBtr8u
         zLql81aTVzLnNVTWtxO0YwCUilZZgfkETWFyhYX8qvTcpUdCX5Sf+bDyvMQzhdq5LGcC
         OMWPAByCIpvFJLhIfElrBo39TVRGjcux1t504YTY0N+J6gOlHGlwvdfxR+zrLce7tE7Q
         GpsbyuMoJG3zY1VtWV4u8pHW1pdUh3Z7LAckgP6SG/TYEe/Fi8OT6tuuxaixXBoKijYd
         yKSQ==
X-Forwarded-Encrypted: i=1; AL+hErFkTLaSRdJrZ8uIR2K3yxBZUXmhBmYM2hD43hRbrgVrlIBHViZqB5qUCbsiih+2qnGgF795lNE1QnLGqZxm/JoYvBQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XR27zsAKjGDtxBO2d2gYZ4tFJQXJRwo4cql0LH27ka/VdthVH
	KpKnpx2ZKJPJn7sVBNqCLW/uZ1/jp1Op+0czTrq/1N+XQODh2JNHsN7PY5j3xzdf
X-Gm-Gg: AZFdTZeTd7x+94IfBKcavoZG2sfKpvqoAZjGZOZt5kOmlM127hwDXxWGkJg6Qh5wMzo
	UCISL0UU2So8ThhqN4Wpg/aCRh1Tj21LNo2GkLkpFUs6QQhoKdIUnWJyugBiJu/C8LJMKZRhYPE
	X7sQB7xayHPBpg72WTJudbWYGQz4TRBxt8fuLHDNNwJo1PzFQOY+Cs24dZ2IRX23dcq3JgcJLC0
	zlmBjK1rtsZskNkLpQaUdQ4wn9W04qWm2rX8U6KICGlQVpe/ufA5cBzZwdynzoymDP1cHr+VSq3
	3HCi79sm6CFjymXfyo/PE/le9Cs41BEKyP99QWfMaygTTmcMKsmh80FKeYpzBfYZDdQp3n5OzcK
	n3Hc/Bl3WdsqKlMNAswWmsekNLIS5/IfUyxM9C+Gv4eJbMY0yHaOaczLc+J37V/0mcMmbT18UFs
	Io+rtCRdPMMSgDdx+how/wfPQ4NugP/C7hgY6wbk+Cc6u1LRMnzDXAZPU+wZPxlqXYvwkQfW8Ir
	2tMww5bzVIgazYkhmrXwWHkoMfg7yWrN+PrWx3HJd74oO3qabwhLryAu36sqbmhZjiSz7Jc7Xwv
	1NDk/I4He7pAP4zyn6aPUmU+VcutZGMSUv9xJy33TyrjUZI4wYdZ0Pzvb0HpdU8pXCD/GGbj2mr
	/JmG8WWAeivk9rg==
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr815613855e9.28.1796162353799;
        Tue, 01 Dec 2026 13:59:13 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm322053645e9.13.2026.12.01.13.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:59:13 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing: Fix trace_event_file leak on read-only instances
Date: Tue,  1 Dec 2026 21:59:12 +0000
Message-ID: <20261201215912.723997-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

event_create_dir() takes a reference on the trace_event_file that is
dropped by the release callback of the "enable" eventfs entry. A
read-only (backup) instance only registers the first
NR_RO_EVENT_ENTRIES entries, so release_ei() never reaches that
callback and every trace_event_file of the instance is leaked when it
is removed.

Move the release callback to the "format" entry, which all instances
have.

Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
Changes in v2:
- Keep the comment naming the file whose release drops the reference (Steven)
- v1: https://lore.kernel.org/linux-trace-kernel/20261126214544.1202386-1-devnexen@gmail.com/

 kernel/trace/trace_events.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 7f89160aeff3..e36232218fd5 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3276,7 +3276,7 @@ static int event_callback(const char *name, umode_t *mode, void **data,
 	return 0;
 }
 
-/* The file is incremented on creation and freeing the enable file decrements it */
+/* The file is incremented on creation and freeing the format file decrements it */
 static void event_release(const char *name, void *data)
 {
 	struct trace_event_file *file = data;
@@ -3298,6 +3298,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "format",
 			.callback	= event_callback,
+			.release	= event_release,
 		},
 #ifdef CONFIG_PERF_EVENTS
 		{
@@ -3317,7 +3318,6 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "enable",
 			.callback	= event_callback,
-			.release	= event_release,
 		},
 		{
 			.name		= "filter",
@@ -3380,7 +3380,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 
 	file->ei = ei;
 
-	/* Gets decremented on freeing of the "enable" file */
+	/* Gets decremented on freeing of the "format" file */
 	event_file_get(file);
 
 	return 0;
-- 
2.55.0

