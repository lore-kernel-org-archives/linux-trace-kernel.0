Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381996;
	b=ReShxpj61QCS8a9MRTmmfMbRP9jWQn2jlP1NLDKc1iPdxDBJh5o9Feoz0wqFqXrWqkCj
	 nbGfK35O9RnvRl2BRitUnE3HNpHJshRsRkYrujGT1KNCfJZhbwCRDc3OhSNYveEStPe0g
	 sa/znp/1UkWNMnydr0wWo8bfJ3zXq3LfnHTL4/B4zHrnnfonRrsUR826NKWO9dK6wo01D
	 RS5L+rcRkorGABV8lR7cAMONNoftibv/wyz+/P2RRO/JckbHCf16HLVYK0OIo9b4JOh+H
	 fnab3WxZ9IEtFP6QBZ6Sd2uz08y85t6r6yJjw99w2g/xGUZMjLUYtY6LdQMJSnR7qgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LGqykZxnS7rxEC/N1SEYFpjLgBvzDSeINAUinXQ2QwM=;
	b=zaNrt1CYiHbAsKgpd//eJJ86nJOumQZmts6KQ8M60pVU1B1Oe0tZAQ9uSoGjC16eg6gX
	 qRFaEG3H6H+3LzF/OvuT2ydg5q4KjiVmy8BygzTntjRH8XTQC15Tp5uUBpGOGpVADUO/O
	 ax9Wtc7z5kJ+HYaN9nCLc2eGr4qdbMcLV4it/WvYPdu0IB3jC10uJCb2cGz6G9lfD0E+c
	 MVgTP+cRnEHcipfxv5BYAVYuRL+TfARaq9pB6H8HpvXXW1uzxWWC5g0S13s5qIQJU900P
	 4Grd0lNtc+FS63m7yrjO5ttYwbU8hkvQSD2jQ2dwDvPjHWu6EvsLM5LnkoRYhil/3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nu9v6ZZr;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6CF60A2633;
	Wed, 16 Dec 2026 00:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6CF60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nu9v6ZZr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381997; x=1828917997;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/Zq7o6g8pnIylTEBRLiBmLK07X1/EzBnMIrx2YaJLHA=;
  b=nu9v6ZZrECyxPMe7eDeNr6Kqp5rAQiQGlf7a5biSYEAnL1XbUiDQdURP
   iJW4jwG9tm3vOiH8sOo1alHfvPnVXSzIhCWI2unx6qxl+hrjI0JIETr9v
   LCh/OxjLBHGy+K1XXOpHSn7e6BGd6apkhTK9KDYUAeQafi41ymcL8Zrav
   emykXqOpbUCy1nEtGfivSBXGqouh1UWn6L3Ei8vq3cD/jLCA0M/SrLvga
   PjaWfhKQoDz6CYIfXu7s+l1bCfYdeJ8AItRnts5U3PmFioEPitI60hPwX
   MF1euis2ncuGP+JuRXlZjecKsJ+iN2wsSx29HcOXL+aKwvcsUIbBtztvC
   w==;
X-CSE-ConnectionGUID: en1ZkyDgTrW1mybr7WSGyA==
X-CSE-MsgGUID: pbDk4sgsRmW1TrJm02WSNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1220391"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1220391"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:46:36 -0800
X-CSE-ConnectionGUID: ABaMST2ZSra5XekWOG6abw==
X-CSE-MsgGUID: 9P845f7rSZ6ve92bWTbnRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084831"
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
Subject: [PATCH v4 14/18] platform/x86/intel/ifs: Add additional details sysfs interface
Date: Tue, 15 Dec 2026 17:48:49 -0700
Message-ID: <20261216004853.429364-15-ehab.ababneh@intel.com>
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

The MSR_LAST_SAF_WP register provides information about the core when
the last WRMSR(ACTIVATE_SCAN) was executed. It is available only if
enumerated in bits [10:9] of MSR_INTEGRITY_CAPABILITIES.

Add a new sysfs interface, addnl_details_list, to user space to
provide additional details about the last In-Field Scan testing. On
parts that do not enumerate it (SAF_GEN=0), addnl_details_list reports
0x0 for each CPU.

