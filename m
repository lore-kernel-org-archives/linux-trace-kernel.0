Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291601;
	b=UEEyD6B1w0U+67I2JAyJNl5cqgl+EpXCKQuapv6LEmCmztnaSRMQUk/RmT7HbzO1hZ9+
	 dkB03jczMRb4lTTlxTk6bQfdknZptup6UWitV5NimV6aYUVdVe5PVb9ofYPBAEK+AnsUb
	 OF8FbBmlP6x7+K0Qh4fC7Wxk9DIFiR2mpFc2s3RMOTqU+EWrLMX6A2KH1GJh+3pbdzlyV
	 hICmCCSHkSJ4IqAivgKqE94aAJfpsVbeWaCEyoRBFgQE1NVjiiTujjh27367347T3X6GE
	 JImdNwGF+3cxQOMS8uY4iyOmIlX89GrBTPE5wSeii75vGE6GhHKeTAuIA7ZVAaviPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
	b=pf/YckBXxF2J0ZKdaaIxZWNEVGIEVBr6DG2toGcZXPLdEEc52mEsAdAkcZfeRKW8Wf9G
	 4CXdQvMjnfwvHdtzwYYFnS43u0Ko5psxohK68Lwqds1GNAKlnNRQPrSPAr4TVGPBXlqin
	 Z8f+e3y9g0LHu7TxhHBhkrYCKumejJcGUAmp/C+iwuLM4iAhCuVOWJ7f0edwDA4W3rHAU
	 orBkT1nDCMZezCRKU0pCc1RujRahmDjfzv6M4ybK2rcO/ILi2cYzt7NWHpp+4EjwFG9mW
	 azKzq9p6JuKkE8um6+hRTLqu6x7L26/kTgKYp782qF5TchttiJJyUXwfyu63TpFtukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Jh6yI/at";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22785606A6BB
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22785606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jh6yI/at
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso116988eec.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291599; x=1797896399; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
        b=Jh6yI/atUb++tHdtfEygAuHvz+kTXonBS0PbManXx4IgY+o9sHc0gx+jtgkfHLrBZR
         6ckOJOrTnnDpwvk3tQfJ2/XNI3tuHgQyT3lqLNj3k249/bj9XUFIHgQLzMuwSqCkUayz
         h4oJybvBFSypcs/x1WvN5Bkmc3UBdzQcCOU+eaN9yEOoXPbrjjMnJI+/FumY7t9ntpWN
         g8reypRk4EjvK4iZjmAWbAiWvW46aYrSmb62+CBBHAIg12YIq533FVa6KuHBlPcImwbC
         g5y0/ZuO6M1FwyDQvotR4c5281IJN2S9xzqHyyPGj9T6qqJ36HR0ffs9uowVMmXoJDiU
         KWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291599; x=1797896399;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
        b=SI70lwyeLb22QprTiVIAkcPE1awpoHreicivxUZMVdtyfboPEqfVwA7bHjk4sTlKQK
         WoJkh8ByEO6WUkXwwA14dvfnP0+4VoXMcDl4kFP0V3sOmraC/q5IzaCCQfbGuCuQLmL8
         M0bc/OGWUpxCT2C5s0aIUFgDuIgiX9FQiRfP1vwIFHnb3j1bt9oE9nKM8drqbMu8bXyi
         zJFfMGa+5vcU1qH1koLz7cG7Yd69FvpymNTQizVspkhmXpRDdiXAg9ptkmu5al2m3flr
         DAHHri/B4ZzU4IjSvnVQ8bzC1wIXjap+ssZc6PeWIoQ5QD7EDhhPGk8DbxHpXX6qUYpy
         TEjw==
X-Forwarded-Encrypted: i=1; AL+hErFRRLNlywL7oYI0WyY5KeQOIThoyvE8iiVGppbzf8ciyMq1jwv69zo3dgYrvx4B5deQCjxLcscC18SXTc233+5TRMo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TP2nNutwo34O2mDQBMZk4Uj2YP0+JlxKgR8rANF/AQxM7W/TC
	6cpcc0ZBVLY5UBYmzMxFmHImJbOto9qI2natz3PypJmfBhXBNqgZ7KMkQKkD6yin3sUUfIdHZXL
	xkuwuUfrmuQ==
