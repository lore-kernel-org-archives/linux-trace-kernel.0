Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533790;
	b=TbIDlDJXHr8QE3z17Jc0Spn9nYPCQxquQpgeulGAGtdd8jvvbP/wGVrvNt2Rt5lyfUYc
	 4RrKotbBMXjCnhKxXaV5mT3G/8p70tOn0aphJRzKhNaOOlI+HzmkL3mcZ6mK75uuwKize
	 GClNpcBZ7jGcCQdcAfh5ERdbCQLssucNxECt22O6K0OyjfGpn9DC8lcgZrn5FG4IPDj12
	 ppSv74DcJxFwyOxNIbomsG8ecGMQ0jEf3b4+xd5bx8f+YdjqiwUUEsuP6PjvImE8JSa7d
	 GbXN5Xw9La32r2+Rus9P+h4wyp5WOUR3gJ/Y98PcY1+Ljz/qdrvL+WgfDdsqwFORISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
	b=VTKqZHp8hgVe6XhRuC1tKkMgBcHcLS4LCyjhwQ4hrAEfCW3pz3iqRhHn8B8/OGIOK8D/
	 bSrRKjbMtFHaTdMIathBqiJ8zwfdtcLTKJiI2cNl1lVcyiUFAHPnSKz4I77nEAgBFHa3J
	 hkuJvZVosbOrZBGGkd8svsKSr/T7j2efMTjCYJVscfdlNQACqzuBupxGxG6pfrktaCvIr
	 /S/uJvUU/xgBS2oXui7iq1W3xc/b+mi7XVfiQbqAj4ZVstlF64+e1kQrGGJsL9Z0e84l+
	 tuTqUGOaPC/V2SE0mpYicbFeadP/VVcKSPPpCP9BD/DLtpFaAYzi+0uIt/6C+ZNIFNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y75OZ+wk;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81C8606A33F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81C8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y75OZ+wk
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c344258d79so1547935e87.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533788; x=1798138588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=Y75OZ+wkc/eItbIFlX2clpLLzSimgs8jYfQxNHuk7JVTxThqdQMTJt1haJCAJaTShj
         1I2iTIqUnAVQqHMPXs0Eh9yOggkJd5ceIAw0ngCEo0CqLy1b5wXspUzzM7+HDBYoAJKq
         rWasSnzUmGPL7BpX9tyYWT/QerQ8k7c8LN2EuWuKv2CqvDubQjTrtq3gDyWJ3iO1PfGK
         1R4sCpSsScoXuYJxLlWpidBarKJ/NaGUju1VvZkrfQQOu2OUAxbdOe9y11S33oNoLSZc
         Il463bKvX7adqFm8kM1htSybF9pzo/Z8PZWVh3tGTqNmerFtanFJHDgmboPtwX+TXqSZ
         4RTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533788; x=1798138588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=nn0oSARMyIBwmGWju29Z/KGhryC8YY3jevreoSg5Ke3gdIPb9Nl9tKYpHH6A/ZNqhH
         I9XcWl20q7wzDjS5vjQ+bPwgyDc/8cIJX0b7BNpjsmoaNruvJsUNGIudo3e2PrhC8v78
         dcDF60Auq4sKd/WykDw7QLZFRi3469nKb40hfpFs1N5OziWKUPuNSlAqjhxZjvgAsPUt
         2BZPXOcdjNweblC4hAeM00nlQ7jFVn16EP19xkm80uuBkbvJQTsZaCEAXxkgNGYtgyrK
         GUpFocac8d6d+sOF3wwUrlaAbWoxcA35YBKt02M9FeuEcrMX+lxt7LFlMs8H4WO0WKAD
         9cgg==
X-Forwarded-Encrypted: i=1; AL+hErFy/XVcgoDN/vX7DMh1CzcFrURlgyaWJPj+nR61h9cZ4i32xu1FWkO8P89lOWEIUTJxWKlUKYEjPM9tCkTGFyrKedM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVtU3wHuK/WlJokdyVcP0F2Z5H6M1NOZ8aU/5YDepWk5xoW0C0
	J9RnIIAZHul38H26KM4J1Cik130jvvWLhthkcW3g/sCP9+LXxLkT8dh8fA+c9aKz