Signed-off-by: Jithu Joseph <jithu.joseph@intel.com>
Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
Tested-by: Yi Lai <yi1.lai@intel.com>
---
 drivers/platform/x86/intel/ifs/ifs.h     |  2 ++
 drivers/platform/x86/intel/ifs/runtest.c |  4 ++++
 drivers/platform/x86/intel/ifs/sysfs.c   | 24 ++++++++++++++++++++++++
 3 files changed, 30 insertions(+)

diff --git a/drivers/platform/x86/intel/ifs/ifs.h b/drivers/platform/x86/intel/ifs/ifs.h
index 1a5d55546345..db1f50dd8942 100644
--- a/drivers/platform/x86/intel/ifs/ifs.h
+++ b/drivers/platform/x86/intel/ifs/ifs.h
@@ -140,6 +140,7 @@
 #define MSR_CHUNKS_AUTHENTICATION_STATUS	0x000002c5
 #define MSR_ACTIVATE_SCAN			0x000002c6
 #define MSR_SCAN_STATUS				0x000002c7
+#define MSR_LAST_SAF_WP				0x000002c9
 #define MSR_ARRAY_TRIGGER			0x000002d6
 #define MSR_ARRAY_STATUS			0x000002d7
 #define MSR_SAF_CTRL				0x000004f0
@@ -335,6 +336,7 @@ struct ifs_device {
 
 struct ifs_test_output {
 	u64	test_details;
+	u64	addnl_details;
 	int	test_result;
 };
 
diff --git a/drivers/platform/x86/intel/ifs/runtest.c b/drivers/platform/x86/intel/ifs/runtest.c
index ae2c27755827..63c2e21a3435 100644
--- a/drivers/platform/x86/intel/ifs/runtest.c
+++ b/drivers/platform/x86/intel/ifs/runtest.c
@@ -196,6 +196,7 @@ static int doscan(void *data)
 	struct run_params *params = data;
 	union ifs_status status;
 	struct ifs_data *ifsd;
+	u64 saf_wp = 0;
 	int start, stop;
 
 	ifsd = params->ifsd;
@@ -222,9 +223,12 @@ static int doscan(void *data)
 	wrmsrq(MSR_ACTIVATE_SCAN, params->activate->data);
 	rdmsrq(MSR_SCAN_STATUS, status.data);
 
+	if (ifsd->generation)
+		rdmsrq(MSR_LAST_SAF_WP, saf_wp);
 	trace_ifs_status(ifsd->cur_batch, start, stop, status.data);
 
 	pcpu_scan->test_details = status.data;
+	pcpu_scan->addnl_details = saf_wp;
 
 	return 0;
 }
diff --git a/drivers/platform/x86/intel/ifs/sysfs.c b/drivers/platform/x86/intel/ifs/sysfs.c
index e600e325bf0c..c71e28adf3e3 100644
--- a/drivers/platform/x86/intel/ifs/sysfs.c
+++ b/drivers/platform/x86/intel/ifs/sysfs.c
@@ -193,6 +193,29 @@ static ssize_t cpus_ran_list_show(struct device *dev, struct device_attribute *a
 }
 
 static DEVICE_ATTR_RO(cpus_ran_list);
+
+static ssize_t addnl_details_list_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct ifs_data *ifsd = ifs_get_data(dev);
+	struct ifs_test_output *pcpu_state;
+	int lcpu, len = 0;
+
+	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
+		pcpu_state = per_cpu_ptr(ifsd->result_ptr, lcpu);
+		len += sysfs_emit_at(buf, len, "%s%#llx", (len > 0) ? " " : "",
+				     pcpu_state->addnl_details);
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
+static DEVICE_ATTR_RO(addnl_details_list);
+
 /* global scan sysfs attributes */
 struct attribute *plat_ifs_attrs[] = {
 	&dev_attr_details.attr,
@@ -203,6 +226,7 @@ struct attribute *plat_ifs_attrs[] = {
 	&dev_attr_status_list.attr,
 	&dev_attr_details_list.attr,
 	&dev_attr_cpus_ran_list.attr,
+	&dev_attr_addnl_details_list.attr,
 	NULL
 };
 
-- 
2.43.0

