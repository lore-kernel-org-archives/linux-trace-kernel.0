Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609106;
	b=Jv+n/UPt29vL7GTiONx4pRyKMehPEph3i0w2KvDLWP3iHNK/e1LASxJ2MQa8Oy2XcF5q
	 sysTb+Oug9OpZ1PY5dfwycKlYg+29bSdmTNSm2NrfCwTg34gAsMN+OzVWla+I+OdR1pRO
	 nfQ8xVkCJGwJsld6/nmMIf7BpynrrQYrKtT/hIy7ahjjyWfd4eL+euOnXETpemZblCcMO
	 iutIIQAP5TvHJA6yqKBap6DtqPR9o09npAJxuSxYovPLK3mfoBnlUFCswNkfJIqQ33YMw
	 mGXZy+uIc2N0gALWclLbb0ndxUDsJ7t22ro/h7qwFUUHo8JwEBplwRoZqrq57yPxglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fFMb8f1M/+dOrhjgITVZqWi0JRrx5kRG9llRsN5RoE8=;
	b=Trd8pFUjOQRQiUF5hQCCTD2lrqnHruEWWXgB1llE42Cp/r7I16Tp8j79W/AWCzCV5dRO
	 MzexQkSOB7Cf5u/PyvSeS5xQnQFXT47tDMjgIRfV8Gn3wlWbsfbqXnrR6YHFZjIY20mS8
	 tU+MPta4cEH8biH77TuWDzw4VTw8foZ/55MATQnYBcj27k69eBvWfviIqvciVYnUpP0Kg
	 diepCgpWw8MRK8/fs9PT59VOa/ULCbDy/20BYO3a0HYi8w1Y3e+DH6ANoIVkqaDJoFP85
	 TgkWV7TwUuZxAEfGlt7DeG5qLEjyzUUP6/Hv6n4OgW5MEBXbM+YiE3m3T8K8fMUlC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbkxtLtV;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99CC606A683
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99CC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbkxtLtV
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f077d20b47so446587b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609105; x=1799213905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fFMb8f1M/+dOrhjgITVZqWi0JRrx5kRG9llRsN5RoE8=;
        b=hbkxtLtVRdrTaL7O2AFVT7vPBD6xIlkh3pCRebSa+QXIYlmRGqSPXuRbeCvGIlKRB/
         he5N5N9F33/KirbWQGhNJsUzQbxgsMLIxIEAVyjTTYfSf0MMDeWrMgJMjYEYhI5FIZPj
         ykDc+Z8QXmXSWhZJFryTNV745adCPiCG39vo3QJdBgYuOTxxeoBQFpkG7ffQv3skO2Y8
         oGQu+vhjdRNcoBOWnZTo4BMwrGY3qV08TCe9Zt7TF/CLuAdoE9pq8NJJynw8zJmx/ZFL
         Dd2ydALWC6PA4yM9aF0qvps/po4CpIeJiwcpxBfAU5P1z+PdeYNdZnWmgBc8oykCw4Ed
         mxZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609105; x=1799213905;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFMb8f1M/+dOrhjgITVZqWi0JRrx5kRG9llRsN5RoE8=;
        b=cYE76kWbFG+me8Tk0CQ4eQ2FEEbA2B88/ICptboNKQvwhdDUxLU45fP4o5UpggYy+c
         G2P12NugVLFMh2kLT6CDSwCG5ZEXtN6GHPG/kY0Bi/YPxb9otY+1I25NxCURDQqZl/NA
         VDgbyGlbFljG9b8MOyn3AKYJvuOHP3wciA5kgWAU73hEQGRTd7Pq/kv/aB47z6MG3KqC
         BTgvypqLVelNgTWEDfZyr1fHlimQXGlqGoqiE1oa9m5tTvhpU4q+dnViOV3xKKsDF38x
         6EhXwEN2n+OERJQRKuOX1cz14a5VkatjjQpvHNZNXbC7jHOYPBEobDu9Ty0wMo5DAin4
         z0mQ==
X-Forwarded-Encrypted: i=1; AL+hErG26ZmoiOMjDcV6g303SsXSj1fVkaU7arQvgc7EmtcBB3YQCxnS0CoJ/ayGt4x6YwbyDhL4AvodVQwhD39+hyEK4xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHiflYCbLJVd0+/qTRdE1En/aPQBfj3E4OqlTRF01p1I/cLFhm
	lAt52BWHl5rfJlrr8eExcyfbweTgzJR/ACFljWqAfl79tHA9W7g4XvLp
X-Gm-Gg: AZFdTZeMYQEHyGAf4lvulIHosLI8xpKGZpnyY/T4P7GtsIAczgukcCkdEbB0l0I0dV2
	W91EUvmRXHIWOYPAus/tDw44y+WHwuAV2r2otBiI4/j0KjkljARnGqSwfQUHw1HypsT0XZha0ik
	yyVqz+3Gxux1h/BMVcpwn8XrfWI0D/rqJYwKMgA+InSpsTsDWxe2HTMC1yaAZk5IQaXz9XN626V
	MSLIZFlnTv4Isj8AfPcApgqi+E6SSgInHpqpL+GvzhHfGvA79XBWlQscZxLCNB/twiWyXEK+XUI
	I5XALDefEQAnnEv9LqLADAJPPqz/ddmdjUyngw+UjmFnUCxpAgjeM933RxXjARyppbkQPPTbqZx
	vpXwAVIJXyEU20nddA3Ed1gJChysNaX3AHJQw1KcPJD3tZ9QYtgdDczKIrDvdKGoESugGctiK+E
	TaWKCFF4dgvuUO5GHyTJY6eETU9sTudPqgRu45k6vwxakGUR0Lkv8mlS/uEFYJCOGg274QN6uik
	Tqjuq066SU667Kyc4dY4ckzHMHk7f4cPAgbc3/J8CQliQtRtNleWzh13btYZJ+UwSdKKxXfr0M+
	5ISV06LT4bAUxClR+vOVeuAQdKjpDuy3O7UP8MnoEKDs2lqw57J+QE1NrNhJaZui1JJefsE=
