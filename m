Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537046;
	b=gIGB83sg/y1RnXl4uA+3hVtKBfheL1bNHfCb2Le3XZEc6HwlOH63s8JGHHb/7/jllz8r
	 YUIBTmHuqxOXtgBIbpviHun/80ZjWsB57thAUHDGppRb6FTkEHv5/PmrmrGCSTRFC5UI/
	 D0VgNGj9eKdskPG83nB76L3e1pQ37SOIXuBLrgs/qKVOK4oj+9BgqZ5MYOZa3CzGug34f
	 vTHuTtLIciMwT3usqCXiobk8quM+SUD+CkXKrNwpBqvwyryB7o9DEVokndM02KwUhmbEL
	 lLJZFAmbInY2vuQ8nvJ8yJLKg7FwSkgoLU9KO3Df/TONx/4o6/jOg5vfSq/fmWMNuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537046;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=09PnN/CKKbjJzyLvAzMTomWI+QdIFCGTMva3i2/24iE=;
	b=JhGiSf7g2Gw6lwZlikYPAx9dYWqLIXt+VN9tt+MFqkKxmW7aEsj/OUnHRrboUN9IlOVg
	 dECv2ZVfxo5tWikRmqX7bcGcHg9X3Kgi7a/WQiwbpD1sumlDgXS4Z2CH6i/ywUSeF5wd6
	 2Tt40N2NvyGtz8hZEzpPR8k5kgKRg/dDQkWHs7X7GWZjQu6R2yKiKynIoaDFvYe9bAIH5
	 /GPAwra3bMuXNBaX79fP1LDi1k53m+zo4PHpvDMmpXRjEMZpsHGQHdiDfVmwPBlBwGzKL
	 dVx59KaMGlWW1528WW+K8cEJute/Yp5L7OhL5GtLcCAyU8kHdrCuSsg4SFPQX7vTDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=bY95uD1l;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DF5606A31D;
	Thu, 17 Dec 2026 19:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=bY95uD1l
Received: from omf13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EF020120413;
	Thu, 17 Dec 2026 19:50:43 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf13.hostedemail.com (Postfix) with ESMTPA id 16A3620012;
	Thu, 17 Dec 2026 19:50:41 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:50:40 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>
Cc: Tom Zanussi <zanussi@kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [PATCH] tracing: Disable named histogram triggers
Message-ID: <20261217145040.3dcae96a@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 16A3620012
X-Stat-Signature: ct4331ohpec4wf1fyct7kbezd9b14x5q
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+zyA3pN3j2QYj0gHoNOZgafopAHZZMmL4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=09PnN/CKKbjJzyLvAzMTomWI+QdIFCGTMva3i2/24iE=; b=bY95uD1lsJ8mbKf+3Q08dHcpAWkeECiUkaaukJ+kSQKunGaOBbi4E/kPUkuf6eo/yrXRbSF6t1MPRUQXmFXXN58liwh/PFZ9HPonzxM0YPlmmg1NWd8PcOWxIGQzNeu1g0jJmzoizacWLMxJxFbqBSfmF96ABbZ6+kJ+iB3jREY=
X-HE-Tag: 1797537041-995890
X-HE-Meta: U2FsdGVkX18JquHax0l4TZYh5Ye9xqITP99fwRyOMfeiIBL/T1udwPtMEidTJZ99a23EVO3c5EiJQPMi+hk/vrQrNQFolHq40yvNRCTx7pihU7vMs7NxnKX1+j/Nzer/LEURwRar+iuy/nsaQbROfq7U+el4+yK5lkz7euKXNhnMVGpv4+CbAG7xhMrdgXrtRfuvmUMnZuihoEgAGviM+6oh0rBkUXQDMUHTV82D6aOZBaryz/CncV4Emnvy6023X/jm6+Ssotk6Nc2vGZx/kCGuGLTmFiaxvIXBqcOdSHX7qHP8h7x/d4OXrF3wQQ0L2kI1WGwdt5snrjBn4jzjlPGBzqQd93Nhtvw3whTCBB8dd58z0TFtKwutYCTFamMYnsx5bkjymt4uH+WGR9hLCzOeSgKGXopePMNWixV6MW9vk2iJR2lpJHpqTJX2bt0RnW3Br3ywj3ueT03XMRycwc2L4t47e2cAK/EJwRSaJExjZ+JhnbfMIjgAU34/XlfCnTAaJ4Q18nnEMr1lg8qc6A==