X-Gm-Gg: AZFdTZfzyKxg++dRO19TPD9Km4+n7Cq/EtSNWVB2TI2gRrKbvql2cGSrm5P3DA4HHoI
	eQApt7quSmY46XZdzbgTSYo7UP5ra7QPKRczGnPei2+zp48UcCzJmHpZVINmHgvLJUe8KjZEhoP
	7WlbFY8YWmrHSMZDODnA/MA7KNMoRhHDiOH2+WkXqIVwgIQhj97/b9U7OjQmINaIL7BIXNWfe49
	s/QRRyUQ/G9wOL6lyvgC3rGgOLg1EbeV1S+eVIIgFQAsz71oNIcU3k9NHG4seqYVfIi9eULcxbE
	XzFtN21/Kc9TmnQYk6g7eao5A78jdPGiOrm0VEjVg08+p/1RvIGipIia1XFTAt+WPz6nMUJg54i
	qFfgDB2aUPVE6wU7VsXa24c8IzmLsz17sZfXTNdXeBZ3nbexy9+eE0HKFqccaKiPolWGz6JXQvA
	LFyndnj6i+BYqSYHpIE3trO7T7CZ/tHkcPSM9ICB3tslci9GDE7cO4NsJsdVumKMaQynzh/eR2Z
	n5jF2mskw1aFHZjInNcshpGGiYuZ7TgWxU5VyLKoqJCbFyg0LsxHBZWOvTGLdFg0YiDxFwuH0uD
	6oVld8ul9WsVGRkR52mG2LROoTQvy0XEK207t2yGVpm7qq8A2+oWwuUN9sxkruBB0SYykvQCi66
	yP0QJ+76wysNKYlfQQMQlWEZj6XmISwTw39GgwX470F4=
X-Received: by 2002:a05:6512:686:b0:5c3:a802:4064 with SMTP id 2adb3069b0e04-5c555500034mr1052826e87.2.1797533787574;
        Thu, 17 Dec 2026 10:56:27 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c6a3sm1910378e87.54.2026.12.17.10.56.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 10:56:26 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: Re: [PATCH bpf-next v2 1/4] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Thu, 17 Dec 2026 19:56:22 +0100
Message-ID: <20261217185623.68554-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-274351@kernel.org>
References: <20261217015555.30191-1-od.bjerke@gmail.com> <20261217015555.30191-2-od.bjerke@gmail.com> <sashiko-outbox-274351@kernel.org>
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

On Thu, 17 Dec 2026 02:09:19 +0000, sashiko-bot@kernel.org wrote:
[ ... ]
>> +	rcu_read_lock();
>> +	for_each_thread(uprobe->link->task, t) {
>> +		struct mm_struct *t_mm = READ_ONCE(t->mm);
>> +
>> +		if (t_mm) {
>> +			ret = t_mm == mm;
>> +			break;
>> +		}
>> +	}
>> +	rcu_read_unlock();
>
> [Severity: Medium]
> Can this for_each_thread() scan turn uprobe_multi_link_filter() into an O(N)
> walk under global uprobe locks?
>
> Ptraced sub-threads do not autoreap in exit_notify(), so they stay on
> signal->thread_head as zombies with a NULL mm ahead of newer live threads
> appended by copy_process().  Once the leader exits, every call to
> uprobe_multi_link_filter() traverses all of those leading zombie threads.
>
> If a privileged tracer attaches a large pid-filtered uprobe_multi link to an
> unprivileged process on a shared library, that user can ptrace their own
> process, accumulate unreaped zombie threads up to RLIMIT_NPROC, and
> repeatedly mmap() the library.
>
> uprobe_mmap() calls filter_chain() for every uprobe on the inode under the
> global uprobes_mmap_hash(inode) mutex without calling cond_resched().  This
> turns each mmap() into an O(K * N) pointer chase that stalls mmap() and
> execve() on that library or hash-colliding inodes system-wide.

Without this patch, any user who can read a probed file can already
make a waiter wait for K * N steps, with N processes mapping it in a
loop, each holding the mutex for K. That takes no pid filter, ptrace
or exited leader, and without a filter each step is a breakpoint install,
which costs more than a filter call.

This patch makes that worse. The N zombies slow every mapping of the
library, by any process, not only the user's own: each holds the mutex
for K * N steps rather than K. M processes mapping it in a loop then
make each waiter wait for about M * K * N steps. Zombies count against
RLIMIT_NPROC until they're reaped, so a user limited to R tasks can make
others wait on the order of K * R^2 steps, rather than K * R. Not good.

I don't think v2 can go in as is; fixing this will take a v3.

Thanks,
Odin
