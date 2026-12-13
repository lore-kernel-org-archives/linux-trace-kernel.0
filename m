Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187787;
	b=FnKeKTYGCSbACPVL4G+CuQ9mccVMpVuefIEokIFeLG/xVDre8ObkqQWTDZ6JsL7bapu3
	 M4jNhldjL/CQo89yd/1JA87GQ+/yr/fQGnZoGMAHB9P3e+MnkEmLlJ3v74Up76nFKPVXp
	 acAB6M+4JI5TpUiXYq0S15X0bJpeK3YKJfA63V4OsBF47MhQ3sbFTOi8XgvR66mUxqHLp
	 gsUeaekz+sWB4StjBZlUYsRkHAhgbGZzFfo94gjd1SJg5N5ISyvqMR6ZuacWhlihWa30p
	 vx/6R/gqEbPnQAH3rh4lF731wYOHvoFqcqIbrMFWGDIQlufRWMX/esAVCIoKkm470NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187787;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=vgd035qniTpqUjFLsXrEbj0izaMeMjcfDdp3sz5PRw4=;
	b=Ea8pjOLeQDioJfZh8IXRWg7NHyBlr9CgM9MiWuMaS+iAamRwGv/WJrcucFffQGyrspGR
	 VLoyDQ7TqE3+6Po5Lk0pCpBFAGHj0u+pCYQ7sBU2R+xftheSxxTBgofGzUZ4+ODzzMB1o
	 +m8+OZ9igOFWBasdUopmYri4zXNgyaPrlDuy0gLwlF43PEA7WW/PNEN+YboDzmjjo1Vhh
	 F8Q3eZHCIUQV5tOGg+Vto3GDvVwJLlrdAmptHKz3wOROhM6Qf4mviUNJ0ZaM1KK5nyU2l
	 FfFEG1zAwNk4Im9jbc7Lby6ffIQV9yomgg95XDUnnFOigqPfelVRzy2glQxhrUPilqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dfyjM0c7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A23606A327
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A23606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dfyjM0c7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797187787;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vgd035qniTpqUjFLsXrEbj0izaMeMjcfDdp3sz5PRw4=;
	b=dfyjM0c7UMgiqUW7xkybVc8w70ZSDTU7ON4kUIIy0Uj1PTYQ6mDHgR2cRoaybQNkZR6h+j
	TVV7j1T8QQ5Y8sVSsjCIlVijNspgEtT0nT0DaO1874cxA8y7jRO76pkkUpX2jfsdglPb42
	QCg5SDzKjRK7KKa8HEv3MqXOla1tGrQ=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-47-3pCuzlRkNamZ2zrEUdZzfg-1; Sun,
 13 Dec 2026 18:49:42 +0000
X-MC-Unique: 3pCuzlRkNamZ2zrEUdZzfg-1
X-Mimecast-MFC-AGG-ID: 3pCuzlRkNamZ2zrEUdZzfg_1797187781
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BA827180047A;
	Sun, 13 Dec 2026 18:49:40 +0000 (UTC)
Received: from ahajkova-thinkpadt14gen4.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 788451956086;
	Sun, 13 Dec 2026 18:49:37 +0000 (UTC)
From: =?UTF-8?q?Alexandra=20H=C3=A1jkov=C3=A1?= <ahajkova@redhat.com>
To: linux-trace-kernel@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	linux-kernel@vger.kernel.org,
	Andrew Burgess <aburgess@redhat.com>,
	Florian Weimer <fweimer@redhat.com>,
	Kevin Buettner <kevinb@redhat.com>,
	"Frank Ch . Eigler" <fche@redhat.com>
Subject: [RFC PATCH] tools/tracing: Add ftrace-next GDB command
Date: Sun, 13 Dec 2026 19:49:20 +0100
Message-ID: <20261213184928.619969-1-ahajkova@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: GDOEDKZfDjEUB1xcqwzkz7zVKp85tJzeDMg0MW-VF5M_1797187781
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When debugging a userspace program in GDB, a failed system call shows
an error but leaves its kernel execution path out of view.

Add ftrace-next, a GDB Python command that uses the function_graph
tracer to record kernel execution for the selected thread during
GDB's next command. Report system call return values and call paths
with matching negative returns.

Use a temporary tracefs instance and remove it after capture, including
on errors. Document setup and use through GDB's help command.

Add an installation target supporting DESTDIR and a configurable
GDBINIT_DIR for explicit sourcing or loading at GDB startup.

The initial implementation supports local Linux x86-64 debugging.

Signed-off-by: Alexandra Hájková <ahajkova@redhat.com>
---
I'm proposing an experimental GDB Python command called ftrace-next.
GDB does not accept scripts integrating external tools into its repository,
so I'm looking for a suitable home within the tracing tools.

Would tools/tracing be an appropriate home for this command?

 tools/tracing/Makefile                   |  17 +-
 tools/tracing/ftrace-next/ftrace-next.py | 295 +++++++++++++++++++++++
 2 files changed, 310 insertions(+), 2 deletions(-)
 create mode 100644 tools/tracing/ftrace-next/ftrace-next.py