From: Steven Rostedt <rostedt@goodmis.org>

Named histogram triggers were added back in 2016 to allow histogram data
to be shared between events. Since then, most people either use synthetic
events or eBPF for such information and I am unaware of any users of named
histogram triggers. This adds quite a bit of complexity to the code for
very little to no benefit.

Make named histograms unsupported (returns -EOPNOTSUPP when used) and see
who complains. If it's only test suites and nor real user, then we can go
ahead and remove them completely.

Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
Changes since v1: https://patch.msgid.link/20261217140111.1bd9532f@gandalf.local.home

- Remove typo ":" in middle of word in documentation (Sashiko)

- Remove more references of named histograms from README file (Sashiko)

- Remove mention of named histogram in boottime-trace.rst (Sashiko)

- Remove named histogram logic from trace_boot.c (Sashiko)

- Remove unreachable code when "name=" option is used (Sashiko)

- Remove named histogram logic from bconf2ftrace.sh (Sashiko)

 Documentation/trace/boottime-trace.rst        |   3 -
 Documentation/trace/histogram.rst             | 273 +-----------------
 kernel/trace/trace.c                          |   8 +-
 kernel/trace/trace_boot.c                     |   5 -
 kernel/trace/trace_events_hist.c              |  10 +-
 tools/bootconfig/scripts/bconf2ftrace.sh      |   3 -
 .../test.d/trigger/trigger-multihist.tc       |  17 --
 7 files changed, 13 insertions(+), 306 deletions(-)

diff --git a/Documentation/trace/boottime-trace.rst b/Documentation/trace/boottime-trace.rst
index 68fd6152cd0f..b366559bb1db 100644
--- a/Documentation/trace/boottime-trace.rst
+++ b/Documentation/trace/boottime-trace.rst
@@ -159,9 +159,6 @@ ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]sort = SORT1[, SORT2[...]]
 ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]size = NR_ENTRIES
   Set histogram size (number of entries).
 
-ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]name = NAME
-  Set histogram name.
-
 ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]var.VARIABLE = EXPR
   Define a new VARIABLE by EXPR expression.
 
