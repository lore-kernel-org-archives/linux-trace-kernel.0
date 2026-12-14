Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265908;
	b=g0+6DeQEe7dCQEET/cZm6dxL3a48S431g8B5g3JP0018FYpz9W2fO8zheTixkSNjjOmX
	 30gG172G/zvzvBZCHgwmTILbX/sCSV5nXDSeLhJK/HByiF/UBQmOkX+ajT299883u2+fu
	 aj9mREHq6IpKkx2xG7V5calgoXVpY+20ASQerUy3BS3qJ58Tps0e1Tvp9Evh4GEJvjkap
	 YiNC7bEDusTHM+aXF3lI5Kx7lRRfwM1KMqviCthrYoreuT+RBz5ZYhgseURavlhnPm1XO
	 I18XPL3MOQ/kzHMxYCtIeR+lCzK8LPUzRE8dMfmZZ5zoCGZ2ijjkgkowg6CfnqEDKcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265908;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gPGWCSSZ30lmhwkksxuswqWiUUz+VrR8IZ9TwXdNoQQ=;
	b=UgCY7pxBOmd6LZwk95bRIQjq/Y03VCR5E2us3+dzw/4SChYgUZe8krpjM2wDyOHnsbli
	 GqWeCl4z1qxt7AI2tGEJ/tauzxCrzui7QuBOyQJvow4oPTrtzSvIPdCBMU1cKMReHae5Y
	 JurTAo4gyJ2LHV4LZmb7P3L369OVROwu0nqG//DWD4Ssarye9bB/vtjo+shzM6UwZW+2Y
	 /zwoIBTUQ1v0ya2EIHZUtCIaQ8ywB8dtFKdlosaci757P3+7BljTANaHu1ADAL4hBZ6El
	 s4FC2+Pz6Yb5T/57Gzo82dtjWNvCIpj0fF38sLmUilgBkmmNr3GbD0lJsuMKo6hd33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DOw9FOXJ;
	arc=none smtp.remote-ip=95.215.58.67
Received: from mta1.migadu.com (out-67.mta1.migadu.com [95.215.58.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE68606A338
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE68606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DOw9FOXJ
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Lw8+NkryWRkFJLf+5G/3t73EBYiPs+PsGVbfi+NVvp0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265906; v=1; x=1797870706;
 b=DOw9FOXJeRy1gBxY5M55+6fpuDn33uGgyh+B1V+P949xzp1mnURXdz6614pVNseoJIEsuCtt
 qRHXHMXQWW2BJhOI2s/YHg968L3/cUcHN6ug00GmzG1c8K5/NR+nDqNMAkbHsaNAUD8XJblXHC7
 5wBcaTZJC2RaVkz0AY1pKka0=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id efad6d9d00cb1536;
	Mon, 14 Dec 2026 16:31:46 +0000
X-Mizu-Trace-ID: efad6d9d00cb1536
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 10/15] rv: Add generic uprobe infrastructure for RV monitors
Date: Tue, 15 Dec 2026 00:30:06 +0800
Message-Id: <ff5aa29c566cd726c6db44de4b2004434bb4d47b.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

A monitor that instruments user-space function boundaries must register
uprobes and tear them down safely.  Add a small wrapper for that.

struct rv_uprobe embeds struct uprobe_consumer directly, avoiding a
separate heap allocation per probe.  The caller holds the probed
struct path for the full uprobe lifetime, keeping both the mount and
dentry/inode pinned, and releases it only after
rv_uprobe_unregister_sync().

rv_uprobe_unregister_sync() calls uprobe_unregister_sync(), draining
all in-flight handlers before the containing struct may be freed.

Suggested-by: Gabriele Monaco <gmonaco@redhat.com>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 include/rv/rv_uprobe.h      | 31 ++++++++++++++++++++++++++
 kernel/trace/rv/Kconfig     |  4 ++++
 kernel/trace/rv/Makefile    |  1 +
 kernel/trace/rv/rv_uprobe.c | 44 +++++++++++++++++++++++++++++++++++++
 4 files changed, 80 insertions(+)
 create mode 100644 include/rv/rv_uprobe.h
 create mode 100644 kernel/trace/rv/rv_uprobe.c

diff --git a/include/rv/rv_uprobe.h b/include/rv/rv_uprobe.h
new file mode 100644
index 000000000000..1bd45cb1406a
--- /dev/null
+++ b/include/rv/rv_uprobe.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Copyright (C) 2026 Wen Yang <wen.yang@linux.dev> */
+/*
+ * Generic uprobe infrastructure for RV monitors.
+ */
+
+#ifndef _RV_UPROBE_H
+#define _RV_UPROBE_H
+
+#include <linux/types.h>
+#include <linux/uprobes.h>
+
+struct path;
+
+/*
+ * The caller owns the probed struct path for the full uprobe lifetime.
+ * Free the containing struct and release the path only after
+ * rv_uprobe_unregister_nosync() + rv_uprobe_unregister_sync().
+ */
+struct rv_uprobe {
+	struct uprobe_consumer	uc;
+	struct uprobe		*uprobe;
+};
+
+bool rv_uprobe_is_registered(const struct rv_uprobe *p);
+int rv_uprobe_register(const struct path *path, loff_t offset,
+		       struct rv_uprobe *p);
+void rv_uprobe_unregister_nosync(struct rv_uprobe *p);
+void rv_uprobe_unregister_sync(void);
+
+#endif /* _RV_UPROBE_H */
diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
index 24ceeb54fdbf..eac53b7130c7 100644
--- a/kernel/trace/rv/Kconfig
+++ b/kernel/trace/rv/Kconfig
@@ -87,6 +87,10 @@ source "kernel/trace/rv/monitors/nomiss/Kconfig"
 
 # Add new monitors here
 
+config RV_UPROBE
+	bool
+	depends on RV && UPROBES
+
 config RV_REACTORS
 	bool "Runtime verification reactors"
 	default y
diff --git a/kernel/trace/rv/Makefile b/kernel/trace/rv/Makefile
index 5896ce268711..73702d058a9f 100644
--- a/kernel/trace/rv/Makefile
+++ b/kernel/trace/rv/Makefile
@@ -22,6 +22,7 @@ obj-$(CONFIG_RV_MON_DEADLINE) += monitors/deadline/deadline.o
 obj-$(CONFIG_RV_MON_NOMISS) += monitors/nomiss/nomiss.o
 obj-$(CONFIG_RV_MON_WAKEUP) += monitors/wakeup/wakeup.o
 # Add new monitors here
+obj-$(CONFIG_RV_UPROBE) += rv_uprobe.o
 obj-$(CONFIG_RV_REACTORS) += rv_reactors.o
 obj-$(CONFIG_RV_REACT_PRINTK) += reactor_printk.o
 obj-$(CONFIG_RV_REACT_PANIC) += reactor_panic.o
diff --git a/kernel/trace/rv/rv_uprobe.c b/kernel/trace/rv/rv_uprobe.c
new file mode 100644
index 000000000000..7d668dc66b99
--- /dev/null
+++ b/kernel/trace/rv/rv_uprobe.c
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Generic uprobe infrastructure for RV monitors.
+ */
+#include <linux/dcache.h>
+#include <linux/path.h>
+#include <linux/uprobes.h>
+#include <rv/rv_uprobe.h>
+
+int rv_uprobe_register(const struct path *path, loff_t offset,
+		       struct rv_uprobe *p)
+{
+	struct inode *inode = d_real_inode(path->dentry);
+	int ret;
+
+	p->uprobe = uprobe_register(inode, offset, 0, &p->uc);
+	if (IS_ERR(p->uprobe)) {
+		ret = PTR_ERR(p->uprobe);
+		p->uprobe = NULL;
+		return ret;
+	}
+
+	return 0;
+}
+
+bool rv_uprobe_is_registered(const struct rv_uprobe *p)
+{
+	return p->uprobe;
+}
+
+void rv_uprobe_unregister_nosync(struct rv_uprobe *p)
+{
+	if (!p->uprobe)
+		return;
+
+	uprobe_unregister_nosync(p->uprobe, &p->uc);
+	p->uprobe = NULL;
+}
+
+/* Global barrier over every probe dequeued so far. */
+void rv_uprobe_unregister_sync(void)
+{
+	uprobe_unregister_sync();
+}
-- 
2.25.1

