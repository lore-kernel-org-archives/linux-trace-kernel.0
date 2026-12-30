Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671570;
	b=S0An/TSFhMwj1N1NKu3NcbBKSCzqaZIw1fqeO3BPq/VrOua3FvyuQfKy9QknjBUDR7y4
	 rHO3IwHKRxy72jnFLgjb/HtL+WXAqShHgcOP5rETH7HbNakRj5aCclpok0ZwoVFN1kdnj
	 McFTvvM9LUzh3SUGxJOKQDe/gQqdp++TSTXMT4o7edTLIvY+oCEbG3PVKtS5F8cbMNwjQ
	 Jr0VVPlN+2Unsy9yQ/A3vZ76/uXhtJA/JVjBUEd9Z6D6iTzcZzRtBopPQ3yY7Xu8W8b9a
	 TANlVmHaUod8IxmW+7FvwoI3UfD+V//YN7fridH/Pl79mmt0VzXFkh3cp/EDf9oaTjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671570;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=CIUSOT/zdWqpbIlD3iE0I2k8PRaXLvOcb5thlpKspN4=;
	b=TDSJVfNjjVZWGoKqQjs/7ZLvbfT4cjiL1sMBMcT0akgSZHc0CIOZVsOGiDofQHt39DgW
	 ny/CRejYmgZ595gLTI0XWqz3ntLfedjHpdF0ChnFA9xvu6CjlHVuw9zTPkH/Ia/XyuzW9
	 GyTn9CnJf5cy02ZKrGMRBazHMmuKr2+uxevWs4IByTAnA7uw5a1CflhGPxELjnv2e6ld6
	 RyNfgDtgNGfrhG8pGLmC/BTmlun6+BYjvOh39ieOZLElTOzJJLR5tNOh7ICSRNgAQEsBy
	 DsfsWtvbl1SRG7mnyls1y82U0x39Pix4uvyKam0TicK1yGyTSdX0p42GQD1k+8PxXlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=p2SaCS6L;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27EC606A31F;
	Wed, 30 Dec 2026 22:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=p2SaCS6L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798671569; x=1830207569;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=CIUSOT/zdWqpbIlD3iE0I2k8PRaXLvOcb5thlpKspN4=;
  b=p2SaCS6LyQBbapt3qcS5BOLY8ZP2bYJU4GfZyG6WT0Su8VXgkV6V9hRa
   u7gi2OUWa0Ke4bli2HoF6boq32Pr+/RWntnGWr8/e5cL0a5VmzS48IJH5
   8CFBq9LtiSY8DZ5XreqkOimMCQ92mmH8TiOMq1enoQ1p4BSjGbPa/mAY2
   UDdyCpcDU9btYl+GNz6UA9mJq9oKyUywJWoSForCrHuBjcsFnPnLvKYVy
   4pW0pEF/X3xyblgVtr40YzOPzXKXFyXR/Gpklxmr6TKSIpfapBmkwEnvf
   yZ+fnduv2a9tFhWipGA+Os23X4HFhr2VBkBR7QB5V5p/rmbpqOhhl966f
   w==;
X-CSE-ConnectionGUID: 0lYaiGqzSoelan0k6GMY7w==
X-CSE-MsgGUID: XD5tvc5RT+S80AXfuvb4SQ==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38467031"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:59:29 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:26830]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.31.200:2525] with esmtp (Farcaster)
 id 7791ca3c-d39c-4f52-9f45-af88cfdd53bc; Wed, 30 Dec 2026 22:59:29 +0000 (UTC)
X-Farcaster-Flow-ID: 7791ca3c-d39c-4f52-9f45-af88cfdd53bc
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 22:59:28 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 22:59:28 +0000
From: Jay Wang <wanjay@amazon.com>
To: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
	<mhiramat@kernel.org>, <linux-trace-kernel@vger.kernel.org>
CC: Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH] ftrace: Show all saved module init functions in /proc/kallsyms
Date: Wed, 30 Dec 2026 22:59:26 +0000
Message-ID: <20261230225926.32422-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When a module is loaded while function tracing is active, ftrace saves
the names of the module's init functions so that /proc/kallsyms can
still show them after the init memory is freed.

ftrace_mod_get_kallsym() finds entry N of a module's list by skipping
entries while "symnum > 1". Index 0 and index 1 both return the first
entry, and every later index returns the entry before the one asked for.
So /proc/kallsyms shows one init function twice and never shows the last
one. With a test module that has four __init functions next to its
module_init() function:

  ffffffffc0803010 T initfns_four.isra.0	[initfns]
  ffffffffc0803010 T initfns_four.isra.0	[initfns]
  ffffffffc08030d0 T initfns_init	[initfns]
  ffffffffc0803040 T initfns_three.isra.0	[initfns]
  ffffffffc08030a0 T initfns_one.isra.0	[initfns]

initfns_two() is missing.

Skip entries while symnum is not zero.

save_ftrace_mod_rec() also increments num_funcs before it adds the entry
to the list, so a concurrent reader can ask for an entry that is counted
but not there yet and hit the WARN_ON(). With the index fixed, that would
apply to every new entry. Add the entry first and then update the count
with smp_store_release().

Fixes: 6171a0310a06 ("ftrace/kallsyms: Have /proc/kallsyms show saved mod init functions")
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 kernel/trace/ftrace.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index f0682d21c81a..3ace06cd7629 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -8285,9 +8285,13 @@ static void save_ftrace_mod_rec(struct ftrace_mod_map *mod_map,
 	mod_func->ip = rec->ip - offset;
 	mod_func->size = symsize;
 
-	mod_map->num_funcs++;
-
 	list_add_rcu(&mod_func->list, &mod_map->funcs);
+
+	/*
+	 * Count the entry only after it is on the list. The acquire in
+	 * ftrace_mod_get_kallsym() pairs with this.
+	 */
+	smp_store_release(&mod_map->num_funcs, mod_map->num_funcs + 1);
 }
 
 static struct ftrace_mod_map *
@@ -8373,18 +8377,21 @@ int ftrace_mod_get_kallsym(unsigned int symnum, unsigned long *value,
 {
 	struct ftrace_mod_map *mod_map;
 	struct ftrace_mod_func *mod_func;
+	unsigned int num_funcs;
 	int ret;
 
 	preempt_disable();
 	list_for_each_entry_rcu(mod_map, &ftrace_mod_maps, list) {
 
-		if (symnum >= mod_map->num_funcs) {
-			symnum -= mod_map->num_funcs;
+		/* The list holds at least this many entries. */
+		num_funcs = smp_load_acquire(&mod_map->num_funcs);
+		if (symnum >= num_funcs) {
+			symnum -= num_funcs;
 			continue;
 		}
 
 		list_for_each_entry_rcu(mod_func, &mod_map->funcs, list) {
-			if (symnum > 1) {
+			if (symnum) {
 				symnum--;
 				continue;
 			}

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

