Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432256;
	b=mULKDsxBEeEf8JDlT6y3QVELemUsGGzQ7dVEq9Y2/rGS5zQLVY6gYmkQdDEo08B+92hR
	 LWqNwGoScYTfg35VbB2HiW0vPJ8J0BsOfhO6da0AoPLflkUxTs3AUVRUFdUR5cOViFr5S
	 R8yOdXOQ2I+eG7F3oy45zIQhRQ3vYdzyuNCRDvpjZ+DtIP8CNKXOMUnqsmvw0OxwCTpvE
	 ayLBExNXvidNncwTUYhN1+3e6n1tyHyP9QLzdfDhHinMlDyhJXPLTksaDXtbT4V7I2cBN
	 e5Cz1xlArNklJsE70noIbue/bjU1s3iPknz+xLB61zvSxVbCAnn2wKh8Bc73ajwST3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432256;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=kS/SXb28pp5R0GW7kZXNGnGV3fBnD0Da+Wci65PykbI=;
	b=3jUiSFjp2Vc6plw2LXTMpqgbURLaScuvCrbTJ/sEjLFsGVfsq4SN0GrcgWg8uiwZuQ2I
	 PT9llC8q2WkANUbH/vWHoqePyj/ytV7ygG731DpDoPd+a3PxIZwwCmNu8UNuZZmVfy4TY
	 KAf9PS5eyg7T3NlgsHrDZgH+AbCHPdOJn5BADGq/bq6TY3sbKivbFLdXDBih7sGsfJVor
	 +oaLAzCYA4BJeqY0Tv6GVCgaDzzZOoS5D3QB0mBCdA/5VBVVTpBXvxv0FKJzehCmkHRFX
	 rnwNq2Dbh9CfexqyPhp63Po+AwhXbrn8wxatwtTXWx4IbIheeAY+oM90KoNlxak5Gow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KzMoOZOq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A640F606A321
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A640F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KzMoOZOq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kS/SXb28pp5R0GW7kZXNGnGV3fBnD0Da+Wci65PykbI=;
	b=KzMoOZOqqkxFLEhLFf0AgDZv2Yb8D2t/FMKkS6WpGXukVM6lz+9+GgdXLdSLwuDPVuT2O/
	+YYwLgPiumixVkA51c6I6zmsX3X9+SyTd1/4aINxJstX3KBFpr6YKphwyRQLtT4UPdHoIh
	b0EbC1oTQYlZcWY/z7ZeJMtsx7tSsvI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-622-UbEw_uHNNO2ralhJAXt9ng-1; Wed,
 16 Dec 2026 14:44:09 +0000
X-MC-Unique: UbEw_uHNNO2ralhJAXt9ng-1
X-Mimecast-MFC-AGG-ID: UbEw_uHNNO2ralhJAXt9ng_1797432248
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BD39D19560A3;
	Wed, 16 Dec 2026 14:44:07 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E4CED18005BE;
	Wed, 16 Dec 2026 14:44:04 +0000 (UTC)
From: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Tomas Glozar <tglozar@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	John Kacur <jkacur@redhat.com>,
	Luis Goncalves <lgoncalv@redhat.com>,
	Crystal Wood <crwood@redhat.com>,
	Costa Shulyupin <costa.shul@redhat.com>,
	Wander Lairson Costa <wander@redhat.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 2/4] Documentation/rtla: Reorganize and expand tool manpages
Date: Wed, 16 Dec 2026 15:41:37 +0100
Message-ID: <20261216144139.352716-3-tglozar@redhat.com>
In-Reply-To: <20261216144139.352716-1-tglozar@redhat.com>
References: <20261216144139.352716-1-tglozar@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: rkmyPwB5ogDnyAV-I20aeQZd7d8L_vW6Rjy8tDbIyjQ_1797432248
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtla is structured into three tools: hwnoise, osnoise, timerlat. Each
tool operates in one of two modes - top or hist (except for hwnoise).
rtla's documentation reflects this by having a three-level structure:

    top level             tool level               mode level
 --------------        -----------------     -----------------------
 rtla(1) -----+--------–-------------------> rtla-hwnoise(1)
              |
              +------> rtla-osnoise(1)  +--> rtla-osnoise-top(1)
              |                         |
              |                         \--> rtla-osnoise-hist(1)
              |
              \------> rtla-timerlat(1) +--> rtla-timerlat-top(1)
                                        |
                                        \--> rtla-timerlat-hist(1)

- The top-level manpage contains a general overview of what rtla is and
  what it does, how it relates to the osnoise and timerlat traces, and
  how its tools relate to related tools in rt-tests.

