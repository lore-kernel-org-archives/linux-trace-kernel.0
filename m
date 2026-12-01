Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135362;
	b=gWTx123i+5xK7aY1IEd3iiXfFSzYzeREKOavRHWLHL//cWAAzJlm071DoChzN08vhqZ/
	 G3yZKBmm8fHDYW3fBz0bUYcG66pyypSnGU6/W0OwaERlh3/KCMxvhzPS3om66kt9TdsXc
	 IwcO7M792eopP6XPASjL25K8mmM7zHDAde3tQ2O5VogYcXVYJQ/qTEqHw25pH6nClL6lv
	 8Kjj0vwauyduCLZ7Tr8461HldBReTONxbNf9RkmeVbZAq6GmSCITHOQnpaMck58tPBwCu
	 fKmqPbxzzwotZCsZ32UHHRiBShDGpzHJEarRDvyy97AU46UbDgac6oD82iLHGLdmZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1P8WKS5vn2p6JAP67/EfXv0OHVFRtYPXKNO2t/A758s=;
	b=i+nMx76zMReBLoaOsf7uVu0IMMqTCxqLoKV9oIjwCw0OvCmgcVbBnodC4rW8kTptn3kq
	 qRVdYmIGisHhHJViM7+Y8oQ3wQtPMPQzwMQWI3mSG+Iy/MLeTnqxYq1kTm72drJogKizG
	 otMG3bDb6AiwPf6//lk411iQD9sL47VfBZQA4HnXbGqWcpealCSDxmj6tOEz1nZRSEo7M
	 xxm+W807UljUbcb7cVEzeca8qiSH6HtHbi97CxXOg0GmcKsSktA8FZ5zQjT1kBkwjsX7q
	 JETXSRSqrTD5Y3oRW1STMK4exHmdLRXGiF0cMRnkboihkLCp5DrwDBqyyye9U7fVYMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/aUQctr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535C2606A327;
	Tue,  1 Dec 2026 14:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/aUQctr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043641F00927;
	Tue,  1 Dec 2026 14:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135362;
	bh=1P8WKS5vn2p6JAP67/EfXv0OHVFRtYPXKNO2t/A758s=;
	h=From:To:Cc:Subject:Date;
	b=L/aUQctreup/QCq53oG6u1FYx/yRKodU0WcQo/lV5JeWYBc+tf8YbJo8Ntox+519h
	 Tl0z1id05Yiw67YYv06TvMng6c5YRtdZzUlOhs8HARvR1HoNDiIEmy72HdIJwSVcfV
	 GBYhFHC3yoZZRHImiU+NS/aWp6heZTsiIVYuYfbf1uWXhS/venegSYd/vpbBhFgNX7
	 VYpdGrpfxQdhLvami/DMVpYai6/TqrRidnX/6MITIBlwMYain9hNdOiMme45qTEe5i
	 z+/oHtjq5fKzIFOyziaZ6X9YouMC5T5IzXg3UHzIDHu7yviJOqsC/TlV7HcsYI0Gzh
	 pdHKfw1uILjOg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Tom Zanussi <tom.zanussi@linux.intel.com>
Subject: [PATCH 0/2] tracing: Harden synthetic event string validation and copying
Date: Tue,  1 Dec 2026 14:29:05 +0000
Message-ID: <20261201142918.1849179-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

These two follow-up patches harden synthetic event string handling on
top of the pending read-fault fix ("tracing/synthetic: Handle dynamic
string read faults"):

 1. Reject non-string histogram fields (scalars, constants, and raw
    FILTER_PTR_STRING pointers) when matching synthetic string fields
    in check_synth_field(), mirroring the stacktrace validation fix in
    commit a244c241593b ("tracing/histograms: Reject non-stacktrace
    fields for synthetic stacktrace fields").  Note that syscall
    FILTER_PTR_STRING fields (such as sys_enter_openat's filename) are
    intentionally rejected here because user-controlled pointers can
    carry arbitrary kernel addresses into fetch_store_string(); passing
    them as u64 and reading them with a :ustring eprobe remains
    unaffected.

 2. Eliminate the TOCTOU ring-buffer and perf-buffer overflow in
    trace_string() (reported by Sashiko) by measuring each dynamic
    string once during the sizing pass and bounding fetch_store_string()
    to the per-field reserved length.

Patch 1 applies independently to trace/for-next; patch 2 is based on
"[RESEND] tracing/synthetic: Handle dynamic string read faults".

Cc: linux-trace-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Tom Zanussi <tom.zanussi@linux.intel.com>

Lee Jones (2):
  tracing/histograms: Reject non-string fields for synthetic string
    fields
  tracing/synthetic: Bound dynamic string copy to reserved length

 kernel/trace/trace_events_hist.c  | 11 ++++--
 kernel/trace/trace_events_synth.c | 66 +++++++++++++++++++++----------
 2 files changed, 53 insertions(+), 24 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog
