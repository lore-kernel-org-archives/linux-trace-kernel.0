Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287527;
	b=cMBSB8t+F1uw3zfxidlxdRBh69nz4Mvf1Ukulp6g1xL79sAV90FGbAoiF8Y4IZQW5x3p
	 CuxW4RLJafoLaEGlmoBmOTu6PV0pwkQTmNytKBF39YORJfCtVVsYpxA2dLGTbRa3rBgB4
	 phSfNjw59rFyDHvfMl75X2rf8btsXf++lhnGaXBPS+0mlAsDPa5QY7Tv5MgextqrkHOFr
	 hRXr7rXUVpjsC8oqG9NKABi6k9GVwiehqimC+EImmutuV938HMikecXJAgM0IC+Rf7Xvn
	 bkultzK7t/PxgkJG+dF10kDWw+HhnYLYlMGSKjBwD9EpIq1KcC274IPFMPtOrZ79TzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287527;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=HYA/brmzV3tz6UcDDxMyt1tKc9dnncrrnHVhBV2djlU=;
	b=mtybb572MjJUtJT3fnhKkLA1RicfpAPoA8f+VDLDCcA+iCUNAs3iBbp9rRVwm6Tg+orT
	 UifjevzHlSKPJXqC5kIuS1+WSnguuVgw5qSbwEhe5DIH0lVd1qWzorhFM106rHOX1whVb
	 dH0Fgg4gy4XW5NPw67vrzmkTstxNhMn5VNmP3cmLEOCa/82WL8ORn3zo3K+oPpV3JHUAS
	 V8I0pwEfjWzW49hMXP0s1G2P5OUQQoblNLwJRve0gf1JZFQGxn+Li/xtkTUWU6XbFY+zF
	 NGNiT+YV644mHR9B60/r6j3D5V8BKggrMgt7d1tAAeU+nf1Mnoig2eSz7W83Nf/BPGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=sn8PSFkr;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5F1606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=sn8PSFkr
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261226121836epoutp01374c28cbf24eddf4ed14f4be3f20ee94~0zPf93xQg3113631136epoutp01R
	for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:18:36 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261226121836epoutp01374c28cbf24eddf4ed14f4be3f20ee94~0zPf93xQg3113631136epoutp01R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798287516;
	bh=HYA/brmzV3tz6UcDDxMyt1tKc9dnncrrnHVhBV2djlU=;
	h=From:To:Cc:Subject:Date:References:From;
	b=sn8PSFkrMCpMgG/kdvmWbsY/ujJhb+Rv1/vywd28pbh76lT6of3IFJsHIBpxm+P8c
	 jdQfwNcBZ8C05qgLYT77Ej66zSmpWyh+Sx07Cuz8n5fkvEOR3xHxPjPJYvj5MHZLVl
	 prThrIx/AVJLOOkLalFq6bq3keRS0k9FsJTa4gxY=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas1p4.samsung.com (KnoxPortal) with ESMTPS id
	20261226121835epcas1p412a0c10d20693a310289fc7e98fefede~0zPemTCgZ1381913819epcas1p4f;
	Sat, 26 Dec 2026 12:18:35 +0000 (GMT)
Received: from epcas1p3.samsung.com (unknown [182.195.38.190]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jxM8C0JN2z6B9m5; Sat, 26 Dec
	2026 12:18:35 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas1p3.samsung.com (KnoxPortal) with ESMTPA id
	20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60~0zPd-L62D3274132741epcas1p3u;
	Sat, 26 Dec 2026 12:18:34 +0000 (GMT)
Received: from sangmoon-ubuntu-400 (unknown [10.253.105.252]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261226121834epsmtip1742a399fdb1d034659e69830eccdc5df~0zPd7bkq31967019670epsmtip1Z;
	Sat, 26 Dec 2026 12:18:34 +0000 (GMT)
From: Sangmoon Kim <sangmoon.kim@samsung.com>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, hk416.an@samsung.com,
	soohyung75.lee@samsung.com, sashiko-bot@kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, Sangmoon Kim <sangmoon.kim@samsung.com>
Subject: [PATCH v3] driver core: add device_shutdown tracepoints
Date: Sat, 26 Dec 2026 21:18:02 +0900
Message-ID: <20261226121806.2713670-1-sangmoon.kim@samsung.com>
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
X-CMS-MailID: 20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-712,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60
References: <CGME20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60@epcas1p3.samsung.com>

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

Signed-off-by: Sangmoon Kim <sangmoon.kim@samsung.com>
---
Changes in v3:
- Mark the parent argument of device_shutdown_start as nullable for
  BPF, as device_shutdown() passes NULL for root devices.

Changes in v2:
- Move the tracepoints inside the device_lock(dev) critical section.
- Pass the pinned parent pointer to device_shutdown_start instead
  of re-reading dev->parent.

v2: https://lore.kernel.org/all/20261225112601.1718045-1-sangmoon.kim@samsung.com/
v1: https://lore.kernel.org/all/20261222105026.10340-1-sangmoon.kim@samsung.com/

 drivers/base/core.c          |  6 ++++++
 include/trace/events/power.h | 42 ++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)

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
-- 
2.55.0

