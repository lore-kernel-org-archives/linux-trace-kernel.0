Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265946;
	b=tFcjxOzq/IOOLxeSHrhffMobVQWtXchVuemKM4zjcnumylV4KK0xJMFnBRhfWqXNrYPN
	 fHHMxGtp0B+NNRUadJKTDjSfI29pBGXAoZSSveRglTHDXjFqUMqpxJL9rfIgm2hBQdWjO
	 pGZdx4b8utbh7bla6lzCsXaADhKIUWgPGU0PCxvJNUBHc50uX7fiDt//H47Me6TDu6Njz
	 W1jE13QtRk8NZ4/qQcrwIPKCod19rYrAv3954Dw3tqWi3+jFSlhQpCkGfPCNYinw0HI5y
	 W+F3ND8GUTt3AHC+mCSbARgJrOQClNz99sS6gSpzgY/ZhckLIjksEaxlA2dL1ZOK07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265946;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AT4AK019FOvMssTuv65FneRo6pPlE1jOcHo/XUL+Nzw=;
	b=jCMZCMHTk4BAM7t/19sqVcwBriDp7akXQcr2rfBneGIDo6vB347/td2LZ69/difPwH/p
	 cPM6CgXh9uiIvhy2SrnXxwVdYXHDrV5vdMZw0EvB2df4NjJsnFx0/mKSdKgSZA85cLKt1
	 teKsauc3bnB71a+fZ/2BIry3RQsX+6Twct5kxSRt4/+YCQ/eBqv1DySQD6iNHQPXJ0Kbj
	 N/+KZW3K0b4YF0Igws0upbWH2987JH6y6UyBP+CDCt8xC42x60RJTXlUiGkQ1w/7zWiCD
	 6WA9J8QVsNzO1nFt6/sekNYDWpkmlm4k+7wVQjaezNiTgPW2mMtoNt+bS8OtlPb3AYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CcL2qfvg;
	arc=none smtp.remote-ip=95.215.58.106
Received: from mta1.migadu.com (out-106.mta1.migadu.com [95.215.58.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B236C606A682
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B236C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CcL2qfvg
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HEjLq5TfP8jV6IAkycV0aatpIF9pqQW77OU8NTpwZdQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265943; v=1; x=1797870743;
 b=CcL2qfvgGYTpjGAwhdjudTPC0llvWq2sYIL1Up9CLI/NWlxEPRwzaEA4xvd+xcHHQli+1SLJ
 eU3JrjlPGOrS+g2JCiJvUbbb/WMYHsGKR5kbhdLzLF6wGkK6fDRxoUxuyI8j0kWRqDe6osDhYKw
 oXRHpFsb8VYs5/xX6WpVgRc8=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2f0d7be19995902c;
	Mon, 14 Dec 2026 16:32:23 +0000
X-Mizu-Trace-ID: 2f0d7be19995902c
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 15/15] selftests/ftrace: Walk up parent dirs to find test.d/functions
Date: Tue, 15 Dec 2026 00:30:11 +0800
Message-Id: <db45bdd79c28699cf57cd6955bc59c737e533a94.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

When a subdirectory is passed (e.g. an RV monitor's test directory),
ftracetest fell back to its own functions file, losing the RV-specific
check_requires handling for ':monitor' and ':reactor' requirements.

Walk up from OPT_TEST_DIR until a directory containing test.d/functions
is found, stopping after five levels so a stray argument cannot reach an
unrelated functions file further up the tree.  When no such directory is
found the previous default is kept.

TOP_DIR also feeds LOG_TOP_DIR, so logs now follow the directory the
tests were found in: an RV run writes to verification/logs rather than
ftrace/logs.

Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 tools/testing/selftests/ftrace/ftracetest | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/ftrace/ftracetest b/tools/testing/selftests/ftrace/ftracetest
index 95804610e079..fba1ea7a3af1 100755
--- a/tools/testing/selftests/ftrace/ftracetest
+++ b/tools/testing/selftests/ftrace/ftracetest
@@ -162,9 +162,22 @@ parse_opts() { # opts
   if [ -n "$OPT_TEST_CASES" ]; then
     TEST_CASES=$OPT_TEST_CASES
   fi
-  if [ -n "$OPT_TEST_DIR" -a -f "$OPT_TEST_DIR"/test.d/functions ]; then
-    TOP_DIR=$OPT_TEST_DIR
-    TEST_DIR=$TOP_DIR/test.d
+  if [ -n "$OPT_TEST_DIR" ]; then
+    # A subdirectory of test.d can be given; walk up to the directory
+    # holding test.d/functions.  The bound keeps a stray directory from
+    # reaching an unrelated functions file further up the tree.
+    local dir=$OPT_TEST_DIR
+    local depth=0
+    while [ "$depth" -lt 5 ]; do
+      if [ -f "$dir/test.d/functions" ]; then
+        TOP_DIR=$dir
+        TEST_DIR=$TOP_DIR/test.d
+        break
+      fi
+      case "$dir" in /|//|.) break;; esac
+      dir=$(dirname "$dir")
+      depth=$((depth + 1))
+    done
   fi
 }
 
-- 
2.25.1

