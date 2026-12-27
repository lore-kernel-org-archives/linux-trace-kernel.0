Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372907;
	b=hflDYMVhmkGFE1fV1cC3IfcmrXfRDxXs2bt55eukYCs57ofh7HhEPu+BGATwxi6s5m8R
	 xW1E1d0DeV8rUp22xPn+sj0nKudO1/sXwTgCpolSzz2gZJ06mchM/MpsdCYzX7GjFwpAB
	 /zbAaHAq6nStc6mIjI6NXVZHBIAhKvFV53mks3HoCdfj1pHhAJdXzGz2sbYhdWY71t0Wv
	 xFi4pMHHHzuLGagRui1tv8Y4tP6e1ipLR/dbn9I4XkyKWsWYxU4xdzKC53tZJUK4YLOxi
	 MkyrOvRQ+bgb7krn9yS68nr4X7i1nWtLoTdVWw7RCOnW6RGEjRuEP8PRu4vSHcNlMTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372907;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=ZJWXndKMBHg6+kIPJAG5I/umU0hoybNah+L2ev6q8YI=;
	b=lsSaBvpHO+jMwMHvF/7vQ6QrbW0q0DXo22OjKXM4+ta9/XqQ43ULQJZisTeQCFB7CPOF
	 Nh5CWPEV5yrHIm9BcqY7Ghf1wXSH/tdeTLdplnx7CUYUqaWjbFsArD95rDtM2Ydvd0n1X
	 O6hzZGbfhUEKGpcWAzyJZ/QbstKRC+WFpZCQEtnavmKHf6PQTNUrJ08mokYHPMUK0MPTy
	 KV/nv+W0iOnNCyzgsQLJD7WMCXSoDAQjXE/+TIStHmNfrxNTcjKML6k3WRNxcL0tHMy35
	 cj2SNHD4/Ufbb8od1+wfO5n5J/HyZOY1h+dEVa4q4TJuWEujY/CJ/QEwSgIlDrhjiDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ULVXlHby;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF39606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ULVXlHby
Received: from epcas1p3.samsung.com (unknown [182.195.41.47])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261227120139epoutp04e9eea575b7673138302d851373af1b08~1Gp_tIip42437024370epoutp04h
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:01:39 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261227120139epoutp04e9eea575b7673138302d851373af1b08~1Gp_tIip42437024370epoutp04h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798372899;
	bh=ZJWXndKMBHg6+kIPJAG5I/umU0hoybNah+L2ev6q8YI=;
	h=From:To:Cc:Subject:Date:References:From;
	b=ULVXlHbyhsNJEnv90+968eP8SdcXVmjokAnBhXCQq208NoYokzTari+Pv/72lGyIf
	 W8LleFdM5bgm/kvh9AgmgTGsu4C+H+MTycTpK2QUycPt4Pnoxf7UD7ca9nH3JNgAUf
	 IZ514mSWfaEQopr3z4BRVbf7qKkTdmBQMEphicV8=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas1p4.samsung.com (KnoxPortal) with ESMTPS id
	20261227120137epcas1p4e4cc2c91637880aad9226a54b6cec4c1~1Gp9aRXDW1469314693epcas1p4i;
	Sun, 27 Dec 2026 12:01:37 +0000 (GMT)
