Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381995;
	b=ZiuCa2Wf75W1X3p+VbsaODxAxswNXqeIgO9U9UgoIcCD1cbTS0mBov61O40T5wAzUOMc
	 OkRdzWOZB3f//WF0lPl72mOipi+u7TBf2YLtc+uXdtdvfFih/vf1oklwSxk8WTXilpur9
	 pilT3NQ1R0OToxFArYX+HzlQW6uIb00FUlVpBNVWao2p1Tf5J1Qefnv7mvaKyLCgf7vyh
	 YrQTxks1rqjr8BAktO2oyRzPYWxlvs3Rz+mC4slhPifCGkXiy9adLhFQYmfSiRs/8YYLz
	 oOrOiqoxsTdj9p2tt4hQT35/czzpPuxoW3LxcQI2LQPwZjcn7NEOJqELzfPiQrPG+wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381995;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zrO7cnKQhIA+F5I3eyLV+NcdNNM+CX/oKi0DrFcCRL4=;
	b=c8yv+YLgOz2i0phofh2XUXDLAgS63cym36RYzZxgvNDNpZGRQzk8N/8Dc3WX70a1c8Gh
	 7jxhfSr3hq1a+/2hWxgICyyFcoosS3khL9mG3WPeMj0nxW41nln37jII/ls9fBKn5HMPw
	 1AUKpYSyNP+NH7WIrd2Gz/VyjH0aJ0p6qVccPtDKofM8DppF6WKwtma2F5PaTkDrhl4Wo
	 5qAWYGdJgQke44DWAU8iOO63b0bK+k/dwyAepCBQn8tuoDKcIZRdeQNFQJFJG5gQu1aCU
	 yc9rarBQ6miuW4PU5oHHmT+vdPJ9gfFy7rzJNEY0J8lWQzHwHXxvKsS8QJ7AIi8nXzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C2M9l+kF;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B62E606A6BD;
	Wed, 16 Dec 2026 00:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B62E606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C2M9l+kF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381995; x=1828917995;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eY57cem4dXOjFtHEONgNY8ud4HGiDsasZxODT84FP38=;
  b=C2M9l+kFa2el7zIXrAV7De66fJVy21dmPa5mr/gNHIrF0W4MMAFPBQ7w
   /mTCxHW2IIZEfWZFLWNPEnCmYvrVTdGfPcXBZJU0ptk+HY+hacBKMK63v
   zTnzu+dHPofhMRqKz3ilJ6U1CGFlIj7uJAnzBI61BeStseEPFcERf/ZCV
   e3j5tBj9Q25xmKXd0i4CzRvUacDTsVLKpooDlPgylePCO+uSy9G/EyCot
   X7BB/v8FVLcTATh5dQ3NjBYiUuindBbjMKqtwr7lBU3wWG+MWMnfC8wdN
   3+wovPrhuoIt62BMjow9CxpMWhmVeR3cxoN/qpUgV+eSrbLGUpMGpF9tF
   w==;
X-CSE-ConnectionGUID: Rx9tkopuSA6KHnribhQo1A==
X-CSE-MsgGUID: Z0p36+iFTveIXsrkBXWz9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1220362"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1220362"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:46:34 -0800
X-CSE-ConnectionGUID: UWzBXsStQbivA5h9vyxe+w==
X-CSE-MsgGUID: ksG6pkr+TJCAiLjjQl2OPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084817"
Received: from jf.intel.com ([10.165.154.102])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 16:46:34 -0800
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
Subject: [PATCH v4 11/18] platform/x86/intel/ifs: Move setting the scan test result into a helper
Date: Tue, 15 Dec 2026 17:48:46 -0700
Message-ID: <20261216004853.429364-12-ehab.ababneh@intel.com>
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

Move the code that sets the scan test result at the end of
ifs_test_core() into a new helper, update_test_result().

A following patch records the scan results of every CPU in the test
group, and this helper is where it sets the result of each of them.

No functional change intended.

Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
Tested-by: Yi Lai <yi1.lai@intel.com>
---
 drivers/platform/x86/intel/ifs/runtest.c | 31 +++++++++++++++---------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/platform/x86/intel/ifs/runtest.c b/drivers/platform/x86/intel/ifs/runtest.c
index d06b8678ea94..14e7f3838525 100644
--- a/drivers/platform/x86/intel/ifs/runtest.c
+++ b/drivers/platform/x86/intel/ifs/runtest.c
@@ -234,6 +234,24 @@ static int doscan(void *data)
 	return 0;
 }
 
+/* Set the result of the test from the scan status of @cpu */
+static void update_test_result(struct device *dev, int cpu, union ifs_status status)
+{
+	struct ifs_data *ifsd = ifs_get_data(dev);
+
+	ifsd->scan_details = status.data;
+
+	if (status.signature_error) {
+		ifsd->status = SCAN_TEST_FAIL;
+		message_fail(dev, cpu, status);
+	} else if (status.control_error || status.error_code) {
+		ifsd->status = SCAN_NOT_TESTED;
+		message_not_tested(dev, cpu, status);
+	} else {
+		ifsd->status = SCAN_TEST_PASS;
+	}
+}
+
 /*
  * Use stop_core_cpuslocked() to synchronize writing to MSR_ACTIVATE_SCAN
  * on all threads of the core to be tested. Loop if necessary to complete
@@ -306,18 +324,7 @@ static void ifs_test_core(int cpu, struct device *dev)
 		}
 	}
 
-	/* Update status for this core */
-	ifsd->scan_details = status.data;
-
-	if (status.signature_error) {
-		ifsd->status = SCAN_TEST_FAIL;
-		message_fail(dev, cpu, status);
-	} else if (status.control_error || status.error_code) {
-		ifsd->status = SCAN_NOT_TESTED;
-		message_not_tested(dev, cpu, status);
-	} else {
-		ifsd->status = SCAN_TEST_PASS;
-	}
+	update_test_result(dev, cpu, status);
 }
 
 static int do_array_test(void *data)
-- 
2.43.0