diff --git a/tools/tracing/Makefile b/tools/tracing/Makefile
index 95e485f12d97..38efd2103221 100644
--- a/tools/tracing/Makefile
+++ b/tools/tracing/Makefile
@@ -1,11 +1,18 @@
 # SPDX-License-Identifier: GPL-2.0
 include ../scripts/Makefile.include
 
+# ftrace-next install: override GDBINIT_DIR with a directory read at GDB startup.
+# The default is a tool-owned directory for explicit sourcing. DESTDIR stages
+# installation without changing the runtime destination.
+prefix ?= /usr/local
+GDBINIT_DIR ?= $(prefix)/libexec/ftrace-next
+INSTALL ?= install
+
 all: latency rtla
 
 clean: latency_clean rtla_clean
 
-install: latency_install rtla_install
+install: latency_install rtla_install ftrace-next_install
 
 latency:
 	$(call descend,latency)
@@ -25,5 +32,11 @@ rtla_install:
 rtla_clean:
 	$(call descend,rtla,clean)
 
+ftrace-next_install:
+	@test -n "$(GDBINIT_DIR)" || { echo "GDBINIT_DIR must not be empty" >&2; exit 1; }
+	$(INSTALL) -d "$(DESTDIR)$(GDBINIT_DIR)"
+	$(INSTALL) -m 644 ftrace-next/ftrace-next.py "$(DESTDIR)$(GDBINIT_DIR)/ftrace-next.py"
+
 .PHONY: all install clean latency latency_install latency_clean \
-	rtla rtla_install rtla_clean
+	rtla rtla_install rtla_clean \
+	ftrace-next_install
diff --git a/tools/tracing/ftrace-next/ftrace-next.py b/tools/tracing/ftrace-next/ftrace-next.py
new file mode 100644
index 000000000000..ccf6ddafe892
--- /dev/null
+++ b/tools/tracing/ftrace-next/ftrace-next.py
@@ -0,0 +1,295 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Alexandra Hájková
+#
+# GDB 'ftrace-next' command.
+
+"""Implementation of the GDB 'ftrace-next' command using the GDB Python API."""
+
+import os
+from pathlib import Path
+
+import gdb
+import uuid
+
+
+def configure_trace_instance(instance, lwp):
+    (instance / "set_ftrace_pid").write_text(f"{lwp}\n")
+    (instance / "current_tracer").write_text("function_graph\n")
+    (instance / "options/funcgraph-retval").write_text("1\n")
+
+
+def create_trace_instance():
+    tracing = Path("/sys/kernel/tracing/instances")
+    instance = tracing / f"gdb-ftrace-{os.getpid()}-{uuid.uuid4().hex}"
+
+    instance.mkdir()
+    try:
+        (instance / "tracing_on").write_text("0\n")
+    except:
+        try:
+            instance.rmdir()
+        except OSError as cleanup_error:
+            gdb.write(f"Failed to remove tracefs instance {instance} with {cleanup_error}.\n")
+        raise
+    return instance
+
+
+def extract_call(trace, root):
+    lines = []
+    recording = False
+
+    for line in trace.splitlines():
+        if not recording:
+            result = parse_return(line)
+            if result is not None and not is_nested_return(line):
+                name, value = result
+                if name == root:
+                    return line
+
+            if parse_entry(line) != root:
+                continue
+            recording = True
+
+        lines.append(line)
+
+        result = parse_return(line)
+        if result is not None and is_nested_return(line):
+            name, value = result
+            if name == root:
+                return "\n".join(lines)
+
+    raise ValueError(f"No complete call to {root} found")
+
+
+def show_return_paths(trace, wanted):
+    stack = []
+
+    for line in trace.splitlines():
+        entry = parse_entry(line)
+        if entry is not None:
+            stack.append(entry)
+            continue
+
+        result = parse_return(line)
+        if result is None:
+            continue
+
+        name, value = result
+        nested = is_nested_return(line)
+
+        if nested:
+            if not stack or stack[-1] != name:
+                raise ValueError(f"Unmatched return from {name}")
+            path = stack.copy()
+            stack.pop()
+        else:
+            path = stack + [name]
+
+        if value == wanted:
+            gdb.write(f"{' -> '.join(path)} returned {value}\n")
+
+    if stack:
+        raise ValueError("Trace ended with unfinished calls")
+
+
+def show_call_error(trace, root):
+    call_trace = extract_call(trace, root)
+    last_line = call_trace.splitlines()[-1]
+    name, value = parse_return(last_line)
+
+    if value >= 0:
+        gdb.write(f"{name} returned {value}; no negative return.\n")
+        return
+
+    gdb.write(f"{name} returned {value}. Matching return paths:\n")
+    show_return_paths(call_trace, value)
+
+
+def trace_next(instance):
+    tracing_on = instance / "tracing_on"
+
+    try:
+        tracing_on.write_text("1\n")
+        gdb.execute("next")
+    finally:
+        tracing_on.write_text("0\n")
+
+    return (instance / "trace").read_text()
+
+
+def is_nested_return(line):
+    _, separator, body = line.partition("|")
+    return bool(separator) and body.lstrip().startswith("}")
+
+
+def parse_return(line):
+    _, separator, body = line.partition("|")
+    if not separator:
+        return None
+
+    code, separator, comment = body.partition("/*")
+    if not separator:
+        return None
+
+    details, separator, _ = comment.partition("*/")
+    if not separator:
+        return None
+
+    name, separator, value = details.partition("ret=")
+    if not separator:
+        return None
+
+    name = name.strip()
+    if not name:
+        name = code.partition("(")[0].strip()
+
+    return name, int(value.strip(), 0)
+
+
+def parse_entry(line):
+    _, separator, body = line.partition("|")
+    if not separator:
+        return None
+
+    body = body.strip()
+    if not body.endswith("() {"):
+        return None
+
+    return body[:-4].strip()
+
+
+def extract_syscall_calls(trace):
+    calls = []
+    root = None
+    lines = []
+
+    for line in trace.splitlines():
+        entry = parse_entry(line)
+
+        if root is None:
+            result = parse_return(line)
+            if result is not None and not is_nested_return(line):
+                name, value = result
+                if name.startswith("__x64_sys_"):
+                    calls.append((name, line))
+                    continue
+            if entry is None or not entry.startswith("__x64_sys_"):
+                continue
+            root = entry
+            lines = []
+        elif entry is not None and entry.startswith("__x64_sys_"):
+            raise ValueError("New syscall entry before previous return")
+
+        lines.append(line)
+
+        result = parse_return(line)
+        if result is not None and is_nested_return(line):
+            name, value = result
+            if name == root:
+                calls.append((root, "\n".join(lines)))
+                root = None
+
+    if root is not None:
+        raise ValueError(f"Trace ended before {root} returned")
+
+    return calls
+
+
+def show_syscall_errors(trace):
+    calls = extract_syscall_calls(trace)
+    if not calls:
+        gdb.write("No complete x86-64 syscall calls found.\n")
+        return
+
+    for root, call_trace in calls:
+        show_call_error(call_trace, root)
+
+
+class FtraceNext(gdb.Command):
+    """Trace kernel execution while stepping over a source line.
+
+Usage: ftrace-next
+
+Loading:
+  With the default installation, load the script in GDB:
+
+    source /usr/local/libexec/ftrace-next/ftrace-next.py
+
+  For a source-tree copy or custom installation, use its actual path.
+  Installation into a configured GDB startup directory loads it automatically.
+
+Requires GDB with Python support, the function_graph tracer and its
+funcgraph-retval option, and tracefs mounted at /sys/kernel/tracing.
+
+Records selected thread's kernel function calls while executing
+GDB's next, then reports syscall return values and call paths
+with matching negative returns. 
+
+Setup:
+  To have a tracing access without running GDB as root, remount tracefs 
+  with the user as its owner:
+
+    sudo mount -o remount,uid="$USER" /sys/kernel/tracing
+
+  To restore root tracefs ownership, if the mount was originally
+  owned by root:
+
+    sudo mount -o remount,uid=0 /sys/kernel/tracing
+
+Use:
+  Set a breakpoint before the operation you want to investigate and
+  continue to it. Use 'info threads' to list threads and 'thread N' to
+  select one by its GDB thread number.
+
+  Run 'ftrace-next' to resume execution through GDB's next command while
+  recording. A blocking operation may leave next waiting and can be 
+  interrupted with Ctrl-C.
+
+Tracing instances created by this command are removed after capture.
+
+The command currently supports local Linux x86-64 debugging. Some kernel trace
+formats are not yet supported, and incomplete captures are not reliably
+detected.
+"""
+
+    def __init__(self):
+        super().__init__("ftrace-next", gdb.COMMAND_USER)
+
+    def invoke(self, argument, from_tty):
+        self.dont_repeat()
+
+        if argument.strip():
+            raise gdb.GdbError("Usage: ftrace-next")
+
+        thread = gdb.selected_thread()
+        if thread is None:
+            raise gdb.GdbError("Select a live thread first.")
+
+        if not thread.is_stopped():
+            raise gdb.GdbError("The selected thread must be stopped.")
+
+        pid, lwp, tid = thread.ptid
+        if lwp <= 0:
+            raise gdb.GdbError("The selected thread has no Linux LWP ID.")
+
+        try:
+            instance = create_trace_instance()
+            try: 
+                gdb.write(f"Tracing instance: {instance}\n")
+                configure_trace_instance(instance, lwp)
+                captured_trace = trace_next(instance)
+                self.last_trace = captured_trace
+            finally:
+                try:
+                    instance.rmdir()
+                except OSError as cleanup_error:
+                    gdb.write(f"Failed to remove tracefs instance {instance} with {cleanup_error}.\n")
+        except OSError as error:
+            raise gdb.GdbError(f"Tracing failed: {error}") from error
+        try:
+            show_syscall_errors(captured_trace)
+        except ValueError as error:
+            raise gdb.GdbError(f"Could not analyze syscall trace: {error}") from error
+
+
+FtraceNext()
-- 
2.55.0

