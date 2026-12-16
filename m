Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381993;
	b=aBxgyOwZLF9bmXBJhLo3me1ctEr+bcINtVU0JVrZSx3h9GcaEhX33Lq+17GSjE/nJxsE
	 tXTCTlJ0MivPb9gWRx/J/VFc1jkPUzr4XjyEIN0w989l/tzAlC2uvTicK8dFiMZ/NBn9E
	 Pb4Eajtp5MGfKJkeXmvKcye1GtBkKeQh8LApY58zzPXwN/zuqpZE83VSMnK8jy0L0mTsX
	 VyAktK4hZAvWGnRmo0xEIgUaG7hNAoNWLOGm7Ojjgg/ffdt+np22UQ0Jy/utukxvlwANv
	 DUsKwGQF/KcoRAtuL5u2vR6ZWyLfL3BY558JHRdMKCn2blrpFeew/kBfapRsrbVrpfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381993;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UGz0+OxKFXCTrpgT4Q0EN0kS/WPV1/SQ4+mhVCV3518=;
	b=gG/7VmBwZOwRQw5msSmK8/wA+qdNsHh0t20yLk4ri2fjfMR2aIMdqVbLjgatMvr8lvDk
	 YcmmV96cHHYsgo9GqXRoUpqZiUCNtSCuxFuwxwGHYwUNzEWA0dy2gHaaghsl36d/lCXIj
	 yGiI/p/8/AwLhGF/oeKF7Tlekdsv0NXTlC4tfp6uniFGVm200JcaV9hn1ldDtyyM7K7i4
	 00Qhuor5pUvh3g+NyZcQe6wSvPWmqzYF0Ba8JhtleQ2AxMZ5rBBKz45T7jBFRYtM6UzOH
	 wcTwq/3dz07P+EjFi1se6/H5t2RI4YJVmUqeGkC5RQ9cipH1eGHhBSFyiHlD4MyoCAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KjYcDKYl;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7A0606A68B;
	Wed, 16 Dec 2026 00:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B7A0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KjYcDKYl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381994; x=1828917994;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0j0N6E+CELnzwxEvqt/Wbo3CpBmZRy4PgZ5aRWSOIC0=;
  b=KjYcDKYlEIRaHg3oFCpY3AqrIaoTfBl0mmEChtAmZ1qv+henxNnCXu3V
   yugWmVo5qMUUENLxxVuZAjjDHgEQdFL+D7ellYejsEqa+6hjsxOrsb1wn
   83lQV+GS2FT/prNDaTgYTsqt8rby5ipfaCc0KC97bjA/idPc7/zKlBfnx
   NGpT+0806S0AsPNsOTDFRZm1eoESxwuulyFDAsn/zfWksiiPuQ2v9bvk4
   /1WYC/S0DKY3GAgvCPAk5d1NevhPMQaiUegGof7KQe45t+sWQX/DnNwCz
   Mp/bnSWSN6oScEymOw1N1+F2IvPfkMFEKABTdyOGpW4eSytL//qjw7ZWs
   A==;
X-CSE-ConnectionGUID: wRX1MlqxQDWQVbudFMh5vg==
X-CSE-MsgGUID: alXqRb7pRiSidk2/JsJREg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1220316"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1220316"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:46:32 -0800
X-CSE-ConnectionGUID: NME4j7dSRjmQy44TksCAAg==
X-CSE-MsgGUID: iw+z1XQFT7eWiMShdVrHAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084795"
Received: from jf.intel.com ([10.165.154.102])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 16:46:32 -0800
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
Subject: [PATCH v4 06/18] platform/x86/intel/ifs: Refactor Array BIST function interface
Date: Tue, 15 Dec 2026 17:48:41 -0700
Message-ID: <20261216004853.429364-7-ehab.ababneh@intel.com>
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

Refactor the Array BIST test to use a more generic structure
(run_array_params) when passing parameters to the function run on the
CPUs being tested.

This prepares for running the Array BIST test on a group of CPUs that
share a test engine, where the test function also needs the IFS device
data.

Signed-off-by: Jithu Joseph <jithu.joseph@intel.com>
Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
Tested-by: Yi Lai <yi1.lai@intel.com>
---
 drivers/platform/x86/intel/ifs/runtest.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/intel/ifs/runtest.c b/drivers/platform/x86/intel/ifs/runtest.c
index 96b538c665f4..c6a4d6dcccf1 100644
--- a/drivers/platform/x86/intel/ifs/runtest.c
+++ b/drivers/platform/x86/intel/ifs/runtest.c
@@ -30,6 +30,11 @@ struct run_params {
 	union ifs_status status;
 };
 
+struct run_array_params {
+	struct ifs_data *ifsd;
+	union ifs_array *command;
+};
+
 /*
  * Number of TSC cycles that a logical CPU will wait for the other
  * logical CPU on the core in the WRMSR(ACTIVATE_SCAN).
@@ -302,10 +307,12 @@ static void ifs_test_core(int cpu, struct device *dev)
 
 static int do_array_test(void *data)
 {
-	union ifs_array *command = data;
+	struct run_array_params *params = data;
 	int cpu = smp_processor_id();
+	union ifs_array *command;
 	int first;
 
+	command = params->command;
 	wait_for_sibling_cpu(&array_cpus_in, NSEC_PER_SEC);
 
 	/*
@@ -324,12 +331,14 @@ static int do_array_test(void *data)
 
 static void ifs_array_test_core(int cpu, struct device *dev)
 {
+	struct run_array_params params;
 	union ifs_array command = {};
 	bool timed_out = false;
 	struct ifs_data *ifsd;
 	unsigned long timeout;
 
 	ifsd = ifs_get_data(dev);
+	params.ifsd = ifsd;
 
 	command.array_bitmask = ~0U;
 	timeout = jiffies + HZ / 2;
@@ -340,7 +349,8 @@ static void ifs_array_test_core(int cpu, struct device *dev)
 			break;
 		}
 		atomic_set(&array_cpus_in, 0);
-		stop_core_cpuslocked(cpu, do_array_test, &command);
+		params.command = &command;
+		stop_core_cpuslocked(cpu, do_array_test, &params);
 
 		if (command.ctrl_result)
 			break;
-- 
2.43.0

