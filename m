Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311441;
	b=Ay742qy4lrOtuCLhw51bjsOb24TGTC8OXcszKSpWGOpyV1Xc88Utahy/KsqtHKmXg+Uq
	 cToySAhWEvN9hKwJ7zdRH66rYi10xiV6MXsiGzbu9HH/MGF5uIXqhI1BlZ6WguupqjfKD
	 k3RhK1AlVjydFT9xn/wK8AcrN5ThjdGSQAdMXWz1Btv+x4DMSvClNPjvhq2d7srQ1jSCI
	 iT6OkEDC2zC9NF7uEmV5waXv3+mcaJg1dxD9qbntGJVP1Ca+OVBE55P+4rueZXn9Rcitz
	 KE5kGeIogO3rci5vg7zsIfFSuXhKPpUaFlHrtzhtaFaJIsVZ055eO5qv/PM6Me6c5YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2NTmE0FeJBSD8lGTkDdG4obVUrJy02emIY9H0rf8CeQ=;
	b=GtovKvvRnAFEtGbal904tera81BrDlYIWCHN3SlmcWYRRgOG1z7vxmxaRGFf7EeSNM2q
	 dnUE2dtxUSDGYkKPpdOSgIp66H8vp2cc3Er9qZixa/qRpjc2vCY7Nynx5rjYaXeQg2YCA
	 Ynu/o1zKD3pxKgKtZPo8a0qM4PgELn1mlfm/fPu2mAPhhVv2YUypsli8jkwbHGV94WnOU
	 S9XgJqhWPpIkNaSkyWQSVE8M5yKc/C0ylW1Vaf1b4VDd7Ry5GygNA1GpPsFw0YOAikrN7
	 krgfKnO6HOO36JbLAzeQnw3XG0s/+4LLqaAlA6NFXesDnVs41e0xyeJJjFb/nSmX8dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE7G8+th;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B22606A322;
	Thu,  3 Dec 2026 15:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE7G8+th
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785A21F0089A;
	Thu,  3 Dec 2026 15:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311440;
	bh=2NTmE0FeJBSD8lGTkDdG4obVUrJy02emIY9H0rf8CeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gE7G8+thfD11Bl4A//ilrMNzAc/+JzACBywB2NnF2rVpN7ND2smEVSXZlr5l7wxQU
	 CIpiYQqyYLXDPaI0zV29u3WnCH5UlEy98WtBIMFwkMPs2hhoBRttJKPM53XcCUGjl6
	 gb5egOW7RuWgWzwIMbLcZLOzYB8huCUAu+LBp71aziJaHIuN1dmTRt0ZuOkLJaMGWg
	 YZjRWLdApqyRTGB6kcjX+SejffeuxKsBcPtE/bl5wk9cbWvKCFzSnaoZGGoVn7Zj8e
	 PvuWbUyYmAi0s8EyoMAPsxCwtE+PaCS4QKCze9ao0Yz+00JAI9jZfZCzKpftmmVDW4
	 vEaGhVV6BBwDw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 1/2] tracing/synthetic: Handle dynamic string read faults
Date: Thu,  3 Dec 2026 15:23:39 +0000
Message-ID: <20261203152350.3832267-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203152350.3832267-1-lee@kernel.org>
References: <20261203152350.3832267-1-lee@kernel.org>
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

Commit 0934ae9977c2 ("tracing: Fix reading strings from synthetic
events") switched synthetic event dynamic strings to use
fetch_store_strlen() and fetch_store_string(), relying on commit
2e9906f84fc7 ("tracing: Add "(fault)" name injection to kernel probes")
to reserve and store FAULT_STRING when a string address faults.

When commit 4ed8f337dee3 ("Revert "tracing: Add "(fault)" name injection
to kernel probes"") and commit 797311bce5c2 ("tracing/probes: Fix to
record 0-length data_loc in fetch_store_string*() if fails") later
reverted FAULT_STRING injection in favour of recording a 0-length
data_loc on fault, synthetic events were left unchanged.

Consequently, a faulting kernel string address causes get_field_size()
to add a negative error code (-EFAULT) to fields_size, under-reserving
the trace buffer entry, while trace_string() casts the negative return
value to an unsigned length and passes it to fetch_store_string() and
write_synth_entry(), corrupting the ring buffer.

Skip non-positive lengths in get_field_size(), record a 0-length
dynamic field in trace_string() when fetching a dynamic string fails,
and print FAULT_STRING in print_synth_event() when a dynamic string has
zero length, matching trace_probe.

Fixes: 4ed8f337dee3 ("Revert "tracing: Add "(fault)" name injection to kernel probes"")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase cleanly onto trace/fixes and include ahead of patch 2/2
   (unchanged from <20261109155758.3330810-1-lee@kernel.org>)

 kernel/trace/trace_events_synth.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_events_synth.c
index e2870212e58d..8492a5f285c4 100644
--- a/kernel/trace/trace_events_synth.c
+++ b/kernel/trace/trace_events_synth.c
@@ -376,7 +376,9 @@ static enum print_line_t print_synth_event(struct trace_iterator *iter,
 				union trace_synth_field *data = &entry->fields[n_u64];
 
 				trace_seq_printf(s, print_fmt, se->fields[i]->name,
-						 (char *)entry + data->as_dynamic.offset,
+						 data->as_dynamic.len ?
+						 (char *)entry + data->as_dynamic.offset :
+						 FAULT_STRING,
 						 i == se->n_fields - 1 ? "" : " ");
 				n_u64++;
 			} else {
@@ -438,11 +440,20 @@ static unsigned int trace_string(struct synth_trace_event *entry,
 	if (is_dynamic) {
 		union trace_synth_field *data = &entry->fields[*n_u64];
 
-		len = fetch_store_strlen((unsigned long)str_val);
 		data->as_dynamic.offset = struct_size(entry, fields, event->n_u64) + data_size;
-		data->as_dynamic.len = len;
+
+		ret = fetch_store_strlen((unsigned long)str_val);
+		if (ret <= 0) {
+			data->as_dynamic.len = 0;
+			(*n_u64)++;
+			return 0;
+		}
+
+		data->as_dynamic.len = ret;
 
 		ret = fetch_store_string((unsigned long)str_val, &entry->fields[*n_u64], entry);
+		if (ret > 0)
+			len = ret;
 
 		(*n_u64)++;
 	} else {
@@ -522,6 +533,8 @@ static __always_inline int get_field_size(struct synth_event *event,
 			len *= sizeof(unsigned long);
 		} else {
 			len = fetch_store_strlen((unsigned long)str_val);
+			if (len <= 0)
+				continue;
 		}
 
 		fields_size += len;
-- 
2.56.1.911.g883d8bcb20-goog

