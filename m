Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976658;
	b=UyHY+stM+ag/rx9ulvOVtQXaePV7jxUkES8kNYEmoqnBrxqAS3eO+2kF0PAoHmslD7xA
	 hH6FLbRJJ3e+qGRaBTkGiYrB2I8rohNnFM2eYpBKThsB/B+0XVO6MSxCk2Joa12Skgfuz
	 Eev6GWhrqzxhlFMN31F/286rGmo5zEJXM1bj0FnTfgO0PxRCEP4g1kDoPimLUgSAaBZOx
	 7kWEQudw+Lmwn7Yf8oWUzfHf2a/pCN9lAl98/8PNB8Hh/t5HgHAi7C0JqIyntt8r1oLpv
	 ve63Cx0t8ritNgrjp1TaHTN/aJotjc7nDojznWQxveijCgJOIQZbAYVsqJYYxSCfyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fv3irB5XKqSklIvsrPSKeyZf6y5EiUC/TTZUX+lG92M=;
	b=BPpmy4HOIh1/L2hXt6aZm5xxM3n1XRj4PkiAE9l3WHpxeVtrRzWuwfTC0xSY3aAE7hxr
	 br6CzhWFyZemlANPM1iadoEQDRIVJl0I3jfeC496ocrsuHI9J+j1wjvg7QWV3QllYPyXD
	 ef76ap0+gTSqK9zmaJHHqSZ8jksg8WFwGPjDqTmODYIiVeB/0pw+J/UL7XDIrlXVcAeIa
	 qOzBBHn2cb5kyUGoIOFGGdwxwOcQp3TwrBFU+3fbNJPnNIy9Xp9UYYkZjbVJ/PnpZRc/I
	 xivzfq3h3ilEMM8NVop0U2a9ZX45RvxFtLWBsH18KalGxSXvG6w5uYNMCuktmPMxCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS39jvCr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951DE606A31A;
	Fri, 11 Dec 2026 08:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS39jvCr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7148F1F0093B;
	Fri, 11 Dec 2026 08:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976658;
	bh=fv3irB5XKqSklIvsrPSKeyZf6y5EiUC/TTZUX+lG92M=;
	h=From:To:Cc:Subject:Date;
	b=CS39jvCrLXUfrKe8k2+wZRECapWpcZpx3Z0LhmgURVb+8hwp1FguQ8Qr8rZU2p+Ed
	 6bVeUBAoY6EQrGUazJoPjMQ9M6PH8v8949LCnnDhvpiQd9S4SK11RuHdw6gT+mV44l
	 DdFGbnnM+zPeh+CQ3MPA7UUhAnSItAU/uJU5QH4J/ZrfC/xG0mxOr0kh36WlknNKF/
	 cZOGsYxLngIjJ6mTK7Fk2A6x5CZ+nLAL3MrkllP9tb4FQ67zpN1svS65DuHUMI2oOj
	 K+b8dz7yYuWC2q1Owfm4LUBI1KHvVGz84+/1ueY06Ei+EjJOX3+6aG7tLpECNTGFJG
	 EzGweOx0n63dA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Shuah Khan <shuah@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, oliver.sang@intel.com, lkp@intel.com, oe-lkp@lists.linux.dev, linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] selftests/tracing: Fix flakiness in trigger-hist-poll.tc by waiting for task exit
Date: Fri, 11 Dec 2026 17:10:54 +0900
Message-ID: <20261211081019.65108-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Commit c5c413534d40 ("selftests/tracing: Have trigger-hist-poll.tc use
sched_process_exit") changed the target event from sched_process_free to
sched_process_exit to avoid timeouts under CONFIG_RCU_LAZY.

However, sched_process_exit fires inside do_exit() before the exiting task
completes teardown and before the parent shell reaps it. When poll unblocks
upon sched_process_exit, checking whether /proc/${BGPID} exists immediately
after poll returns causes a race condition between poll exiting and the
parent shell reaping the child process.

Fix this by waiting for the background sleep process (wait ${BGPID}) and
removing the fragile /proc/${BGPID} check. Checking whether the event was
logged in the trace buffer already verifies that poll did not exit before
the event occurred.

Reported-by: kernel test robot <oliver.sang@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202607161651.ab0a5bf6-lkp@intel.com
Fixes: c5c413534d40 ("selftests/tracing: Have trigger-hist-poll.tc use sched_process_exit")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Remove two stray trailing newlines at the end of trigger-hist-poll.tc.
 - Rebase onto v7.4-rc6.

 .../ftrace/test.d/trigger/trigger-hist-poll.tc       | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/ftrace/test.d/trigger/trigger-hist-poll.tc b/tools/testing/selftests/ftrace/test.d/trigger/trigger-hist-poll.tc
index 04eb8546fc07..4c3953233c93 100644
--- a/tools/testing/selftests/ftrace/test.d/trigger/trigger-hist-poll.tc
+++ b/tools/testing/selftests/ftrace/test.d/trigger/trigger-hist-poll.tc
@@ -38,11 +38,7 @@ BGPID=$!
 ${POLL} -I -t 4000 ${EVENT}/hist
 echo 0 > tracing_on
 
-if [ -d /proc/${BGPID} ]; then
-  echo "poll exits too soon"
-  kill -KILL ${BGPID} ||:
-  exit_fail
-fi
+wait ${BGPID} 2>/dev/null ||:
 
 if ! grep -qw "sleep" trace; then
   echo "poll exits before event happens"
@@ -60,11 +56,7 @@ BGPID=$!
 ${POLL} -P -t 4000 ${EVENT}/hist
 echo 0 > tracing_on
 
-if [ -d /proc/${BGPID} ]; then
-  echo "poll exits too soon"
-  kill -KILL ${BGPID} ||:
-  exit_fail
-fi
+wait ${BGPID} 2>/dev/null ||:
 
 if ! grep -qw "sleep" trace; then
   echo "poll exits before event happens"

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