Received: from epcas1p2.samsung.com (unknown [182.195.38.115]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jxyk9529Gz3hhT4; Sun, 27 Dec
	2026 12:01:37 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261227120136epcas1p215387db1cd7ca5425011237734386d1e~1Gp8Z9DcO2397623976epcas1p2k;
	Sun, 27 Dec 2026 12:01:36 +0000 (GMT)
Received: from sangmoon-ubuntu-400 (unknown [10.253.105.252]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261227120136epsmtip1edcc697b709a909a04cd7c5170d7f4b3~1Gp8VghiZ2245922459epsmtip14;
	Sun, 27 Dec 2026 12:01:36 +0000 (GMT)
From: Sangmoon Kim <sangmoon.kim@samsung.com>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, hk416.an@samsung.com, soohyung75.lee@samsung.com,
	bpf@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	sashiko-bot@kernel.org, Sangmoon Kim <sangmoon.kim@samsung.com>
Subject: [PATCH v4] driver core: add device_shutdown tracepoints
Date: Sun, 27 Dec 2026 21:00:55 +0900
Message-ID: <20261227120105.3230695-1-sangmoon.kim@samsung.com>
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
X-CMS-MailID: 20261227120136epcas1p215387db1cd7ca5425011237734386d1e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-712,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261227120136epcas1p215387db1cd7ca5425011237734386d1e
References: <CGME20261227120136epcas1p215387db1cd7ca5425011237734386d1e@epcas1p2.samsung.com>

Add device_shutdown_start/end tracepoints so that a hang during
device_shutdown() can be attributed to the device whose shutdown did
not complete: the last start event without a matching end event
identifies the device, its driver and its parent.

The shutdown phase currently has no ftrace coverage: pm_print_times
and the existing device_pm_callback_start/end events only cover the
suspend/resume callbacks. These events mirror device_pm_callback_start/end
and are consumed the same way: live tracing, or post-mortem analysis
of a persistent ring buffer (reserve_mem / trace_instance) after a
soft reset.

For example, attributing a shutdown hang from a persistent buffer
after a watchdog reset:

  device_shutdown_start: gpio-keys gpio-14, parent: 10500000.pinctrl
  device_shutdown_end:   gpio-keys gpio-14
  device_shutdown_start: foo-driver foo-dev, parent: 10600000.i2c

Here foo-dev has a start event but no matching end, so the shutdown
hung there.

The parent argument of device_shutdown_start is marked __nullable for
BPF, as device_shutdown() passes NULL for root devices.  If the named
tracepoint template cannot be resolved, BPF falls back to the unnamed
btf_trace_ typedef, where the suffix is lost; the event is therefore
also listed in raw_tp_null_args[], mirroring device_pm_callback_start.

Signed-off-by: Sangmoon Kim <sangmoon.kim@samsung.com>
---
Changes in v4:
- Add device_shutdown_start to raw_tp_null_args[]: the fallback to the
  unnamed btf_trace_ typedef cannot see the __nullable suffix.

Changes in v3:
- Mark the parent argument of device_shutdown_start as nullable for
  BPF, as device_shutdown() passes NULL for root devices.

Changes in v2:
- Move the tracepoints inside the device_lock(dev) critical section.
- Pass the pinned parent pointer to device_shutdown_start instead
  of re-reading dev->parent.

v3: https://lore.kernel.org/all/20261226121806.2713670-1-sangmoon.kim@samsung.com/
v2: https://lore.kernel.org/all/20261225112601.1718045-1-sangmoon.kim@samsung.com/
v1: https://lore.kernel.org/all/20261222105026.10340-1-sangmoon.kim@samsung.com/
---
 drivers/base/core.c          |  6 ++++++
 include/trace/events/power.h | 42 ++++++++++++++++++++++++++++++++++++
 kernel/bpf/btf.c             |  1 +
 3 files changed, 49 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d..2cfbfd354 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -33,6 +33,8 @@
 #include <linux/swiotlb.h>
 #include <linux/sysfs.h>
 
+#include <trace/events/power.h>
+
 #include "base.h"
 #include "physical_location.h"
 #include "power/power.h"
@@ -4912,6 +4914,8 @@ void device_shutdown(void)
 			device_lock(parent);
 		device_lock(dev);
 
+		trace_device_shutdown_start(dev, parent);
+
 		/* Don't allow any more runtime suspends */
 		pm_runtime_get_noresume(dev);
 		pm_runtime_barrier(dev);
@@ -4931,6 +4935,8 @@ void device_shutdown(void)
 			dev->driver->shutdown(dev);
 		}
 
+		trace_device_shutdown_end(dev);
+
 		device_unlock(dev);
 		if (parent)
 			device_unlock(parent);
diff --git a/include/trace/events/power.h b/include/trace/events/power.h
index 4d17eb307..0d7191281 100644
--- a/include/trace/events/power.h
+++ b/include/trace/events/power.h
@@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
 );
 #endif
 
+TRACE_EVENT(device_shutdown_start,
+
+	TP_PROTO(struct device *dev, struct device *parent__nullable),
+
+	TP_ARGS(dev, parent__nullable),
+
+	TP_STRUCT__entry(
+		__string(device, dev_name(dev))
+		__string(driver, dev_driver_string(dev))
+		__string(parent, parent__nullable ? dev_name(parent__nullable) : "none")
+	),
+
+	TP_fast_assign(
+		__assign_str(device);
+		__assign_str(driver);
+		__assign_str(parent);
+	),
+
+	TP_printk("%s %s, parent: %s",
+		__get_str(driver), __get_str(device), __get_str(parent))
+);
+
+TRACE_EVENT(device_shutdown_end,
+
+	TP_PROTO(struct device *dev),
+
+	TP_ARGS(dev),
+
+	TP_STRUCT__entry(
+		__string(device, dev_name(dev))
+		__string(driver, dev_driver_string(dev))
+	),
+
+	TP_fast_assign(
+		__assign_str(device);
+		__assign_str(driver);
+	),
+
+	TP_printk("%s %s",
+		__get_str(driver), __get_str(device))
+);
+
 TRACE_EVENT(suspend_resume,
 
 	TP_PROTO(const char *action, int val, bool start),
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 4e5a31d83..9bf17da9a 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7335,6 +7335,7 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "netfs_failure", 0x10 },
 	/* power */
 	{ "device_pm_callback_start", 0x10 },
+	{ "device_shutdown_start", 0x10 },
 	/* qdisc */
 	{ "qdisc_dequeue", 0x1000 },
 	/* rxrpc */
-- 
2.55.0