- Tool-level manpages consist of a two or three-paragraph description,
  plus references to modes. The mode-level manpages repeat the
  tool-level description and additionally provide an option reference
  and an example.

No manpage accurately describes what is measured by the tools. To fix
this issue, describe the measurement model in each tool page and replace
its repetition in top and hist with a back-reference.

The extended descriptions of the rtla tools are complementary to the
documentation of the osnoise and timerlat tracers, which fully describe
the details of their operation.

Signed-off-by: Tomas Glozar <tglozar@redhat.com>
---
 .../tools/rtla/common_osnoise_description.txt | 10 +---
 .../rtla/common_timerlat_description.txt      | 20 +------
 Documentation/tools/rtla/rtla-hwnoise.rst     |  9 ++-
 .../tools/rtla/rtla-osnoise-hist.rst          |  3 +-
 Documentation/tools/rtla/rtla-osnoise-top.rst |  3 +-
 Documentation/tools/rtla/rtla-osnoise.rst     | 40 +++++++++----
 .../tools/rtla/rtla-timerlat-hist.rst         |  4 +-
 .../tools/rtla/rtla-timerlat-top.rst          |  4 +-
 Documentation/tools/rtla/rtla-timerlat.rst    | 57 ++++++++++++++++++-
 9 files changed, 104 insertions(+), 46 deletions(-)

diff --git a/Documentation/tools/rtla/common_osnoise_description.txt b/Documentation/tools/rtla/common_osnoise_description.txt
index d5d61615b9670..21aa4cde57adb 100644
--- a/Documentation/tools/rtla/common_osnoise_description.txt
+++ b/Documentation/tools/rtla/common_osnoise_description.txt
@@ -1,8 +1,2 @@
-The **rtla osnoise** tool is an interface for the *osnoise* tracer. The
-*osnoise* tracer dispatches a kernel thread per-cpu. These threads read the
-time in a loop while with preemption, softirq and IRQs enabled, thus
-allowing all the sources of operating system noise during its execution.
-The *osnoise*'s tracer threads take note of the delta between each time
-read, along with an interference counter of all sources of interference.
-At the end of each period, the *osnoise* tracer displays a summary of
-the results.
+For a general introduction to **rtla osnoise** tools, including details about
+the meaning of the latency numbers they measure, see **rtla-osnoise**\(1).
diff --git a/Documentation/tools/rtla/common_timerlat_description.txt b/Documentation/tools/rtla/common_timerlat_description.txt
index 49fcae3ffdec1..a37d1863e274f 100644
--- a/Documentation/tools/rtla/common_timerlat_description.txt
+++ b/Documentation/tools/rtla/common_timerlat_description.txt
@@ -1,18 +1,2 @@
-The **rtla timerlat** tool is an interface for the *timerlat* tracer. The
-*timerlat* tracer dispatches a kernel thread per-cpu. These threads
-set a periodic timer to wake themselves up and go back to sleep. After
-the wakeup, they collect and generate useful information for the
-debugging of operating system timer latency.
-
-The *timerlat* tracer outputs information in two ways. It periodically
-prints the timer latency at the timer *IRQ* handler and the *Thread*
-handler. It also enables the trace of the most relevant information via
-**osnoise:** tracepoints.
-
-The **rtla timerlat** tool sets the options of the *timerlat* tracer
-and collects and displays a summary of the results. By default,
-the collection is done synchronously in kernel space using a dedicated
-BPF program attached to the *timerlat* tracer. If either BPF or
-the **osnoise:timerlat_sample** tracepoint it attaches to is
-unavailable, the **rtla timerlat** tool falls back to using tracefs to
-process the data asynchronously in user space.
+For a general introduction to **rtla timerlat** tools, including details about
+the meaning of the latency numbers they measure, see **rtla-timerlat**\(1).
diff --git a/Documentation/tools/rtla/rtla-hwnoise.rst b/Documentation/tools/rtla/rtla-hwnoise.rst
index 5930bbca45226..2e9530e0050bb 100644
--- a/Documentation/tools/rtla/rtla-hwnoise.rst
+++ b/Documentation/tools/rtla/rtla-hwnoise.rst
@@ -24,8 +24,13 @@ running with *interrupts disabled*. By disabling interrupts, and the scheduling
 of threads as a consequence, only non-maskable interrupts and hardware-related
 noise is allowed.
 
-The tool also allows the configurations of the *osnoise* tracer and the
-collection of the tracer output.
+The *osnoise*'s tracer threads read the time in a loop and take note of the
+difference between succeeding timestamps. If hardware or an NMI causes the thread
+to slow down over a set threshold, the tracer reports a latency sample.
+
+The tracer uses dedicated kernel hooks to distinguish kernel-side NMIs from
+hardware noise (for example, non-kernel IRQs, including NMIs and SMIs, or
+stalls).
 
 OPTIONS
 =======
