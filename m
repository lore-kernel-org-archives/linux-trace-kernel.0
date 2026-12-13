Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188357;
	b=PMZAIhCipT3/I65tngEwsNZyViTQvKi00n4gpnz59/0RNC/ZTpQOE0nm3sJfbc4T5cTC
	 iYCzDodsDv6inB6XN7lIvQlnxX5sJTZsZdIB7GcCwgwvBSZ4KJqG8ysdLsq6hN7NutkCR
	 yZjcCtQzmyzzlCc9hjToj+k4Xn9ZcebjcIyw4JkTifvNGW4to5Gsxt6jVKQl/+gZGJV2J
	 BwuW9rA6b+nkIFOlK/ro5lsibcFbha54frmG1GjVJb6jZI4NJ9F7aHrzYcb9lCeRP+9gO
	 Eb+UBwBW8QNSTH9DU+7tqVdb64XP7Y+wyxRJeki3H9Cz6YCFwOTlvOboHEXGkmYVOUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QtSSmiJr0dnKMjdm8f7cPdOA0KoU/fcD/Z6fgVsUeQw=;
	b=EB9gip85UWGQKVuthDyqIKYHHIAKSZnWpb0Ld0jNvpmoExCGpEIGxVEL+ViTN/+hdVg1
	 fL1ksP3WKH4DcL8R6ghPxu7THqLFw88PeO+CsVE+SdEq1TBGCCXBkoySKqhrNYBczK+Rj
	 l3TNki0xuMnTmL0CQGXYUV4Tw4A45yL8x4hbmCTwiERvLzancxbGYfHhY3QSN8LbQPkc4
	 4x/OGuxWhn8RDaW1O1s6DK2cWKEy9wNmDvHdxg6myfu27npyG5NvWZk4tucPJEMhKpPks
	 6DDIE0DFs1hkRGIpnX85PS26SVM04zLnSUnac3a9m4j2XKCuZUDk6o6VTU1V5N+HXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV6+icfV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3A4606A31D
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV6+icfV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 073631F00936;
	Sun, 13 Dec 2026 18:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188357;
	bh=QtSSmiJr0dnKMjdm8f7cPdOA0KoU/fcD/Z6fgVsUeQw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EV6+icfVq+TOUQvMChFOkNdvj7zvrxfIlMgHV5Lzbz7/BKvpEMciMrTIw3mqmy/ot
	 m0qDxgEu1iL3OEC2VaTK9zvrb6myHzciKf6TzJJ2fvQDOxhMATpbvFffFN/jkJgWbS
	 WP7nLe3vagTUvHCRwQPMYc7iP2Cha1AuaHshElTesttRX5fQhD3l7xNJF0zkQIpgJe
	 ctbJIt1QTaTmiBhY64MVoZMIJ/Y8Rwg6MpmhEmvRr79zal/Le+sOaFgt2s7wxg8BBT
	 +GQmqBv/nR7K2Rp7APlfnVUC4RkGtyIhoo+9f5MKv5J49r0Zsw34sEKqwDgQB9B/PI
	 hUAPK5GTf5vyQ==
Message-ID: <sashiko-outbox-267153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] tools/tracing: Add ftrace-next GDB command
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxleGFuZHJhIEjDoWprb3bDoQ==?= <ahajkova@redhat.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261213184928.619969-1-ahajkova@redhat.com>
References: <20261213184928.619969-1-ahajkova@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 18:59:16 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] tools/tracing: parse_return() crashes on BTF bool and
  truncated ret=3D formats
- [Medium] tools/tracing: show_return_paths() fails to pop BTF nested
  void functions
- [Low] tools/tracing: configure_trace_instance() fails to normalize
  inherited options
- [Low] tools/tracing: show_return_paths() mixes hardirq frames into
  syscall stacks
- [Low] tools/tracing: extract_call() duplicates syscall extraction in
  ftrace-next
- [Low] tools/tracing: FtraceNext.invoke() pins trace in unread
  self.last_trace
- [Low] tools/tracing: FtraceNext.invoke() passes unvalidated LWP to
  set_ftrace_pid
--

commit cb7c88cc9f0d3235bad54ba4e42a429d2c702cbd
Author: Alexandra H=C3=A1jkov=C3=A1 <ahajkova@redhat.com>

tools/tracing: Add ftrace-next GDB command

This commit adds a GDB Python command, ftrace-next, that uses a temporary
function_graph tracefs instance to record kernel execution during GDB's
next command and report syscall return paths with matching negative
returns.

> diff --git a/tools/tracing/ftrace-next/ftrace-next.py b/tools/tracing/ftr=
ace-next/ftrace-next.py
> new file mode 100644
> index 0000000000000..ccf6ddafe8923
> --- /dev/null
> +++ b/tools/tracing/ftrace-next/ftrace-next.py
> @@ -0,0 +1,295 @@

[ ... ]

> +def configure_trace_instance(instance, lwp):
> +    (instance / "set_ftrace_pid").write_text(f"{lwp}\n")
> +    (instance / "current_tracer").write_text("function_graph\n")
> +    (instance / "options/funcgraph-retval").write_text("1\n")

[Severity: Low]
Should configure_trace_instance() normalize the trace and function_graph
options that the parser depends on?

New tracefs instances inherit trace_flags and function_graph options from
global_trace (via trace_array_create_systems() and add_tracer_options()).
If funcgraph-retval-hex is enabled globally, print_graph_retval() formats
negative errnos as unsigned 64-bit hex values, which parse_return() parses
as positive integers and show_call_error() silently reports as no negative
return.

