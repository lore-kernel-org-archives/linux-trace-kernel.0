Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381991;
	b=RidGXYmIT6VG54709FPaysCZiBbIkMgIJkZXYNaY8NUP8XTVjT6ffk8JnERgC6HGwd80
	 bdpTcJO/yN7gIeV5RBbgfCn1fYCQbgbfVgBz1xztlA4U/B1ZjmtKohETj6hRjk5Ck9kVb
	 yLHFdZde/TXkEDbhzklniQzUmQfY723Ac9/pUB3XZAeDocX+VxZStuhY8FdN5Wi1nbr1r
	 utaJ9foXYcKdYYIw8nH3+cUZNYf5S6olN2YY9U+O3WScPvzMAKIUIcSjYNH4Nicn3Sq/D
	 vDwLaJwcd343EHZl6J9rGLVEWHRJJXbQId03rWV2JSRKq/X9MKcgpKWED1YruuGkvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381991;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ktCHnfoQ5TRnux7AROzWaNx+XHr2isqSXCQtwdey4Mo=;
	b=SO/DNlmtqC7E7r7oVx9PiRsjF4di/t44X2cR1T07An9a9i/v/0mjJ1cqmSHEJj2qc0KO
	 iie7boAd+WYw0ZBoqh4LPJKxdd+HKQFnaO+Npgz2wtac/qOusSh4Z+RL7XTo+4DE633ec
	 rdtuaEy0AWD7XAZHve33hh3IZe/t8yFtC2gY4vdVmcnPcPr7dNkQw/kpNZtlXx6oTyTqC
	 GQjKYMQmoTxiL2RZ5uknJMZCylmslk0DF+5AJ7PS+0BlmC3gG2oXDM80VJscEcZGYth8q
	 OSA8MIZPtz0RThLbEhAgRgy7pLRlxGVFXaabgeCOmWWN1Qp0dI8c4bLm4AD9wpOLZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="c/Bgkc6e";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFF9606A31D;
	Wed, 16 Dec 2026 00:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c/Bgkc6e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381991; x=1828917991;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=8FxZfjCQiLpAKhODu/cP7nbBE1VMPI5BAUjbVYUT0RI=;
  b=c/Bgkc6eOSNHjMjnPXt9uRtiytYWix+DB3blxi4MwQzyEVBeY9Xb4thN
   LiGSt/LAJeWEOM6bIgGIjW7OVvB4NMhDBUvkAlwp/vO4XVM5jKG1X+rFt
   /JRYrcimWOlwaCeFu1vfR2pIDP5MRFriR9zo1TG/G8EXaZKYxkuZ9pxFn
   AC1+hn65z6BSZ2U7Y9dco+kDQdNilftl8O8KXx3Xj1gvEKNQEmxgJtHep
   YpqV9prdvdDXiNc412QeDxuS/tIozJ9KYa7fsJvD93icDODurRbmkXmde
   dHopWmpOCo2OW5saREawDEb4YHIYdD+Ez4XJ2cSz73Cwn/HYOLv8VznAw
   A==;
X-CSE-ConnectionGUID: 7AwcN1ciSgueRCGDnYagIw==
X-CSE-MsgGUID: 2DYIqyd7TjykQysMjEhMnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1220259"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1220259"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:46:30 -0800
X-CSE-ConnectionGUID: A0ZkVbs3SZ6U9SVNiHNUIg==
X-CSE-MsgGUID: Y5yAWLLjTHy8RK6iGoI65g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084770"
Received: from jf.intel.com ([10.165.154.102])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 16:46:29 -0800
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
Subject: [PATCH v4 00/18] platform/x86/intel/ifs: Support group-based In-Field Scan and Diamond Rapids
Date: Tue, 15 Dec 2026 17:48:35 -0700
Message-ID: <20261216004853.429364-1-ehab.ababneh@intel.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Intel Xeon processors, starting with Diamond Rapids (DMR), share
one SCAN test engine between multiple CPU cores in a module (Dual-Core
Module, DCM), instead of only between the threads of a single core. All
logical processors that share an engine must start the In-Field Scan
(IFS) test at the same time. The current driver assumes the sharing
domain is cpu_smt_mask(), which does not hold on these systems. Also,
although the cores in a module are tested together, each core gets its
own result: on a DCM, one core can pass while the other fails.

