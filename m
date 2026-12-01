Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089794;
	b=dvlYmcgM1JPCMUg4CHiX8pm6xJTxZzL5dNk/2qrU6OywyO84sSNPAYOpzkh58AqGqmPj
	 AvvgoePh3ZwmU/tVPUvhhO1Lts4TJcd1A8C6efqQSyFnPKJdNsN6L9qbDbCl5WDCIVRMB
	 c4oc9LE0heXAWVlWrlMhe9kW+Qtv0XIa5VZvstGPGYZaV63RiURQQi9VervtjlmNcIAqy
	 qnBunnj+tMDdBLtLeRrvxQcyi06ppx0lXmWVdAb4zJQV+jvydLjyVbxp80CP1EJejyZJx
	 3XELdrZRQo4EEEkP+N7H5nLGREkaL+bbP57yrHQrrZoXy7qui3I3Nz0UVXM9VyaoMZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q9aopq+zbd37HcoMoxZXtMtFDAOe8oT/rveFV7EzVeE=;
	b=ic8/s44WjJgdGxn2dLVXtmtpFiah/vJQ5ZaagnfXRfsjiH/l5vT+WvBOO+cDoiATwm1s
	 +2dRvwfFw4ozzd8KHz53V/+xoDllHN5CloT7VTbczO5y/AB8rpqeoltnkYIh3bB2FRIQw
	 R7H/7GnOwFAiE/wVUeBzJyycqXVl0GKxt4gZxBix1dJnKQw1iPOvPF30vOcXNt/fkkMuo
	 E/VJjweEaIPvSs+TzSt4tuVaM1JywxNhmfdztONnvB6jE1QM+RcOLJ1BP9ziXpoO6FZoW
	 ZLZbG+zK5AgUo5dFJ+Dvpw6mlPZ3y+/j0nlfcrI7h0xbLW2AQXThaCz98PDwGJHR0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR3Y18Y3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A82606A327;
	Tue,  1 Dec 2026 01:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR3Y18Y3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F6661F00897;
	Tue,  1 Dec 2026 01:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089793;
	bh=q9aopq+zbd37HcoMoxZXtMtFDAOe8oT/rveFV7EzVeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WR3Y18Y3a5naIe27G7S8cP+tmctnpa8XaWcDJFp/YvHvFvGJd8XyB2MsXCbDd3tAE
	 /jhDLhWTov324Sj8tJw7u3Ui9bfxktyMuzxanMSsip8OxsrUTkZ+rQnvcBjALZGuiX
	 nLik3C1ThDeRfZfrtKY+vUlwgJYPUEA8MTVfARd4Aimpsn+TMfzef+fPX7iYpVpoHN
	 qR5LKDOX0QbV0F+aNlHOHzoYFmjeOBMtsof0w6Y7J+cVl3gtMvanqjwcCzD3i87qzM
	 /jFY051yNrNIWDMaZ4RB2vTimNWpkexab7Gr4eQJ76nhSLtMwCzGeT2OVw1LImeZHX
	 Y0ZE9rGgBK5Og==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v20 04/11] tracing/wprobe: Add wprobe (watchpoint probe) trace event support
Date: Tue, 01 Dec 2026 10:49:50 +0900
Message-ID: <undine-1796089790860732475-641475f6dcee7fd5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-216236@kernel.org>
References: <179480675130.38065.3086970856119381693.stgit@devnote2> <179480679855.38065.12988926948228161902.stgit@devnote2> <sashiko-outbox-216236@kernel.org>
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

Hi,

Thanks for the review!

> [Severity: Medium]
> Can calling parse_address_spec() from trace_wprobe_match_command_head()
> trigger a lockdep warning and race on trace_probe_log?
...
> In addition, parse_address_spec() requires kallsyms_lookup_name() to succeed
> even when matching a symbol-based wprobe where only tw->symbol and tw->offset
> are compared.

Indeed. OK, I will update `parse_address_spec()` by splitting it and
introducing an internal function with the `__parse_address_spec(..., bool
is_match)`.

When called from trace_wprobe_match_command_head() (is_match == true),
it parses the specification syntactically without calling
trace_probe_log_err(), kallsyms_lookup_name(), or
trace_wprobe_is_valid_addr(). This avoids accessing trace_probe_log without
dyn_event_ops_mutex and allows removing symbol-based wprobes by full
specification even after the target module has been unloaded.

> [Severity: Medium]
> Does calling trace_event_buffer_reserve() without disabling preemption
> underflow trace_ctx when CONFIG_PREEMPTION is enabled?

Good catch! Actually this was visible as "..Zff" in the wprobetrace.rst
example output.

I will make wprobe_perf_handler() acquiring guard(preempt_notrace)()
before invoking wprobe_trace_handler().

> [Severity: Medium]
> Should trace_wprobe_is_valid_addr() check TASK_SIZE_MAX (or
> arch_check_bp_in_kernelspace()) instead of TASK_SIZE?

Ah OK. Use TASK_SIZE_MAX instead of TASK_SIZE so 64-bit user-space
addresses cannot bypass kernel-address validation when invoked from a
32-bit compat task.

Thank you,


