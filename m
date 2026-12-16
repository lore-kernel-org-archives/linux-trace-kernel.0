Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381996;
	b=IbH2oj8G5Gli0FHdOPQXY76qjUl7dM7GSBZaq2ADZWw5U1EDVXN7BoY1p1H1m2scVhed
	 icaIql1o7haQRj8g1txcN/ig6rYqxulpa96ABXesFY+GHnXV9nyNTQ69KDM0vJk9Lfvml
	 PmecyTQIqkHO7eydxK5PI9L31YM9xvctELxH0Baccv9S8u54ssDX0cdKcvLwa2tUwZPOY
	 s77v2B0ci1OdBHckkKDZVwj8CVk0yDhKFF1r/sjJFnE4dBjoZ+mPxygVGIVVqI0kwIOxN
	 uZjfPfE4u1qqsNFnJY0Noamh9ENM8QhRWcnUXl58dzmX2L1cw+RGzLxePudl4WeO+wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u9k5kCjIYkmPY9s+uDeqBhtAanjOXzaZsvwIE+Xr/YU=;
	b=Qr0R8kwWlKDN44aXcsaZdcTee5aCwuOJx4PPWXr8hLZ5Dm3JhmCOGlPqmm5FQTY8EHOC
	 Wuu965ZQLOLAMqVQUDsqN9MGEdF6ID/5fO9W8B/SMf3c2IO6ZWouC5fP+7AefTdx/aPT0
	 KZBkWM1sVu+nmRjTRHVl6FWvWrHqymO9Fkz2Kd88Rqsq7cj4zQGm+6TM5ZJiQg7+UwVjh
	 swIY0HKqdOjaLua18tHeE8RoSZejqdr0Ba2st4XmT7WpQ4KUpcBz6gAIAnEN3tRin0pVw
	 CZEX0tSiREARaV6UKIRSPXu+2W5pOe1QUg0rScQcswfl6QFmG96WfaELzBH5RTXyg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ZgIKTK/S";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1846E60A2629;
	Wed, 16 Dec 2026 00:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1846E60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZgIKTK/S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381997; x=1828917997;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wqgMS3DSyU+HGAKinXfW86PuXjF8xjawykSX04pohXQ=;
  b=ZgIKTK/SbQzkJyJ3R9W4dNOisIaYxDCgyvMLD4sLziRipOXm0Xlz05Pl
   DTafa9AYvEbgCewQgCxWSOaaKmqyI3fReF1iEnNtHJfTrIvmS82PPyewl
   mkVFRy26ajpLSNj2Eh2Mke3WB584VauPGJBgylLuIQ4kwuSipzke5onJW
   fN4pKUK8X0rueA65FTfbf3eMsexuR2BXFTiyVJyJxehN9DLn0oyNiHiCu
   vKEa0Pj3kLU/pntaONTt6+gIjxY1vgiw+WSh4EfbEmZa+Ce0/EvG9L94F
   Yv8YXhpowA0qV/9wb605Qs4OK+LQBFwTNH6nX3N6AwuWvMGYWifd1A7O9
   A==;
X-CSE-ConnectionGUID: pDqHEbX2Qr+S1z79FRuBHQ==
X-CSE-MsgGUID: pH1PbOUGQoaemyh3YmMPvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1220381"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1220381"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:46:35 -0800
X-CSE-ConnectionGUID: 5JZ2P9PrSSiJT6AP9CJkXA==
X-CSE-MsgGUID: ROOK7zcFT76pdLFG6MYNoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084826"
Received: from jf.intel.com ([10.165.154.102])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 16:46:35 -0800
From: Ehab Ababneh <ehab.ababneh@intel.com>
To: ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org,
	tony.luck@intel.com
Cc: ashok.raj.linux@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	peterz@infradead.org,
	sathyanarayanan.kuppuswamy@linux.intel.com
Subject: [PATCH v4 13/18] platform/x86/intel/ifs: Add new sysfs interfaces {status, details, cpus_ran}_list
Date: Tue, 15 Dec 2026 17:48:48 -0700
Message-ID: <20261216004853.429364-14-ehab.ababneh@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216004853.429364-1-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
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

From: Jithu Joseph <jithu.joseph@intel.com>

Problem
=======
The current legacy interface for Intel In-Field Scan is designed to
simultaneously test all CPUs in a group [1], but it only reports a
single result for the whole group and doesn't indicate which CPUs have
been tested. This results in the following issues:

  - All CPUs in a group can hold different statuses, but when the group
    does not pass, the user cannot see which CPU failed or was not
    tested.

  - The topology of a group of CPUs may vary across systems. For example,
    in a Hyper-Threading (HT) system, the group consists of all CPUs in
    a core, while in a Dual-Core Module (DCM) based system (e.g., Intel
    Diamond Rapids CPU), two cores in a module form a group. The user may
    be unaware of the group topology and test each CPU of the system
    individually, leading to duplicate test runs.