X-Received: by 2002:a05:6a00:f09:b0:8f2:23ec:3cc9 with SMTP id d2e1a72fcca58-8f274c0746cmr33914198b3a.1.1798609104939;
        Tue, 29 Dec 2026 21:38:24 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm23692561b3a.30.2026.12.29.21.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:38:24 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [BUG] perf probe: heap overflow in the "$vars"/"$params" expansion when a scope holds more than MAX_PROBE_ARGS (128) variables
Date: Wed, 30 Dec 2026 05:38:11 +0000
Message-ID: <20261230053811.1289-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

perf probe overflows a heap buffer while expanding the "$vars" and
"$params" meta arguments: copy_variables_cb() appends one perf_probe_arg
per locatable variable of the probed DWARF scope into the fixed array
that add_probe_trace_event() allocated with
calloc(MAX_PROBE_ARGS /* 128 */, sizeof(struct perf_probe_arg)),
without ever comparing vf->nargs against vf->max_args
(struct local_vars_finder carries max_args = MAX_PROBE_ARGS since
7969ec7728ba, but nothing reads it). expand_probe_args() likewise
copies normal arguments into args[n++] without a bound check, while n
accumulates across all earlier $vars/$params expansions. Any probed
scope with more than 128 locatable variables -- or a definition with
enough repeated $params arguments, each re-expanding the same formal
parameters -- writes past the end of the 5120-byte allocation. The
command-line arity check in parse_perf_probe_command()
(probe-event.c, "argc - 1 > MAX_PROBE_ARGS") does not bound the
expansion.

With a perf built with libdw (the analysis path is stubbed out
otherwise), target any binary with debuginfo:

  # target: bigfunc() declares 300 locals at -O0 -g
  gcc -O0 -g -o poc poc.c
  perf probe -x ./poc -D 'bigfunc $vars'

On an ASan build of tools/perf from c44104f3642d (v7.4-rc3-803) this
reports:

  WRITE of size 8 at 0x522000002d08 thread T0
      #0 0x630e62179fad in copy_variables_cb util/probe-finder.c:1215
      #1 0x630e62192a25 in die_find_child util/dwarf-aux.c:596
      #2 0x630e6217abe4 in expand_probe_args util/probe-finder.c:1266
      #3 0x630e6217abe4 in add_probe_trace_event util/probe-finder.c:1340
  
    allocated by thread T0 here
      #0 0x7b7231ba6340 in calloc ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:77
      #1 0x630e6217a914 in add_probe_trace_event util/probe-finder.c:1334
  
    0x522000002d08 is located 8 bytes after 5120-byte region [0x522000001900,0x522000002d00)


"-D" only analyses the definition and prints it, so no probe is ever
registered and no tracing filesystem is involved. Repeated "$params"
trip the same write (same first frame,
`perf probe -x ./poc -D "pfunc $params $params ..."`, 128 times, on a
three-parameter function: 384 entries for the 128-entry array).



Patch below (against tools/perf); it bounds both write sites:

The second check is not redundant: a scope with exactly 128 locatable
variables fills the array without tripping the callback check, and a
normal argument after "$vars" would still write args[128].

With the patch, the same commands fail cleanly with
"Too many variables (> 128) in this scope." and
"Error: Failed to add events." (-E2BIG) instead of corrupting the heap.


Tested on c44104f3642d; master ec4bfec84a86 (checked 2026-12-30) has the
identical probe-finder.c. I can send the target generator and the ASan
log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: 7969ec7728ba ("perf probe: Support "$vars" meta argument syntax for local variables")
---
 tools/perf/util/probe-finder.c | 11 +++++++++++
 1 file changed, 11 insertions(+)
diff --git a/tools/perf/util/probe-finder.c b/tools/perf/util/probe-finder.c
index f3f9a15..dbd26e6 100644
--- a/tools/perf/util/probe-finder.c
+++ b/tools/perf/util/probe-finder.c
@@ -1209,6 +1209,12 @@ static int copy_variables_cb(Dwarf_Die *die_mem, void *data)
 	tag = dwarf_tag(die_mem);
 	if (tag == DW_TAG_formal_parameter ||
 	    (tag == DW_TAG_variable && vf->vars)) {
+		if (vf->nargs >= vf->max_args) {
+			pr_warning("Too many variables (> %d) in this scope."
+				   "\n", vf->max_args);
+			vf->ret = -E2BIG;
+			return DIE_FIND_CB_END;
+		}
 		if (convert_variable_location(die_mem, vf->pf->addr,
 					      vf->pf->fb_ops, &pf->sp_die,
 					      pf, /*tvar=*/NULL) == 0) {
@@ -1256,6 +1262,11 @@ static int expand_probe_args(Dwarf_Die *sc_die, struct probe_finder *pf,
 			vf.vars = true;
 		else if (strcmp(pf->pev->args[i].var, PROBE_ARG_PARAMS) != 0) {
 			/* Copy normal argument */
+			if (n >= MAX_PROBE_ARGS) {
+				pr_warning("Too many probe arguments"
+					   " (> %d).\n", MAX_PROBE_ARGS);
+				return -E2BIG;
+			}
 			args[n] = pf->pev->args[i];
 			n++;
 			continue;