diff --git a/Documentation/tools/rtla/rtla-osnoise-hist.rst b/Documentation/tools/rtla/rtla-osnoise-hist.rst
index 6ddea2c6d4904..1777afc598d35 100644
--- a/Documentation/tools/rtla/rtla-osnoise-hist.rst
+++ b/Documentation/tools/rtla/rtla-osnoise-hist.rst
@@ -15,13 +15,14 @@ SYNOPSIS
 
 DESCRIPTION
 ===========
-.. include:: common_osnoise_description.txt
 
 The **rtla osnoise hist** tool collects all **osnoise:sample_threshold**
 occurrence in a histogram, displaying the results in a user-friendly way.
 The tool also allows many configurations of the *osnoise* tracer and the
 collection of the tracer output.
 
+.. include:: common_osnoise_description.txt
+
 OPTIONS
 =======
 .. include:: common_osnoise_options.txt
diff --git a/Documentation/tools/rtla/rtla-osnoise-top.rst b/Documentation/tools/rtla/rtla-osnoise-top.rst
index b948a813d45cb..b75937aa126b5 100644
--- a/Documentation/tools/rtla/rtla-osnoise-top.rst
+++ b/Documentation/tools/rtla/rtla-osnoise-top.rst
@@ -15,7 +15,6 @@ SYNOPSIS
 
 DESCRIPTION
 ===========
-.. include:: common_osnoise_description.txt
 
 **rtla osnoise top** collects the periodic summary from the *osnoise* tracer,
 including the counters of the occurrence of the interference source,
@@ -24,6 +23,8 @@ displaying the results in a user-friendly format.
 The tool also allows many configurations of the *osnoise* tracer and the
 collection of the tracer output.
 
+.. include:: common_osnoise_description.txt
+
 OPTIONS
 =======
 .. include:: common_osnoise_options.txt
diff --git a/Documentation/tools/rtla/rtla-osnoise.rst b/Documentation/tools/rtla/rtla-osnoise.rst
index decd9e11fcf24..c47fceb70fe9e 100644
--- a/Documentation/tools/rtla/rtla-osnoise.rst
+++ b/Documentation/tools/rtla/rtla-osnoise.rst
@@ -14,15 +14,34 @@ SYNOPSIS
 DESCRIPTION
 ===========
 
-.. include:: common_osnoise_description.txt
-
-The *osnoise* tracer outputs information in two ways. It periodically prints
-a summary of the noise of the operating system, including the counters of
-the occurrence of the source of interference. It also provides information
-for each noise via the **osnoise:** tracepoints. The **rtla osnoise top**
-mode displays information about the periodic summary from the *osnoise* tracer.
-The **rtla osnoise hist** mode displays information about the noise using
-the **osnoise:** tracepoints. For further details, please refer to the
+The **rtla osnoise** tool is an interface for the *osnoise* tracer. The
+*osnoise* tracer dispatches a kernel thread per-cpu. These threads read the
+time in a loop with preemption, softirq and IRQs enabled, thus allowing all
+the sources of operating system noise during its execution.
+
+The *osnoise*'s tracer threads take note of the delta between each time
+read. If larger than a set threshold, it is recorded as a latency sample.
+
+Several sources of interference are traced during a measurement:
+
+- *IRQ* noise.
+- *Softirq* noise (on non-PREEMPT_RT kernels).
+- *Thread* noise (including threaded IRQs and softirqs, if enabled).
+- *NMI* noise.
+
+Any time gap not attributed to one of the traced sources above is counted as
+*hardware* noise.
+
+The thread runs for a set runtime and then sleeps for the rest of its period,
+if the period is larger than runtime, to allow other tasks on the system to run.
+
+The **rtla osnoise** tool sets the options of the *osnoise* tracer and collects
+and displays a summary of the results.
+
+The **rtla osnoise top** mode displays a summary of the periodic output
+from the *osnoise* tracer, along with interference counters. The
+**rtla osnoise hist** mode displays a histogram aggregated from individual
+spikes over the set threshold. For further details, please refer to the
 respective man page.
 
 MODES
@@ -44,7 +63,8 @@ OPTIONS
 
         Display the help text.
 
-For other options, see the man page for the corresponding mode.
+For other options and usage examples, see the man page for the corresponding
+mode.
 
 SEE ALSO
 ========
