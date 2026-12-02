Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224811;
	b=3flvT83+yoX2yyKA/l0M4s9X0JH47x638GXtism8SLEJ6zS/5j2DItM0a3wT/mX8ru9u
	 S70liVNM8jY9dVERzFrOze3cnWP0nvp8/ZTBSnmuNANEwPQkWsNIUwqqTc9+k+yWqE9BZ
	 KuSuMQpHrKchnid2jniqrY3V1YWXWuS9g9P4zjC3wWHZXdbQV3cIWmznCrU02sstnfQSt
	 pKD+zeOig6XRfr/3iwzXI2vYghse5wisuxVqFhIrNHUQgAl9w2/x0h0e6oBhs5o7FbZm3
	 R5nlQGjxtR7fMKmnRQLKx+qWA6USUbHASdNVcBuOMuq6GrxbTP9DToFTItAk/KkURTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=90VK8HpU1+5jwCqscyjMZf42ZUVKmX96sLibHPxX06E=;
	b=klmEsxTv4+jRVeGzEwATF1jU6qdk9lPI3TdErGPiDiIsyGxTVu29Zr/WQs5Y/nSjTuT8
	 8DXg5DYXTGF9g5r3Nz3t4ysq2yIKEPkpfXJi2YEfiK5TJ0RFSOF0ebEeNTZH+uqWfqHWn
	 guwSX/IZbEKSHoraanPPdNyI4AvAOXej0X8elvIgYjavDqc2w/YoSwbNqG69Ycdo9hxT2
	 0Z7v6wFUreZeDuwCWDN2+9MOMFx4hDOJZpAOw/OtX1L5hsgXqWpGkIPttOpyiWVSrKlu1
	 pI3b22PBlVmY2PEvLWeVIeImnR3II75Z5y41OILR7vlXWq357tEb+JmPE7gLfhjVY7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp+MGft6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20A6606A31A;
	Wed,  2 Dec 2026 15:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp+MGft6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7081F000C1;
	Wed,  2 Dec 2026 15:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224810;
	bh=90VK8HpU1+5jwCqscyjMZf42ZUVKmX96sLibHPxX06E=;
	h=From:To:Cc:Subject:Date;
	b=dp+MGft6JH+KvpBxMbl+tv2Mnw9Cwex36DQdvPRgtwyuANZWZBiVvasxWyzXvxlcp
	 FYzalsjCe0kQ6L6lE7QiZnqWlcwuAzx1HW9+mJXNHoMJezJWKZUlRU8wAaHHiS0h34
	 oLbWEazzHVmhf5Leftv77fvBAuqtBjkOoo5h8fPysBzxcTHYfAO4ZAxMinJOliSnRU
	 tAAWYdxJ/QzLINQO8v/LLlPSCGGf5tChVt+q6RU2QzdZspQiLVgIcq0DO4PFdX8rVf
	 uOdCGGj/OX2B9MwXH2oKm6/7T8DhfsCohm2pgtVpWRz7Yl1xc8zlGXbKg+Eb1r9SJk
	 aS2e/mKjs62WA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Cao Ruichuang <create0818@163.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/ftrace: Support multiple error positions in ftrace_errlog_check()
Date: Thu,  3 Dec 2026 00:20:06 +0900
Message-ID: <179622480672.618733.5201288220652463257.stgit@devnote2>
X-Mailer: git-send-email 2.43.0
User-Agent: StGit/0.19
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

From: Masami Hiramatsu <mhiramat@kernel.org>

Update ftrace_errlog_check() to accept multiple '^' error position
markers in the command string and succeed if the caret position
reported in error_log matches any one of them.

This is a remedy for the previously submitted filter error position
fix patch [1], which corrects the reported caret position in the
kernel filter parser and updates tracing-error-log.tc accordingly.
Because newer ftracetest suites are also run against older kernels
that do not have the parser position fix, allowing a test case to
specify both the new and old caret positions (with a comment
explaining why) preserves backwards compatibility without weakening
other tests.

[1] https://lore.kernel.org/linux-trace-kernel/179323794702.740114.679129900715570251.stgit@devnote2/

Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 tools/testing/selftests/ftrace/test.d/functions |   22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/ftrace/test.d/functions b/tools/testing/selftests/ftrace/test.d/functions
index 826141e299e5..80c0cf3d5e2d 100644
--- a/tools/testing/selftests/ftrace/test.d/functions
+++ b/tools/testing/selftests/ftrace/test.d/functions
@@ -191,9 +191,11 @@ FUNCTION_FORK=`(if grep '\bkernel_clone\b' /proc/kallsyms > /dev/null; then
                 echo kernel_clone; else echo '_do_fork'; fi)`
 
 # Since probe event command may include backslash, explicitly use printf "%s"
-# to NOT interpret it.
+# to NOT interpret it. Multiple '^' markers may be specified when older and
+# newer kernels report different error positions; matching any one succeeds.
 ftrace_errlog_check() { # err-prefix command-with-error-pos-by-^ command-file
-    pos=$(printf "%s" "${2%^*}" | wc -c) # error position
+    local command rest head pos N
+
     command=$(printf "%s" "$2" | tr -d ^)
     echo "Test command: $command"
     echo > error_log
@@ -201,7 +203,21 @@ ftrace_errlog_check() { # err-prefix command-with-error-pos-by-^ command-file
     grep "$1: error:" -A 3 error_log
     N=$(tail -n 1 error_log | wc -c)
     # "  Command: " and "^\n" => 13
-    test $(expr 13 + $pos) -eq $N
+
+    rest="$2"
+    pos=0
+    while true; do
+        case "$rest" in
+            *^*) ;;
+            *) return 1 ;;
+        esac
+        head=${rest%%^*}
+        rest=${rest#*^}
+        pos=$((pos + ${#head}))
+        if [ $((13 + pos)) -eq "$N" ]; then
+            return 0
+        fi
+    done
 }
 
 # Helper to get the tracefs mount point

