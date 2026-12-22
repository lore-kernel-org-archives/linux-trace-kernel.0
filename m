Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936645;
	b=ihYJSw8jC0Jn+SekMc2J7Ek3lSUbLNwXnMyY9oPLCxtIV0EVxdLWdnOnX4bpoLcm4opJ
	 2qcFdv8gFwsEHsIrgNM2Y/U7ynZu7a66jnMx0LdZqsdV1Bb0BTy/e797uPsbHLQ43Og4h
	 6f9AtODnYOBgWwQs74T0u9TmqPv4ac8fo5m7LFHSJlfh58CAvFjz+6QxNcguvIwisRmX0
	 za4vefMfESpQG0ZNRkgiKQ/SNE2/HbHOQtrO3PO+hGc02QeGaKz3bdiGWArLseQYIYgFL
	 jCRNIrXZePXMiLTRUCS2M00fZDu/F8NSJptgITXDMc06rueFcAlOXK3o5rNbetPQchg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936645;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=iNZz4f8JI2du105D1uhl1wURWCymo14zNmMqaNavj0U=;
	b=T1GMZHJPm/t+uiJ2BuJao02OclMMxl2i2MRegGgU8/FKn1sBABogoa/dxUrmcDxQs/LO
	 btN1IhqgubTTnAmKd2PGC+9kDnUa+XJxbgtqXrrBd4bgvBFYzE7nTDjrpvZD8skdg52Jg
	 mnqWEL97dbYPxHC+zkKykDQL9/CHDYdufxGpqBNpvtMHLnvvGczgBgXLOzaT5H5EoxW+F
	 0Aw+9XC76WjPYk1P84aRujxCP7fdPJB0rMiY0pERfl8aiDvKTcqKTymEy4lXUPQ8JMYxd
	 O5FnjZRgCu338eob5HxKsAFhuYKA6f2AUKD1uDe5r0Jv36yU6Zkf/wz84ad/sTUHGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Xo5zcRHh;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAD8606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBAD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Xo5zcRHh
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261222105041epoutp01bea1100049d2ed72b518d698b5b95a01~zjdmFtvy02856828568epoutp018
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:50:41 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261222105041epoutp01bea1100049d2ed72b518d698b5b95a01~zjdmFtvy02856828568epoutp018
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797936641;
	bh=iNZz4f8JI2du105D1uhl1wURWCymo14zNmMqaNavj0U=;
	h=From:To:Cc:Subject:Date:References:From;
	b=Xo5zcRHhBUGNCnNvdhF69dEmunm1t20xlxLA1RVZ58/rcxigP41RcpWh+wwMoTg7l
	 ASFv0C2EmpQAtRf3aAL9kzGWhAb6b0hAF/zcL2Ha/QBCrVm6Xq1NR3xUfwMqQJnwx4
	 A4TFyHrp2ozBCewBAm2604GV7XNQfFfgNG5WIxKs=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas1p1.samsung.com (KnoxPortal) with ESMTPS id
	20261222105041epcas1p1e4dd65fe670dfcdb90bd32e93985bad0~zjdlnEOE20862908629epcas1p17;
	Tue, 22 Dec 2026 10:50:41 +0000 (GMT)
Received: from epcas1p3.samsung.com (unknown [182.195.38.194]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jtsNc6V5nz6B9mB; Tue, 22 Dec
	2026 10:50:40 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48~zjdk2MyJ10085500855epcas1p2j;
	Tue, 22 Dec 2026 10:50:40 +0000 (GMT)
Received: from sangmoon-ubuntu-400 (unknown [10.253.105.252]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261222105040epsmtip1dea5c08f106b5b863e4b1ada039b4095~zjdky_gAq2232922329epsmtip1R;
	Tue, 22 Dec 2026 10:50:40 +0000 (GMT)
From: Sangmoon Kim <sangmoon.kim@samsung.com>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, Sangmoon
	Kim <sangmoon.kim@samsung.com>
Subject: [PATCH] driver core: add device_shutdown tracepoints
Date: Tue, 22 Dec 2026 19:50:07 +0900
Message-ID: <20261222105026.10340-1-sangmoon.kim@samsung.com>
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
X-CMS-MailID: 20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-712,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48
References: <CGME20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48@epcas1p2.samsung.com>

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
 drivers/base/core.c          |  6 ++++++
 include/trace/events/power.h | 42 ++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d..1efcfe8c0 100644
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
@@ -4907,6 +4909,8 @@ void device_shutdown(void)
 		list_del_init(&dev->kobj.entry);
 		spin_unlock(&devices_kset->list_lock);
 
+		trace_device_shutdown_start(dev);
+
 		/* hold lock to avoid race with probe/release */
 		if (parent)
 			device_lock(parent);
@@ -4935,6 +4939,8 @@ void device_shutdown(void)
 		if (parent)
 			device_unlock(parent);
 
+		trace_device_shutdown_end(dev);
+
 		put_device(dev);
 		put_device(parent);
 
diff --git a/include/trace/events/power.h b/include/trace/events/power.h
index 4d17eb307..3e5798941 100644
--- a/include/trace/events/power.h
+++ b/include/trace/events/power.h
@@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
 );
 #endif
 
+TRACE_EVENT(device_shutdown_start,
+
+	TP_PROTO(struct device *dev),
+
+	TP_ARGS(dev),
+
+	TP_STRUCT__entry(
+		__string(device, dev_name(dev))
+		__string(driver, dev_driver_string(dev))
+		__string(parent, dev->parent ? dev_name(dev->parent) : "none")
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