X-Received: from dloo7-n2.prod.google.com ([2002:a05:7023:a47:20b0:1b6:2cad:1916])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbd1:20b0:19a:20d3:a3d6
 with SMTP id a92af1059eb24-1b6250e5d46mr5296742c88.1.1797291598915; Mon, 14
 Dec 2026 15:39:58 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:28 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-11-irogers@google.com>
Subject: [RFC PATCH v2 10/11] tools/unwind: Decode DWARF CFI in target
 endianness in verify_unwind
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

kernel/unwind/dwarf_cfi.c defines native-endian cfi_get_u16/u32/u64
using __builtin_memcpy (guarded with #ifndef).  When tools/unwind
compiles dwarf_cfi.c verbatim into verify_unwind, running on a host
whose byte order differs from the target ELF under inspection (such as
an s390 host verifying an x86_64, aarch64, or riscv64 ELF, or an x86_64
host verifying an s390x ELF) causes dwarf_cfi.c to decode multi-byte
fields in host byte order instead of target byte order.

In tools/unwind, introduce host_set_target_endianness() and provide
overriding cfi_get_u16/u32/u64 helpers that load the value with memcpy()
and convert it from little- or big-endian, selected at run time.  Set
the byte order per file from the ELF in verify_unwind.cpp.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: moved the kernel/unwind/dwarf_cfi.c #ifndef guards into the
 core interpreter series]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/dwarf_cfi_host.c  | 38 ++++++++++++++++++++++++++++++++++
 tools/unwind/dwarf_cfi_host.h  |  8 +++++++
 tools/unwind/verify_unwind.cpp |  1 +
 3 files changed, 47 insertions(+)

diff --git a/tools/unwind/dwarf_cfi_host.c b/tools/unwind/dwarf_cfi_host.c
index abcda641a14d..25e87e8e6310 100644
--- a/tools/unwind/dwarf_cfi_host.c
+++ b/tools/unwind/dwarf_cfi_host.c
@@ -6,6 +6,7 @@
  * direct kmem noinstr path.
  */
 
+#include <endian.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
@@ -16,6 +17,43 @@
 
 static const struct host_vma_seg *g_segs;
 static size_t g_nsegs;
+static bool g_target_le = true;
+
+void host_set_target_endianness(bool le)
+{
+	g_target_le = le;
+}
+
+/*
+ * The inspected ELF's byte order may differ from the host's, so override the
+ * native accessors of kernel/unwind/dwarf_cfi.c.
+ */
+static inline u16 cfi_get_u16(const u8 *p)
+{
+	u16 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le16toh(val) : be16toh(val);
+}
+#define cfi_get_u16 cfi_get_u16
+
+static inline u32 cfi_get_u32(const u8 *p)
+{
+	u32 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le32toh(val) : be32toh(val);
+}
+#define cfi_get_u32 cfi_get_u32
+
+static inline u64 cfi_get_u64(const u8 *p)
+{
+	u64 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le64toh(val) : be64toh(val);
+}
+#define cfi_get_u64 cfi_get_u64
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs)
 {
diff --git a/tools/unwind/dwarf_cfi_host.h b/tools/unwind/dwarf_cfi_host.h
index 55676bc880b1..718be7093ab7 100644
--- a/tools/unwind/dwarf_cfi_host.h
+++ b/tools/unwind/dwarf_cfi_host.h
@@ -34,6 +34,14 @@ struct host_vma_seg {
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs);
 
+/**
+ * host_set_target_endianness() - Select the byte order used to decode CFI data
+ * @le: True when the inspected ELF is little-endian, false for big-endian.
+ *
+ * The ELF under inspection may differ in byte order from the host.
+ */
+void host_set_target_endianness(bool le);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 5bdfe0e04b14..0cc8d364e5b7 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -600,6 +600,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		errs() << "Unsupported architecture in " << path << "\n";
 		return 1;
 	}
+	host_set_target_endianness(Obj.isLittleEndian());
 
 	StringRef eh_bytes, eh_hdr_bytes, orc_bytes, orc_ip_bytes;
 	uint64_t eh_vma = 0, eh_hdr_vma = 0, orc_ip_vma = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