Other inherited options such as funcgraph-proc, latency-format,
funcgraph-abstime, or funcgraph-reltime add an extra "|" column before
duration, which breaks the line.partition("|") calls in is_nested_return(),
parse_return(), and parse_entry(); funcgraph-args, funcgraph-retaddr, or
disabled funcgraph-duration/context-info also break the expected format.
Explicitly resetting the required options here and splitting on the final
"|" with rpartition("|") would isolate the instance from global settings.

[ ... ]

> +def extract_call(trace, root):
> +    lines =3D []
> +    recording =3D False
> +
> +    for line in trace.splitlines():
> +        if not recording:
> +            result =3D parse_return(line)
> +            if result is not None and not is_nested_return(line):
> +                name, value =3D result
> +                if name =3D=3D root:
> +                    return line
> +
> +            if parse_entry(line) !=3D root:
> +                continue
> +            recording =3D True
> +
> +        lines.append(line)
> +
> +        result =3D parse_return(line)
> +        if result is not None and is_nested_return(line):
> +            name, value =3D result
> +            if name =3D=3D root:
> +                return "\n".join(lines)
> +
> +    raise ValueError(f"No complete call to {root} found")

[Severity: Low]
Is extract_call() redundant with extract_syscall_calls()?

Its sole caller is show_call_error(), which is only invoked from
show_syscall_errors() with a call_trace already extracted by
extract_syscall_calls().  Operating directly on call_trace in
show_call_error() avoids duplicating the leaf/nested extraction loop.

> +def show_return_paths(trace, wanted):
> +    stack =3D []
> +
> +    for line in trace.splitlines():
> +        entry =3D parse_entry(line)
> +        if entry is not None:
> +            stack.append(entry)
> +            continue

[Severity: Low]
Can hardirq frames get mixed into the syscall call stack here?

The function_graph tracer enables TRACE_GRAPH_PRINT_IRQS by default, so an
asynchronous interrupt preempting the traced LWP during a syscall is
recorded inside the trace bracketed by "=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>" an=
d "<=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D"
markers from print_graph_irq().  Because show_return_paths() ignores those
markers, interrupt handler functions are pushed onto stack on top of the
syscall frames; if one returns the same negative errno as the syscall, an
unrelated IRQ path is reported as part of the syscall.

Skipping frames between the "=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D>" and "<=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D" markers in the
parser avoids this without toggling options/funcgraph-irqs (which updates
the global ftrace_graph_skip_irqs counter).

> +        result =3D parse_return(line)
> +        if result is None:
> +            continue
> +
> +        name, value =3D result
> +        nested =3D is_nested_return(line)
> +
> +        if nested:
> +            if not stack or stack[-1] !=3D name:
> +                raise ValueError(f"Unmatched return from {name}")

[Severity: Medium]
Will nested void functions leave stale entries on stack on kernels built
with CONFIG_DEBUG_INFO_BTF?

With BTF enabled, btf_trim_retval() disables retval printing for void
functions, so print_graph_retval() emits their closing lines as
"} /* <func> */" without a "ret=3D" field.  parse_entry() pushes the void
function onto stack, parse_return() returns None on the closing line, and
show_return_paths() skips popping it.  When the enclosing caller later
returns with "ret=3D", stack[-1] !=3D name raises ValueError and aborts
ftrace-next on almost any failing syscall (for example, any path calling
kfree() or mutex_unlock()).

[ ... ]

> +    return name, int(value.strip(), 0)

[Severity: Medium]
Can int(value.strip(), 0) raise ValueError on BTF-formatted return values?

On kernels with CONFIG_DEBUG_INFO_BTF, print_graph_retval() formats bool
returns as "ret=3Dtrue" or "ret=3Dfalse" and appends "(trunc)" to truncated
return values.  Since extract_syscall_calls() calls parse_return() on every
line of the capture, including non-syscall helpers like get_signal() when
GDB resumes the thread, any bool or truncated return aborts ftrace-next
with ValueError.

[ ... ]

> +        pid, lwp, tid =3D thread.ptid
> +        if lwp <=3D 0:
> +            raise gdb.GdbError("The selected thread has no Linux LWP ID.=
")
> +
> +        try:
> +            instance =3D create_trace_instance()
> +            try:=20
> +                gdb.write(f"Tracing instance: {instance}\n")
> +                configure_trace_instance(instance, lwp)

[Severity: Low]
Should invoke() verify that the inferior is a local native process in the
initial PID namespace before writing lwp to set_ftrace_pid?

trace_pid_write() and trace_ignore_this_task() match set_ftrace_pid
directly against initial-namespace task->pid without namespace translation.
If ftrace-next is run against a remote gdbserver target or inside a
non-initial PID namespace, it silently traces whatever unrelated local host
task happens to have that numeric PID and reports its syscalls as the
debugged thread's.

> +                captured_trace =3D trace_next(instance)
> +                self.last_trace =3D captured_trace

[Severity: Low]
Is self.last_trace needed here?

The FtraceNext instance is a session-lived singleton not bound to a module
name, and self.last_trace is never read anywhere in the script.  Assigning
captured_trace to it keeps the full raw trace string pinned in GDB's heap
between invocations and doubles peak memory use while the next trace is
read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213184928.6199=
69-1-ahajkova@redhat.com?part=3D1
