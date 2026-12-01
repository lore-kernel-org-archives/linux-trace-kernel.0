Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109472;
	b=rhXbKPlExUCXlNZ7mHE6SFHMUaFxnsUB6I+SqqKfm/nLMy3/ePm7DbjkrgIqekNawL77
	 G3O2WNHq+jsidJ7jAKZmkBvkpNipDzImCJsepYZTABNXgeiNSHeCRd6HUtVf/V4ah0zar
	 bOfuyXqjPQ4PveCpSE8ws/hIoawNyD+AAmFblGAPePkAZbOXmjEttnBngZprJTKdUG0hF
	 xbcAykto6Tq/OYZHD6KfYDN1Lt+scg6AEPn7uapYMlOx3g1ziI62+27uBecylD64+qzU1
	 81LtUMC0P5H3D5c4OmOMMqVzp6EXhqjUm7eL0IqfNV0H7ETKppc/aa75fHY5AIJF2gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109472;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b41+Gcr4NDXdgAn+vYIFKQfhEhP2jBukBjsPOX/b9RQ=;
	b=3HxYR+gfXChKcvghLK5W5xcrt9G9FncDXyIuwmMTGf6vb+2jypucZtY5ReA4unL2H8ez
	 YS1azIOI3WOOQvqBk1o7JfT7VRlw8Wx1JSO9pcXjVMRCX0N4S78ky6Goz2mracyitLiqP
	 Os2yf4kXG1f3t4Ejj8qDNgTynOdP3a0sgJ19VfWH3hvev1kVFDyXEIObQY7Zk+6OBTtLf
	 g4Hprk088/BswGplBdfCkbJLYlNrZR2F0YwYoQWgW7CnnyjaGsFZ3Jv+IoWMTQ1/0OEs1
	 T/zI/BZLnmTdcuBulBqQEQq6kwIY6bBaxO4i9RlK5XmJsc9e155U/ckzMqsGyHWjdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="l/VBwErG";
	arc=none smtp.remote-ip=95.215.58.59
Received: from mta1.migadu.com (out-59.mta1.migadu.com [95.215.58.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BF4606A32C
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BF4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l/VBwErG
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D7IuehVyUj5LtVDRZ/dpU/Wiyo0ZwUy2LAoIiBhnOsc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796109468; v=1; x=1796714268;
 b=l/VBwErGZtzOWz1k1mF2LXbYXfaZqc/Dr85AvL6Gvr+MuoWClNVUEKQaVCHUuk3V+BL5YN4C
 kQJxF8juCWe7MJZTkk+/DSnYJa4eJmp4CzU8CeMTQft8Kta1DW9KP1rqdLx0dtp/KHveyCwKKcH
 eDhIP5dAgeqHJMZ2rg1uglCI=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b18b035b87c5756d;
	Tue, 01 Dec 2026 07:17:48 +0000
X-Mizu-Trace-ID: b18b035b87c5756d
X-Migadu-Flow: FLOW_OUT
From: Youling Tang <youling.tang@linux.dev>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>
Subject: [PATCH] tracefs: Fix typo in a comment of eventfs_entry kerneldoc
Date: Tue,  1 Dec 2026 15:17:21 +0800
Message-ID: <20261201071721.918308-1-youling.tang@linux.dev>
X-Mailer: git-send-email 2.43.0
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

Fix a typo "evenfs_callback" to "eventfs_callback" in a comment.

Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
---
 include/linux/tracefs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/tracefs.h b/include/linux/tracefs.h
index bc354d340046..ab7f86ff7e6a 100644
--- a/include/linux/tracefs.h
+++ b/include/linux/tracefs.h
@@ -69,7 +69,7 @@ typedef void (*eventfs_release)(const char *name, void *data);
  * @name:	Then name of the dynamic file in an eventfs directory
  * @callback:	The callback to get the fops of the file when it is created
  *
- * See evenfs_callback() typedef for how to set up @callback.
+ * See eventfs_callback() typedef for how to set up @callback.
  */
 struct eventfs_entry {
 	const char			*name;
-- 
2.43.0