diff --git a/Documentation/trace/histogram.rst b/Documentation/trace/histogram.rst
index 97b67f05f5ea..3fcf8706d49b 100644
--- a/Documentation/trace/histogram.rst
+++ b/Documentation/trace/histogram.rst
@@ -25,7 +25,7 @@ Documentation written by Tom Zanussi
 
         hist:keys=<field1[,field2,...]>[:values=<field1[,field2,...]>]
           [:sort=<field1[,field2,...]>][:size=#entries][:pause][:continue]
-          [:clear][:name=histname1][:nohitcount][:<handler>.<action>] [if <filter>]
+          [:clear][:nohitcount][:<handler>.<action>] [if <filter>]
 
   When a matching event is hit, an entry is added to a hash table
   using the key(s) and value(s) named.  Keys and values correspond to
@@ -47,28 +47,17 @@ Documentation written by Tom Zanussi
   specified by the 'sort' keyword.  If more than one field is
   specified, the result will be a 'sort within a sort': the first key
   is taken to be the primary sort key and the second the secondary
-  key.  If a hist trigger is given a name using the 'name' parameter,
-  its histogram data will be shared with other triggers of the same
-  name, and trigger hits will update this common data.  Only triggers
-  with 'compatible' fields can be combined in this way; triggers are
-  'compatible' if the fields named in the trigger share the same
-  number and type of fields and those fields also have the same names.
-  Note that any two events always share the compatible 'hitcount' and
-  'common_stacktrace' fields and can therefore be combined using those
-  fields, however pointless that may be.
+  key.
 
   'hist' triggers add a 'hist' file to each event's subdirectory.
   Reading the 'hist' file for the event will dump the hash table in
   its entirety to stdout.  If there are multiple hist triggers
   attached to an event, there will be a table for each trigger in the
-  output.  The table displayed for a named trigger will be the same as
-  any other instance having the same name. Each printed hash table
-  entry is a simple list of the keys and values comprising the entry;
-  keys are printed first and are delineated by curly braces, and are
-  followed by the set of value fields for the entry.  By default,
-  numeric fields are displayed as base-10 integers.  This can be
-  modified by appending any of the following modifiers to the field
-  name:
+  output.  Each printed hash table entry is a simple list of the keys and
+  values comprising the entry; keys are printed first and are delineated by
+  curly braces, and are followed by the set of value fields for the entry.
+  By default, numeric fields are displayed as base-10 integers.  This can be
+  modified by appending any of the following modifiers to the field name:
 
 	=============  =================================================
         .hex           display a number as a hex value
@@ -1360,254 +1349,6 @@ Documentation written by Tom Zanussi
         Entries: 0
         Dropped: 0
 
-  Named triggers can be used to have triggers share a common set of
-  histogram data.  This capability is mostly useful for combining the
-  output of events generated by tracepoints contained inside inline
-  functions, but names can be used in a hist trigger on any event.
-  For example, these two triggers when hit will update the same 'len'
-  field in the shared 'foo' histogram data::
-
-    # echo 'hist:name=foo:keys=skbaddr.hex:vals=len' > \
-           /sys/kernel/tracing/events/net/netif_receive_skb/trigger
-    # echo 'hist:name=foo:keys=skbaddr.hex:vals=len' > \
-           /sys/kernel/tracing/events/net/netif_rx/trigger
-
-  You can see that they're updating common histogram data by reading
-  each event's hist files at the same time::
-
-    # cat /sys/kernel/tracing/events/net/netif_receive_skb/hist;
-      cat /sys/kernel/tracing/events/net/netif_rx/hist
-
-    # event histogram
-    #
-    # trigger info: hist:name=foo:keys=skbaddr.hex:vals=hitcount,len:sort=hitcount:size=2048 [active]
-    #
-
-    { skbaddr: ffff88000ad53500 } hitcount:          1  len:         46
-    { skbaddr: ffff8800af5a1500 } hitcount:          1  len:         76
-    { skbaddr: ffff8800d62a1900 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d2bccb00 } hitcount:          1  len:        468
-    { skbaddr: ffff8800d3c69900 } hitcount:          1  len:         46
-    { skbaddr: ffff88009ff09100 } hitcount:          1  len:         52
-    { skbaddr: ffff88010f13ab00 } hitcount:          1  len:        168
-    { skbaddr: ffff88006a54f400 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d2bcc500 } hitcount:          1  len:        260
-    { skbaddr: ffff880064505000 } hitcount:          1  len:         46
-    { skbaddr: ffff8800baf24e00 } hitcount:          1  len:         32
-    { skbaddr: ffff88009fe0ad00 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d3edff00 } hitcount:          1  len:         44
-    { skbaddr: ffff88009fe0b400 } hitcount:          1  len:        168
-    { skbaddr: ffff8800a1c55a00 } hitcount:          1  len:         40
-    { skbaddr: ffff8800d2bcd100 } hitcount:          1  len:         40
-    { skbaddr: ffff880064505f00 } hitcount:          1  len:        174
-    { skbaddr: ffff8800a8bff200 } hitcount:          1  len:        160
-    { skbaddr: ffff880044e3cc00 } hitcount:          1  len:         76
-    { skbaddr: ffff8800a8bfe700 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d2bcdc00 } hitcount:          1  len:         32
-    { skbaddr: ffff8800a1f64800 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d2bcde00 } hitcount:          1  len:        988
-    { skbaddr: ffff88006a5dea00 } hitcount:          1  len:         46
-    { skbaddr: ffff88002e37a200 } hitcount:          1  len:         44
-    { skbaddr: ffff8800a1f32c00 } hitcount:          2  len:        676
-    { skbaddr: ffff88000ad52600 } hitcount:          2  len:        107
-    { skbaddr: ffff8800a1f91e00 } hitcount:          2  len:         92
-    { skbaddr: ffff8800af5a0200 } hitcount:          2  len:        142
-    { skbaddr: ffff8800d2bcc600 } hitcount:          2  len:        220
-    { skbaddr: ffff8800ba36f500 } hitcount:          2  len:         92
-    { skbaddr: ffff8800d021f800 } hitcount:          2  len:         92
-    { skbaddr: ffff8800a1f33600 } hitcount:          2  len:        675
-    { skbaddr: ffff8800a8bfff00 } hitcount:          3  len:        138
-    { skbaddr: ffff8800d62a1300 } hitcount:          3  len:        138
-    { skbaddr: ffff88002e37a100 } hitcount:          4  len:        184
-    { skbaddr: ffff880064504400 } hitcount:          4  len:        184
-    { skbaddr: ffff8800a8bfec00 } hitcount:          4  len:        184
-    { skbaddr: ffff88000ad53700 } hitcount:          5  len:        230
-    { skbaddr: ffff8800d2bcdb00 } hitcount:          5  len:        196
-    { skbaddr: ffff8800a1f90000 } hitcount:          6  len:        276
-    { skbaddr: ffff88006a54f900 } hitcount:          6  len:        276
-
-    Totals:
-        Hits: 81
-        Entries: 42
-        Dropped: 0
-    # event histogram
-    #
-    # trigger info: hist:name=foo:keys=skbaddr.hex:vals=hitcount,len:sort=hitcount:size=2048 [active]
-    #
-
-    { skbaddr: ffff88000ad53500 } hitcount:          1  len:         46
-    { skbaddr: ffff8800af5a1500 } hitcount:          1  len:         76
-    { skbaddr: ffff8800d62a1900 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d2bccb00 } hitcount:          1  len:        468
-    { skbaddr: ffff8800d3c69900 } hitcount:          1  len:         46
-    { skbaddr: ffff88009ff09100 } hitcount:          1  len:         52
-    { skbaddr: ffff88010f13ab00 } hitcount:          1  len:        168
-    { skbaddr: ffff88006a54f400 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d2bcc500 } hitcount:          1  len:        260
-    { skbaddr: ffff880064505000 } hitcount:          1  len:         46
-    { skbaddr: ffff8800baf24e00 } hitcount:          1  len:         32
-    { skbaddr: ffff88009fe0ad00 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d3edff00 } hitcount:          1  len:         44
-    { skbaddr: ffff88009fe0b400 } hitcount:          1  len:        168
-    { skbaddr: ffff8800a1c55a00 } hitcount:          1  len:         40
-    { skbaddr: ffff8800d2bcd100 } hitcount:          1  len:         40
-    { skbaddr: ffff880064505f00 } hitcount:          1  len:        174
-    { skbaddr: ffff8800a8bff200 } hitcount:          1  len:        160
-    { skbaddr: ffff880044e3cc00 } hitcount:          1  len:         76
-    { skbaddr: ffff8800a8bfe700 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d2bcdc00 } hitcount:          1  len:         32
-    { skbaddr: ffff8800a1f64800 } hitcount:          1  len:         46
-    { skbaddr: ffff8800d2bcde00 } hitcount:          1  len:        988
-    { skbaddr: ffff88006a5dea00 } hitcount:          1  len:         46
-    { skbaddr: ffff88002e37a200 } hitcount:          1  len:         44
-    { skbaddr: ffff8800a1f32c00 } hitcount:          2  len:        676
-    { skbaddr: ffff88000ad52600 } hitcount:          2  len:        107
-    { skbaddr: ffff8800a1f91e00 } hitcount:          2  len:         92
-    { skbaddr: ffff8800af5a0200 } hitcount:          2  len:        142
-    { skbaddr: ffff8800d2bcc600 } hitcount:          2  len:        220
-    { skbaddr: ffff8800ba36f500 } hitcount:          2  len:         92
-    { skbaddr: ffff8800d021f800 } hitcount:          2  len:         92
-    { skbaddr: ffff8800a1f33600 } hitcount:          2  len:        675
-    { skbaddr: ffff8800a8bfff00 } hitcount:          3  len:        138
-    { skbaddr: ffff8800d62a1300 } hitcount:          3  len:        138
-    { skbaddr: ffff88002e37a100 } hitcount:          4  len:        184
-    { skbaddr: ffff880064504400 } hitcount:          4  len:        184
-    { skbaddr: ffff8800a8bfec00 } hitcount:          4  len:        184
-    { skbaddr: ffff88000ad53700 } hitcount:          5  len:        230
-    { skbaddr: ffff8800d2bcdb00 } hitcount:          5  len:        196
-    { skbaddr: ffff8800a1f90000 } hitcount:          6  len:        276
-    { skbaddr: ffff88006a54f900 } hitcount:          6  len:        276
-
-    Totals:
-        Hits: 81
-        Entries: 42
-        Dropped: 0
-
-  And here's an example that shows how to combine histogram data from
-  any two events even if they don't share any 'compatible' fields
-  other than 'hitcount' and 'common_stacktrace'.  These commands create a
-  couple of triggers named 'bar' using those fields::
-
-    # echo 'hist:name=bar:key=common_stacktrace:val=hitcount' > \
-           /sys/kernel/tracing/events/sched/sched_process_fork/trigger
-    # echo 'hist:name=bar:key=common_stacktrace:val=hitcount' > \
-          /sys/kernel/tracing/events/net/netif_rx/trigger
-
-  And displaying the output of either shows some interesting if
-  somewhat confusing output::
-
-    # cat /sys/kernel/tracing/events/sched/sched_process_fork/hist
-    # cat /sys/kernel/tracing/events/net/netif_rx/hist
-
-    # event histogram
-    #
-    # trigger info: hist:name=bar:keys=common_stacktrace:vals=hitcount:sort=hitcount:size=2048 [active]
-    #
-
-    { common_stacktrace:
-             kernel_clone+0x18e/0x330
-             kernel_thread+0x29/0x30
-             kthreadd+0x154/0x1b0
-             ret_from_fork+0x3f/0x70
-    } hitcount:          1
-    { common_stacktrace:
-             netif_rx_internal+0xb2/0xd0
-             netif_rx_ni+0x20/0x70
-             dev_loopback_xmit+0xaa/0xd0
-             ip_mc_output+0x126/0x240
-             ip_local_out_sk+0x31/0x40
-             igmp_send_report+0x1e9/0x230
-             igmp_timer_expire+0xe9/0x120
-             call_timer_fn+0x39/0xf0
-             run_timer_softirq+0x1e1/0x290
-             __do_softirq+0xfd/0x290
-             irq_exit+0x98/0xb0
-             smp_apic_timer_interrupt+0x4a/0x60
-             apic_timer_interrupt+0x6d/0x80
-             cpuidle_enter+0x17/0x20
-             call_cpuidle+0x3b/0x60
-             cpu_startup_entry+0x22d/0x310
-    } hitcount:          1
-    { common_stacktrace:
-             netif_rx_internal+0xb2/0xd0
-             netif_rx_ni+0x20/0x70
-             dev_loopback_xmit+0xaa/0xd0
-             ip_mc_output+0x17f/0x240
-             ip_local_out_sk+0x31/0x40
-             ip_send_skb+0x1a/0x50
-             udp_send_skb+0x13e/0x270
-             udp_sendmsg+0x2bf/0x980
-             inet_sendmsg+0x67/0xa0
-             sock_sendmsg+0x38/0x50
-             SYSC_sendto+0xef/0x170
-             SyS_sendto+0xe/0x10
-             entry_SYSCALL_64_fastpath+0x12/0x6a
-    } hitcount:          2
-    { common_stacktrace:
-             netif_rx_internal+0xb2/0xd0
-             netif_rx+0x1c/0x60
-             loopback_xmit+0x6c/0xb0
-             dev_hard_start_xmit+0x219/0x3a0
-             __dev_queue_xmit+0x415/0x4f0
-             dev_queue_xmit_sk+0x13/0x20
-             ip_finish_output2+0x237/0x340
-             ip_finish_output+0x113/0x1d0
-             ip_output+0x66/0xc0
-             ip_local_out_sk+0x31/0x40
-             ip_send_skb+0x1a/0x50
-             udp_send_skb+0x16d/0x270
-             udp_sendmsg+0x2bf/0x980
-             inet_sendmsg+0x67/0xa0
-             sock_sendmsg+0x38/0x50
-             ___sys_sendmsg+0x14e/0x270
-    } hitcount:         76
-    { common_stacktrace:
-             netif_rx_internal+0xb2/0xd0
-             netif_rx+0x1c/0x60
-             loopback_xmit+0x6c/0xb0
-             dev_hard_start_xmit+0x219/0x3a0
-             __dev_queue_xmit+0x415/0x4f0
-             dev_queue_xmit_sk+0x13/0x20
-             ip_finish_output2+0x237/0x340
-             ip_finish_output+0x113/0x1d0
-             ip_output+0x66/0xc0
-             ip_local_out_sk+0x31/0x40
-             ip_send_skb+0x1a/0x50
-             udp_send_skb+0x16d/0x270
-             udp_sendmsg+0x2bf/0x980
-             inet_sendmsg+0x67/0xa0
-             sock_sendmsg+0x38/0x50
-             ___sys_sendmsg+0x269/0x270
-    } hitcount:         77
-    { common_stacktrace:
-             netif_rx_internal+0xb2/0xd0
-             netif_rx+0x1c/0x60
-             loopback_xmit+0x6c/0xb0
-             dev_hard_start_xmit+0x219/0x3a0
-             __dev_queue_xmit+0x415/0x4f0
-             dev_queue_xmit_sk+0x13/0x20
-             ip_finish_output2+0x237/0x340
-             ip_finish_output+0x113/0x1d0
-             ip_output+0x66/0xc0
-             ip_local_out_sk+0x31/0x40
-             ip_send_skb+0x1a/0x50
-             udp_send_skb+0x16d/0x270
-             udp_sendmsg+0x2bf/0x980
-             inet_sendmsg+0x67/0xa0
-             sock_sendmsg+0x38/0x50
-             SYSC_sendto+0xef/0x170
-    } hitcount:         88
-    { common_stacktrace:
-             kernel_clone+0x18e/0x330
-             SyS_clone+0x19/0x20
-             entry_SYSCALL_64_fastpath+0x12/0x6a
-    } hitcount:        244
-
-    Totals:
-        Hits: 489
-        Entries: 7
-        Dropped: 0
-
 2.4. Inter-event hist triggers
 ------------------------------
 
diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f3d603b80a6e..7d6260dc663f 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -4417,7 +4417,6 @@ static const char readme_msg[] =
 	"\t            [:sort=<field1[,field2,...]>]\n"
 	"\t            [:size=#entries]\n"
 	"\t            [:pause][:continue][:clear]\n"
-	"\t            [:name=histname1]\n"
 	"\t            [:nohitcount]\n"
 	"\t            [:<handler>.<action>]\n"
 	"\t            [if <filter>]\n\n"
@@ -4447,15 +4446,10 @@ static const char readme_msg[] =
 	"\t    be modified by appending '.descending' or '.ascending' to a\n"
 	"\t    sort field.  The 'size' parameter can be used to specify more\n"
 	"\t    or fewer than the default 2048 entries for the hashtable size.\n"
-	"\t    If a hist trigger is given a name using the 'name' parameter,\n"
-	"\t    its histogram data will be shared with other triggers of the\n"
-	"\t    same name, and trigger hits will update this common data.\n\n"
 	"\t    Reading the 'hist' file for the event will dump the hash\n"
 	"\t    table in its entirety to stdout.  If there are multiple hist\n"
 	"\t    triggers attached to an event, there will be a table for each\n"
-	"\t    trigger in the output.  The table displayed for a named\n"
-	"\t    trigger will be the same as any other instance having the\n"
-	"\t    same name.  The default format used to display a given field\n"
+	"\t    trigger in the output. The default format used to display a given field\n"
 	"\t    can be modified by appending any of the following modifiers\n"
 	"\t    to the field name, as applicable:\n\n"
 	"\t            .hex        display a number as a hex value\n"
diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 6ba70dac1f06..2517759e79f2 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -417,7 +417,6 @@ trace_boot_hist_add_handlers(struct xbc_node *hnode, char **bufp,
  *	values = <VAL>[,...]
  *	sort = <SORT-KEY>[,...]
  *	size = <ENTRIES>
- *	name = <HISTNAME>
  *	var { <VAR> = <EXPR> ... }
  *	pause|continue|clear
  *	onmax|onchange[.N] { var = <VAR>; <ACTION> [= <PARAM>] }
@@ -459,10 +458,6 @@ trace_boot_compose_hist_cmd(struct xbc_node *hnode, char *buf, size_t size)
 	if (p)
 		append_printf(&buf, end, ":size=%s", p);
 
-	p = xbc_node_find_value(hnode, "name", NULL);
-	if (p)
-		append_printf(&buf, end, ":name=%s", p);
-
 	node = xbc_node_find_subkey(hnode, "var");
 	if (node) {
 		xbc_node_for_each_key_value(node, knode, p) {
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff19e5..f2c5c2b06d4a 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -1514,11 +1514,11 @@ static int parse_assignment(struct trace_array *tr,
 			goto out;
 		}
 	} else if (str_has_prefix(str, "name=")) {
-		attrs->name = kstrdup(str, GFP_KERNEL);
-		if (!attrs->name) {
-			ret = -ENOMEM;
-			goto out;
-		}
+		pr_warn("Named histogram triggers are no longer supported\n");
+		pr_warn("  If you actually use them for real work,\n");
+		pr_warn("  report it to linux-trace-kernel@vger.kernel.org\n");
+		ret = -EOPNOTSUPP;
+		goto out;
 	} else if ((len = str_has_prefix(str, "clock="))) {
 		str += len;
 
diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index ba29f7411f62..25ed52f87906 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -145,9 +145,6 @@ print_one_histogram() { # prefix
 	if xbc_has_key "${1}.size"; then
 		echo -n ":size="`xbc_get_val ${1}.size`
 	fi
-	if xbc_has_key "${1}.name"; then
-		echo -n ":name="`xbc_get_val ${1}.name`
-	fi
 	for __var in `xbc_subkeys "${1}.var" 1`; do
 		print_hist_var ${1} ${__var}
 	done
diff --git a/tools/testing/selftests/ftrace/test.d/trigger/trigger-multihist.tc b/tools/testing/selftests/ftrace/test.d/trigger/trigger-multihist.tc
index 7129b52da947..33a50b85c9a5 100644
--- a/tools/testing/selftests/ftrace/test.d/trigger/trigger-multihist.tc
+++ b/tools/testing/selftests/ftrace/test.d/trigger/trigger-multihist.tc
@@ -24,21 +24,4 @@ grep "parent_comm: $COMM" events/sched/sched_process_fork/hist > /dev/null || \
 
 reset_trigger
 
-echo "Test histogram with its name"
-
-echo 'hist:name=test_hist:keys=common_pid' > events/sched/sched_process_fork/trigger
-for i in `seq 1 10` ; do ( echo "forked" > /dev/null); done
-grep test_hist events/sched/sched_process_fork/hist > /dev/null || \
-    fail "named event on sched_process_fork did not work"
-
-echo "Test same named histogram on different events"
-
-echo 'hist:name=test_hist:keys=common_pid' > events/sched/sched_process_exit/trigger
-for i in `seq 1 10` ; do ( echo "forked" > /dev/null); done
-grep test_hist events/sched/sched_process_exit/hist > /dev/null || \
-    fail "named event on sched_process_fork did not work"
-
-diffs=`diff events/sched/sched_process_exit/hist events/sched/sched_process_fork/hist | wc -l`
-test $diffs -eq 0 || fail "Same name histograms are not same"
-
 exit 0
-- 
2.53.0