This series:

 - Patch 1 removes the SBAF test, which is not planned for any CPU and
   whose test images were never published.

 - Patches 2-6 are cleanups and preparatory refactoring (comment fixes,
   clearer MSR bit names, u64 MSR bitfields, early return on image
   errors, a generic Array BIST parameter struct). Patches 2-4 have no
   functional change.

 - Patch 7 adds stop_cluster_cpuslocked(), the cluster-level counterpart
   of stop_core_cpuslocked(), so that all threads of a cluster can
   rendezvous and issue WRMSR at the same time.

 - Patches 8-10 enumerate ALL_LP_JOIN_NEEDED, select the CPUs to test
   together from topology_cluster_cpumask(), and warn when a group test
   does not pass while some of the logical processors sharing the scan
   engine (per TID_BIT_SHIFT) were not in the group.

 - Patches 11-14 record per-CPU results for group tests and expose them
   through new sysfs files (status_list, details_list, cpus_ran_list,
   addnl_details_list). Patch 11 is a preparatory patch with no
   functional change. The existing status and details files remain
   and report the result of the whole group: status is "pass" only if
   every CPU in the group passed.

 - Patch 15 removes the 256 limit on the batch file number.

 - Patch 16 adds Diamond Rapids to the CPU match table.

 - Patches 17-18 update the IFS documentation and ABI document.

Most of this series was developed by Jithu Joseph and Qiuxu Zhuo, who
have both since left Intel. I have taken over upstreaming it, so please
send questions and review comments to me. The patches keep their
original authorship and Signed-off-by tags, except patch 10, which I
rewrote for v2 (Qiuxu is credited as co-developer), and patch 11, which
is new in v4. I have added my Signed-off-by to every patch.

Thank you to Ilpo Järvinen for reviewing v2 and v3.

Changes in v4 (patch numbers are v4 numbers; v3 patches 11-17 are now
12-18, and v3 patches 14 and 15 are swapped):

From the v3 review:
- Patch 10: rename ifs_group_incomplete() to ifs_group_complete() so
  the name has no negation; put BIT(shift) in a local variable,
  nr_engine_cpus, as it is a number of CPUs.
- Patch 11 (new): move the code that sets the scan test result into a
  helper, update_test_result(), so that patch 12 shows what it adds.
- Patch 12: build on that helper; include <linux/limits.h> and
  <linux/minmax.h>.
- Patches 13, 14: sysfs_emit(buf, "none\n") instead of
  sysfs_emit(buf, "%s\n", "none"); include <linux/sysfs.h> in patch 13.
- Patch 18: replace the incorrect Date with "Dec 2026" and add
  KernelVersion.
- Series: check the headers for what each patch uses, and add the
  missing ones: <linux/topology.h> in patch 7; <linux/cpumask.h>,
  <linux/topology.h> and <linux/cpumask_types.h> in patch 9;
  <linux/cpumask.h>, <linux/percpu.h> and <linux/string.h> in patch 12;
  <linux/cpumask.h> and <linux/percpu.h> in patch 13.
- The v2 suggestion to use guard() in do_core_test() is not included,
  as it changes existing code that the series does not need to change.
  It will be sent as a separate cleanup.

Other changes:
- Rebased onto v7.4-rc7.
- Tested again on Emerald Rapids, Granite Rapids, Clearwater Forest and
  Diamond Rapids (Tested-by: Yi Lai, now also on patch 11).
- Patch 12: compare the chunk each CPU reached against the number of
  valid chunks, so that an image with no valid chunks is not reported
  as untested on every CPU (signed/unsigned comparison).
- Patch 18: document that a rejected run_test write leaves the *_list
  files unchanged.
- Swap the Diamond Rapids support patch and the batch file limit
  removal, as Diamond Rapids needs the limit removed.
- Patch 18: list Tony Luck and me as Contact for the new files, as
  Qiuxu has left Intel.
- Commit messages: describe the stop_cpus_cpuslocked() helper added in
  patch 7, describe the changes in patches 4, 9, 10, 12 and 14 more
  fully, fix the sysfs file name in patch 18, drop wording that goes
  stale in patches 1, 6 and 9, and rewrap the footnotes.

v3: https://lore.kernel.org/all/20261120175658.1147030-1-ehab.ababneh@intel.com/

Changes in v3:
- Patch 11: the status and details files now report the result of the
  whole group instead of only the CPU written to run_test: status is
  "pass" only if all CPUs in the group passed, otherwise "fail" if any
  CPU failed or "untested" if any CPU was not fully tested, and details
  are those of the first such CPU. Patches 12, 16 and 17 describe this.
- Patch 11: when a group test times out or stops making progress, a
  CPU that completed all chunks is now reported as passed instead of
  untested; details now always match the per-CPU result (Sashiko).

From the v2 review:
- Patches 8, 9, 12, 13, 14, 15: dropped the "[ Qiuxu: ... ]" notes.
  Qiuxu reworded those commit messages while carrying the patches
  internally.
- Patch 7: rewrote the first paragraph of the commit message so that it
  stands on its own and names Diamond Rapids; dropped the extra ':' in
  the stop_cluster_cpuslocked() kernel-doc.
- Patch 9: add an ifs_stop_cpus() helper that picks
  stop_cluster_cpuslocked() or stop_core_cpuslocked(); passive voice in
  the commit message; reference [2] moved to a Link: tag.
- Patch 10: use BIT(); include <linux/bits.h> and <linux/processor.h>;
  braces around the multi-line if.