diff --git a/Documentation/tools/rtla/rtla-timerlat-hist.rst b/Documentation/tools/rtla/rtla-timerlat-hist.rst
index dab75677b06ee..12b723746d680 100644
--- a/Documentation/tools/rtla/rtla-timerlat-hist.rst
+++ b/Documentation/tools/rtla/rtla-timerlat-hist.rst
@@ -16,12 +16,12 @@ SYNOPSIS
 DESCRIPTION
 ===========
 
-.. include:: common_timerlat_description.txt
-
 The **rtla timerlat hist** displays a histogram of each tracer event
 occurrence. This tool uses the periodic information, and the
 **osnoise:** tracepoints are enabled when using the **-T** option.
 
+.. include:: common_timerlat_description.txt
+
 OPTIONS
 =======
 
diff --git a/Documentation/tools/rtla/rtla-timerlat-top.rst b/Documentation/tools/rtla/rtla-timerlat-top.rst
index 05959f1a4661b..6d20ee6a6261f 100644
--- a/Documentation/tools/rtla/rtla-timerlat-top.rst
+++ b/Documentation/tools/rtla/rtla-timerlat-top.rst
@@ -16,13 +16,13 @@ SYNOPSIS
 DESCRIPTION
 ===========
 
-.. include:: common_timerlat_description.txt
-
 The **rtla timerlat top** displays a summary of the periodic output
 from the *timerlat* tracer. It also provides information for each
 operating system noise via the **osnoise:** tracepoints that can be
 seen with the option **-T**.
 
+.. include:: common_timerlat_description.txt
+
 OPTIONS
 =======
 
diff --git a/Documentation/tools/rtla/rtla-timerlat.rst b/Documentation/tools/rtla/rtla-timerlat.rst
index 63718c52aa3f4..bdf3e594d95a8 100644
--- a/Documentation/tools/rtla/rtla-timerlat.rst
+++ b/Documentation/tools/rtla/rtla-timerlat.rst
@@ -14,7 +14,59 @@ SYNOPSIS
 DESCRIPTION
 ===========
 
-.. include:: common_timerlat_description.txt
+The **rtla timerlat** tool provides an interface for the *timerlat* tracer.
+The *timerlat* tracer sets a periodic timer that wakes up an associated per-cpu
+thread. During the wakeup, it collects and generates useful information for
+the debugging of operating system timer latency.
+
+The **rtla timerlat** tool supports three different thread modes:
+
+- In *kernel thread* mode (-k/--kernel-threads), the timerlat tracer dispatches kernel
+  threads.
+- In *user thread* mode (-u/--user-threads), the timerlat tracer operates threads
+  spawned by rtla.
+- In *user load* mode (-U/--user-load), the timerlat tracer operates a workload
+  provided by the user.
+
+The tracer measures latency numbers at three places::
+
+                            Return from User Timer Latency
+                     /---------------------------^----------------\
+                     |                                            |
+                            Thread Timer Latency
+                     /---------------^---------------\
+                     |                               |
+                         +-----------------+
+                         | Timer Interrupt |
+                         +-----------------+
+                         ^                 |
+                         |                 | wake up      return to user
+                         |                 v              v
+    [====| Zzzzz                                     |====-------=======]
+                     ^                               ^           ^
+             Expected time                 task switch           kernel re-entry
+                     |     |
+                     \--v--/
+		IRQ Timer Latency
+
+- *IRQ* timer latency is captured at the start of timerlat's callback function
+  called from the platform-specific IRQ handler.
+- *thread* timer latency is captured right after the thread wakes up and
+  the scheduler switches it in. For user thread mode, this happens inside the
+  timerlat-driven wait syscall (read() on the timerlat interface file
+  descriptor) before exit to userspace.
+- *return from user* timer latency is captured in user thread or user workload
+  mode once the thread re-enters kernel mode for the syscall of the next timer
+  cycle, just before the timer is set up for the next cycle and the thread goes
+  to sleep again.
+
+The **rtla timerlat** tool sets the options of the *timerlat* tracer
+and collects and displays a summary of the results. By default,
+the collection is done synchronously in kernel space using a dedicated
+BPF program attached to the *timerlat* tracer. If either BPF or
+the **osnoise:timerlat_sample** tracepoint it attaches to is
+unavailable, the **rtla timerlat** tool falls back to using tracefs to
+process the data asynchronously in user space.
 
 The **rtla timerlat top** mode displays a summary of the periodic output
 from the *timerlat* tracer. The **rtla timerlat hist** mode displays
@@ -39,7 +91,8 @@ OPTIONS
 
         Display the help text.
 
-For other options, see the man page for the corresponding mode.
+For other options and usage examples, see the man page for the corresponding
+mode.
 
 SEE ALSO
 ========
-- 
2.56.1

