Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311434;
	b=XVMSezsxYo0R8jls1TbI6bBj9kt3F9+w7An5OMtEuSBOfAF6xZJvM3hQi17T51dTelDW
	 MDAoILKVNGeCM5C0Gavlkck1yp4om+95Xd2X0bsRGOyA5Oi8g2eWqIdXuMIPlAI8SbXGJ
	 cZjJVzPFMazzRilFYZUnY+HHitVe6iWKwXrAcc0FRi+4Js+JZ26Zf2S8qH5qrM9P9YUUC
	 LDrUr94gC1OXVrCeDZoQ04V6LqZhJDYw2Pd4DNBCN6CnpWJTy4Trh6pvZOM+5okDvIqU/
	 ucdGAGHiTJR1OBU12j1jFP7vL368+99lGzUs5aUWH++51O4KVkAksMmzNijMJ3LdCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U47S9mMMVvDcLJhdLbYrysBs2P2Mriu1jrWjq9uSb50=;
	b=ipuNITcQlN0udRf/9ju4VFcsX8814aDxA1YrqQDkkzobLcnqfXSEkenBKSAljWw+XcKN
	 4MFMRwJjrKAqTway1aOMMdTSGWT6kU31LVpLW3SZ5DaicWdZZISt/w2thIjQb9DKa0Lq+
	 lvw9DNKtV20NdN6x5Z6JQEYZNFoJrpZPUJ6J1TL/ZHpg1ssZZuGHMWQhE7RTSti7zdDIv
	 C2Df4v9d/O176aHsisOAqVTbrOfO3ItqGd3zW4CjCnQzr52DvWUFvJsBvvPShsd6o2/lG
	 v/azGGXxezGySUuWyJWi7UcekgrcUMRHLlnZ5kwbH8ukXyRSk97kanvrg12fX1XmxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di9Dvj3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6500606A338;
	Thu,  3 Dec 2026 15:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di9Dvj3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0191F00919;
	Thu,  3 Dec 2026 15:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311434;
	bh=U47S9mMMVvDcLJhdLbYrysBs2P2Mriu1jrWjq9uSb50=;
	h=From:To:Cc:Subject:Date;
	b=di9Dvj3VnYWDTOBus0Klb+OZIhDDOMgW6jt3wh0CBTwkhS6nh0zftNEZegungteaA
	 FjL/V/A1nJ63xp9ABXzxmw5J9L79eA7KRVvBcbUmuieoEeWv6ujXT9m19xzeJVeXl9
	 FGy9/4yMjdHRo36JCtmvf5f9qDdszp6I/fcrl9QpP2FekbEjta+EbxnjznOJB3FHA5
	 3iMbBsmF8LcWu5AFYtzbMTdpEYA1Xxwkx6z4HHbibbzWilQPSvnCwNq0iPjIixsSAK
	 GgXplaxSt4+pcUIkE+SBmsXDqVC7n8T4M0cjdH0ih+zIpP+6WlKZs3rcyfHR+Gvk4t
	 6q8bpdRphfudw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Tom Zanussi <tom.zanussi@linux.intel.com>
Subject: [PATCH v2 0/2] tracing/synthetic: Harden dynamic string fault handling and length bounds
Date: Thu,  3 Dec 2026 15:23:38 +0000
Message-ID: <20261203152350.3832267-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

This v2 series is based on trace/fixes (which already contains
"tracing/histograms: Reject non-string fields for synthetic string
fields" from v1 as commit c7868604fda5) and includes the pending
dynamic-string read-fault prerequisite so that both patches apply
cleanly together:

 1. tracing/synthetic: Handle dynamic string read faults (previously
    sent as <20261109155758.3330810-1-lee@kernel.org>)
 2. tracing/synthetic: Bound dynamic string copy to reserved length
    (reported by Sashiko)

v1 => v2:
 - Rebase onto trace/fixes and drop the already-applied histogram patch
 - Include the pending read-fault prerequisite as patch 1/2
 - Eliminate the duplicated ternary operators when passing dyn_lens[i]
   to trace_string()

Cc: linux-trace-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Tom Zanussi <tom.zanussi@linux.intel.com>

Lee Jones (2):
  tracing/synthetic: Handle dynamic string read faults
  tracing/synthetic: Bound dynamic string copy to reserved length

 kernel/trace/trace_events_synth.c | 63 +++++++++++++++++++++++--------
 1 file changed, 48 insertions(+), 15 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

