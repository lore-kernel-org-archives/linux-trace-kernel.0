Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486444;
	b=g/5qGFc7XEiXBhlm/PodTfz0SfMjeTEiNkFP1zXSMgW2jrF7exPvWsCs11LJVdyBr+Io
	 mudYkHvdqEd7tOJAQBfPQwCopMVtVfpE/ao6ScNddE6p1U1eALD/7qW3z2SwdOBNXEa5E
	 c46rF2JtYvWx5pZl+Hy3y0wh/L0vJAWNOvgpT8M9j5RPWIv0n1kankkGgJznkUApeTn0a
	 2A9KAPTJv1DVjLWM79urIY4/ak/BsDBZqQ37XFMJJaveVYK323ZqyiInPvQZLtmU1sNds
	 M8Q5EQwn5HDKySnHXMtSGso11xAtLF88QjOMasKyNOfx4NyF2/UYOsPMnkv7jpfgVWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
	b=U7OYSUDKbZ1Cs8U2da2MU83WE0JnWXoRigKA0Vu4l54lvu6mcrvUowhUUysMvPJPOLBc
	 dG9ipLWarYKAgVBAgh24+5lsEqKvIwG9Z2I1Zwe/nF79PK6cJwwfA22AaD7XB3L3ARoih
	 79FMdkACIBdMhiKLQwNvub3fKkV8yvVnzB+ufjKzrgwzTKeobo5Q1zLPBxWz69HZSqEin
	 G0AWXH2l8AHNqnmyN0vY60gvsQwvW6cdi87xHuU92mIQNQVcCqGG7nGYB3DniI03MNrQ5
	 5hB4DMt4S4aCDKAGXiCp36Td32pN9Ewlrv83MKXKaMqHK/vZNcAoLkMtyY7Q4nxG8pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1l6KkpL;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1BA606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1l6KkpL
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a486ff73aso1197446eec.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486442; x=1798091242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
        b=d1l6KkpLTgBMPd2Z4FU5gaSWc8rV043qcybkohjsgJNtlCxwPmwjPOx8jvpD6xJ7LH
         ebbuRE9fmSoNeAWKh/gUwfy7Klw8bibZmRgp2+32+gvBvX4TOTCz1sdG1reKGG8YKOX5
         4/GZ/CX+OR9OZCMZ5rY7S/UoJldYcfzhUu50C1ApiklEonjYBIGKszVXTht6Cu+y7UCW
         ODB4ty/AYwq3RYYlaORzPMBKw3/h66ucQXbdjIKp2KXyU5uI0Gvkz4/g2I6takbKkERq
         6ZoHJUpU3y6TBglFL7xhrSkaFZbz0CpNfEYuyujOwCULP5ACE1MFeLCxAnyjv83VLic0
         r3tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486442; x=1798091242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
        b=S04ic0nMfaOX8qDSDltBrheENZDfZOuduEANWgVi3ZjuerYVYRddgWF7lR/vxYo7yE
         fvipcDfk1pvrCdIAnPPjuwUT/m8kNdUuxZqN588ImIUqG7aAPCAqJ3Y9WFaGlSyIous6
         sR1NBXOqlZWl7/trJGPBafF6hVu9oYnWpPgs5P3zj8mrbviloMFF0Ik2wJEy5r6QW1X3
         m4aDWwpaMK4H+0OJgMd7i+fgFUWs7Rr9KAo8SWmIWgSi+C3yF68fH1uKvZ2Q+/kGNbUy
         SI68Qyaw3flgmwPfkE0wj2e0mgRL01o21v94gDjCa94TBFwWDWkINvU28VGXy82/+Rvq
         TDgg==
X-Forwarded-Encrypted: i=1; AL+hErF4PDiR2Hu7S9hda5WKi9t8Y85RRbBP6rXzS0GwWbBtfCiZeti3ofmIxyPVhLc7Mx3Zg5up1Y44NPhNg6+Zx3RtLVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi1aJlw/4opTHsxHggDXYavhOxEjY+gmDR5DCMHs1iNOynYIaR
	Z4MSuC42sL4Oo+OOozKlV2f2c7d8CZyoJqhseWSpMd3pvym6pv/rX0Bk3KgIYSwilNw5fU1md83
	7qldczBwglg==
X-Received: from dydn4.prod.google.com ([2002:a05:7300:7304:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a2c5:b0:38a:45de:f6d6
 with SMTP id 5a478bee46e88-38a725f2b25mr916684eec.19.1797486441743; Wed, 16
 Dec 2026 21:47:21 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:24 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-10-irogers@google.com>
Subject: [RFC PATCH v6 09/15] scripts/sbom: Treat objcopy -g and --strip-debug
 as flags
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

_parse_objcopy_command() lists the value-less objcopy options so the
tokenizer does not consume the following positional argument as their
value. -g (--strip-debug) is missing, so for

  objcopy -g vdso.so.dbg vdso.so

vdso.so.dbg is taken as the value of -g and vdso.so is reported as the
input. CmdFile.get_dependencies() then drops vdso.so as a self-cycle,
silently omitting vdso.so.dbg and the vDSO sources from the SBOM.

The same already happens for arch/arc/lib/Makefile, which strips
libgcc.a with --strip-debug.

Add -g and --strip-debug to the flag options and cover both spellings in
the savedcmd parser tests. The s390 vDSO strip rule switches from -S to
-g in a following patch so that function symbols are kept in vdso.so.

Fixes: a1a248adf1b0 ("scripts/sbom: add command parsers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../savedcmd_parser/command_parser_registry.py         |  5 ++++-
 scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py   | 10 ++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
index a48040b2c13c..82ca0f6d91f7 100644
--- a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
+++ b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
@@ -82,7 +82,10 @@ def _parse_compound_command(command: str) -> list[PathStr]:
 
 
 def _parse_objcopy_command(command: str) -> list[PathStr]:
-    command_parts = tokenize_single_command(command, flag_options=["-S", "-w"])
+    # Value-less options must be listed, otherwise the tokenizer consumes the
+    # following positional (the input file) as their value. -g/--strip-debug
+    # are used by e.g. the s390 vDSO strip rule.
+    command_parts = tokenize_single_command(command, flag_options=["-S", "-w", "-g", "--strip-debug"])
     positionals = [part.value for part in command_parts if isinstance(part, Positional)]
     # expect positionals to be ['objcopy', input_file] or ['objcopy', input_file, output_file]
     return [positionals[1]]
diff --git a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
index 93787a1cd156..1b0b4371209c 100644
--- a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
+++ b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
@@ -234,6 +234,16 @@ class TestSavedCmdParser(unittest.TestCase):
         expected = "vmlinux.unstripped"
         self._assert_parsing(cmd, expected)
 
+    def test_objcopy_strip_debug(self):
+        cmd = "objcopy -g arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
+    def test_objcopy_strip_debug_long(self):
+        cmd = "objcopy --strip-debug arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
     # strip command tests
     def test_strip(self):
         cmd = "strip --strip-debug -o drivers/firmware/efi/libstub/mem.stub.o drivers/firmware/efi/libstub/mem.o"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