- Patch 11: trailing comma in the ifs_devices[] initializer; local
  pointer and sizeof(*ptr) in the memset() loops; get_scan_status() is
  now a static function; a for_each_group_scan_status() iterator
  replaces the repeated per-CPU loops. Added my Co-developed-by.
- Patch 12: cpus_ran_list_show() returns sysfs_emit() directly.
- Patches 15, 16, 17: wrap documentation and ABI text to 80 columns.

v2: https://lore.kernel.org/all/20261118193259.519568-1-ehab.ababneh@intel.com/

Changes in v2:
- Rebased onto v7.4-rc1.
- Tested on Emerald Rapids, Granite Rapids, Clearwater Forest and
  Diamond Rapids (Tested-by: Yi Lai on all patches).
- Patch 9: build the CPU group mask only after the CPU online and image
  loaded checks pass, so a rejected run_test write no longer changes
  the group reported by the *_list files (Sashiko).
- Patch 10: reworked, with a new title (was "Validate TID_BIT_SHIFT
  matches topology_cluster_cpumask()"). The check at driver init is
  gone: it failed driver load on Sapphire Rapids and Emerald Rapids,
  which don't enumerate TID_BIT_SHIFT, when a CPU in the group was
  offline, and on parts that expose only one core per module. Now
  TID_BIT_SHIFT is read at init and, if a test does not pass, the
  driver warns when not all logical processors in the TID_BIT_SHIFT
  range were in the group. The test always runs (Sashiko, suggested by
  Tony Luck). Author changed to me, with Qiuxu as Co-developed-by.
- Patch 11:
  - clear the per-CPU results of the group at the start of each test,
    and clear them in ifs_init() before the devices are registered
    (Sashiko);
  - restart an interrupted test from the lowest chunk reached by any
    CPU in the group (Sashiko);
  - don't overwrite error codes reported by the hardware with the
    driver's timeout or partial-completion code; report a CPU that
    stopped early without an error code as partially completed
    (Sashiko);
  - the patch 10 warning checks the results of all CPUs in the group;
  - commit message: explain that cores in a group can report
    different results.
- Patches 12, 13: read the CPU group mask only once in the *_list show
  functions (Sashiko).
- Patch 16: fix typos; say "group" instead of "core"; use the real
  attribute name addnl_details in the commit message; describe what
  happens with offline CPUs instead of requiring all CPUs in a group
  to be online (Sashiko).

v1: https://lore.kernel.org/all/20261026183820.129459-1-ehab.ababneh@intel.com/

Ehab Ababneh (2):
  platform/x86/intel/ifs: Warn if a group test fails with CPUs missing
  platform/x86/intel/ifs: Move setting the scan test result into a
    helper

Jithu Joseph (7):
  platform/x86/intel/ifs: Refactor Array BIST function interface
  platform/x86/intel/ifs: Enumerate the bit to determine if CPUs need to
    join for IFS tests
  platform/x86/intel/ifs: Select CPUs from topology_cluster_cpumask()
    for simultaneous IFS tests
  platform/x86/intel/ifs: Track and report scan results on a per-CPU
    basis
  platform/x86/intel/ifs: Add new sysfs interfaces {status, details,
    cpus_ran}_list
  platform/x86/intel/ifs: Add additional details sysfs interface
  platform/x86/intel/ifs: Add Intel Diamond Rapids server support

Qiuxu Zhuo (8):
  platform/x86/intel/ifs: Revert SBAF feature
  platform/x86/intel/ifs: Fix IFS sysfs interfaces in the comments
  platform/x86/intel/ifs: Clarify In-Field Scan MSR bit macro
    definitions
  platform/x86/intel/ifs: Use u64 to define the bits of IFS MSR
    registers
  platform/x86/intel/ifs: Early return on the IFS image hash/chunk error
  stop_machine: Add stop_cluster_cpuslocked() for per-cluster operations
  platform/x86/intel/ifs: Update IFS documentation
  Documentation/ABI: Update IFS ABI doc

Tony Luck (1):
  platform/x86/intel/ifs: Remove limit on number of batch files

 .../ABI/testing/sysfs-platform-intel-ifs      |  56 +-
 arch/x86/include/asm/msr-index.h              |  17 +-
 drivers/platform/x86/intel/ifs/core.c         |  65 ++-
 drivers/platform/x86/intel/ifs/ifs.h          | 237 ++++-----
 drivers/platform/x86/intel/ifs/load.c         |  52 +-
 drivers/platform/x86/intel/ifs/runtest.c      | 486 ++++++++----------
 drivers/platform/x86/intel/ifs/sysfs.c        | 110 +++-
 include/linux/stop_machine.h                  |  15 +
 include/trace/events/intel_ifs.h              |  27 -
 kernel/stop_machine.c                         |  36 +-
 tools/arch/x86/include/asm/msr-index.h        |  14 +-
 11 files changed, 584 insertions(+), 531 deletions(-)


base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.43.0