Solution
========
The user continues to write a single value to run_test, and while the
legacy sysfs reports the result of the whole group (pass only if all
CPUs in the group passed), new sysfs interfaces {status, details,
cpus_ran}_list provide results for each CPU tested as part of a group.
The user can check for the presence of new sysfs interfaces to
understand that multiple results are available, read them, and identify
which CPUs have been tested to avoid duplicate tests.

  intel_ifs_0
  +---- run_test	<--- Same legacy file
  +---- current_batch
  +---- details
  +---- details_list	<--- Details for all CPUs in the group (new)
  +---- dev
  +---- image_version
  +---- status
  +---- status_list	<--- Status for all CPUs in the group (new)
  +---- cpus_ran_list	<--- CPUs in the group that ran the test (new)
  \---- uevent

Example of reading the cpus_ran_list to see the CPUs tested:

  echo 0 > run_test
  cat cpus_ran_list
  0,96

  cat status_list
  pass pass

  cat details_list
  0x8086 0x8087

[1] Indicated by bits [20:16] of MSR_INTEGRITY_CAPABILITIES when bit 21 is
    set. E.g., in Hyper-Threading (HT) systems, a group includes all
    threads in a core; in a Dual-Core Module (DCM) system, a group includes
    all CPU cores in a module.

Signed-off-by: Jithu Joseph <jithu.joseph@intel.com>
Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
Tested-by: Yi Lai <yi1.lai@intel.com>
---
 drivers/platform/x86/intel/ifs/sysfs.c | 61 ++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/drivers/platform/x86/intel/ifs/sysfs.c b/drivers/platform/x86/intel/ifs/sysfs.c
index 287f96bb033e..e600e325bf0c 100644
--- a/drivers/platform/x86/intel/ifs/sysfs.c
+++ b/drivers/platform/x86/intel/ifs/sysfs.c
@@ -2,10 +2,13 @@
 /* Copyright(c) 2022 Intel Corporation. */
 
 #include <linux/cpu.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/fs.h>
+#include <linux/percpu.h>
 #include <linux/semaphore.h>
 #include <linux/slab.h>
+#include <linux/sysfs.h>
 
 #include "ifs.h"
 
@@ -135,6 +138,61 @@ static ssize_t image_version_show(struct device *dev,
 
 static DEVICE_ATTR_RO(image_version);
 
+static ssize_t status_list_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct ifs_data *ifsd = ifs_get_data(dev);
+	struct ifs_test_output *pcpu_state;
+	int lcpu, len = 0;
+
+	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
+		pcpu_state = per_cpu_ptr(ifsd->result_ptr, lcpu);
+		len += sysfs_emit_at(buf, len, "%s%s", (len > 0) ? " " : "",
+				     status_msg[pcpu_state->test_result]);
+	}
+
+	if (!len)
+		return sysfs_emit(buf, "none\n");
+
+	len += sysfs_emit_at(buf, len, "\n");
+
+	return len;
+}
+
+static DEVICE_ATTR_RO(status_list);
+
+static ssize_t details_list_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct ifs_data *ifsd = ifs_get_data(dev);
+	struct ifs_test_output *pcpu_state;
+	int lcpu, len = 0;
+
+	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
+		pcpu_state = per_cpu_ptr(ifsd->result_ptr, lcpu);
+		len += sysfs_emit_at(buf, len, "%s%#llx", (len > 0) ? " " : "",
+				     pcpu_state->test_details);
+	}
+
+	if (!len)
+		return sysfs_emit(buf, "none\n");
+
+	len += sysfs_emit_at(buf, len, "\n");
+
+	return len;
+}
+
+static DEVICE_ATTR_RO(details_list);
+
+static ssize_t cpus_ran_list_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct ifs_data *ifsd = ifs_get_data(dev);
+
+	if (cpumask_empty(&ifsd->grp_cpumask))
+		return sysfs_emit(buf, "none\n");
+
+	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(&ifsd->grp_cpumask));
+}
+
+static DEVICE_ATTR_RO(cpus_ran_list);
 /* global scan sysfs attributes */
 struct attribute *plat_ifs_attrs[] = {
 	&dev_attr_details.attr,
@@ -142,6 +200,9 @@ struct attribute *plat_ifs_attrs[] = {
 	&dev_attr_run_test.attr,
 	&dev_attr_current_batch.attr,
 	&dev_attr_image_version.attr,
+	&dev_attr_status_list.attr,
+	&dev_attr_details_list.attr,
+	&dev_attr_cpus_ran_list.attr,
 	NULL
 };
 
-- 
2.43.0

