Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376503;
	b=3n/57b4hxVESPCfvJT3JT7MrHHKEjAwO6kihtlp61pjefdFI6FwBpFzcz7bEdK3/j+MZ
	 BgXOzb8+Cg5XUoduygvpkrPEAdFl9bYNFrbXtLiIfh3lvUh5aVn7m3bzhZRSZRC8FcmuE
	 MMjBpAdgFdWF2q/aAyhQFPiC2zMq+uyfkT+bpo1OQ0qnoGckHiiVgwWYyUqGApYSGHgSU
	 Xnqk42FKm61LJv4CXLPdvqG2emVHzF8bIjmrWFwV1n8BtwS11a4XjHIuPKEtzFEvbRwIG
	 4tigUmwMWpJp/k+YvBNqR9l42HTXHIcy/+HNYWEubmmRL7eat2DxQW246I52gAfgP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376503;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qmLCF7sni+JMqYGvLJ9kJS8bBCoU2HWCbcgdFDzMuv0=;
	b=1Xlaiqc1A0+ub/Eb9HbOmXqLQzcaRYKefPssXAP04Lcdrd5O4Nz6wwp1dj4DDlucT5LN
	 kNv9JNgvzzIPaMMOnf7gzB82LyRvqGAU7AWFx4vjh29muI1rSFdlL6Az0J1y9cWnKphVB
	 1pRgCuag5uouQ/65ar5DEhdEN8pGzY98dJEzHYq51JkAmZran7eE4mw700EADUnPYsTOJ
	 jyFty8sqmuixuVDYtQxqdVFkdBS4I0A0ZOoflpFveH1VibX6A+OQfXc8Gt8svZNIUPSwZ
	 Z5rLRgxyMKHMNxWGdI39MCwmZIT06N3A7cn6bj/ddcpci5xd9r4g1dLy9g7/ecEkVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hbI7cJdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC9D606A334;
	Sun, 27 Dec 2026 13:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hbI7cJdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7031F000D9;
	Sun, 27 Dec 2026 13:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798376503;
	bh=qmLCF7sni+JMqYGvLJ9kJS8bBCoU2HWCbcgdFDzMuv0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hbI7cJdQ/Jx8/FmJ0jLiKgskxusZ2JGf+qdaKMNbZ4zXQ0ys2x5uMarg9DuKEQVrq
	 z3+KHrgXnQ886wtB5nbZ19tEYnkixawF5J1KEh80uXtZFAW4vvZRv5eKsvmQ3FFSkU
	 3VtanBf1Y7citMoX5VKe96rQLg9rDTUZz8chNg08=
Date: Sun, 27 Dec 2026 13:46:48 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Sangmoon Kim <sangmoon.kim@samsung.com>
Cc: rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
	rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, ast@kernel.org,
	daniel@iogearbox.net, andrii@kernel.org, hk416.an@samsung.com,
	soohyung75.lee@samsung.com, bpf@vger.kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v4] driver core: add device_shutdown tracepoints
Message-ID: <2026122725-procreate-accurate-4972@gregkh>
References: <CGME20261227120136epcas1p215387db1cd7ca5425011237734386d1e@epcas1p2.samsung.com>
 <20261227120105.3230695-1-sangmoon.kim@samsung.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227120105.3230695-1-sangmoon.kim@samsung.com>

On Sun, Dec 27, 2026 at 09:00:55PM +0900, Sangmoon Kim wrote:
> Add device_shutdown_start/end tracepoints so that a hang during
> device_shutdown() can be attributed to the device whose shutdown did
> not complete: the last start event without a matching end event
> identifies the device, its driver and its parent.
> 
> The shutdown phase currently has no ftrace coverage: pm_print_times
> and the existing device_pm_callback_start/end events only cover the
> suspend/resume callbacks. These events mirror device_pm_callback_start/end
> and are consumed the same way: live tracing, or post-mortem analysis
> of a persistent ring buffer (reserve_mem / trace_instance) after a
> soft reset.
> 
> For example, attributing a shutdown hang from a persistent buffer
> after a watchdog reset:
> 
>   device_shutdown_start: gpio-keys gpio-14, parent: 10500000.pinctrl
>   device_shutdown_end:   gpio-keys gpio-14
>   device_shutdown_start: foo-driver foo-dev, parent: 10600000.i2c
> 
> Here foo-dev has a start event but no matching end, so the shutdown
> hung there.
> 
> The parent argument of device_shutdown_start is marked __nullable for
> BPF, as device_shutdown() passes NULL for root devices.  If the named
> tracepoint template cannot be resolved, BPF falls back to the unnamed
> btf_trace_ typedef, where the suffix is lost; the event is therefore
> also listed in raw_tp_null_args[], mirroring device_pm_callback_start.
> 
> Signed-off-by: Sangmoon Kim <sangmoon.kim@samsung.com>
> ---
> Changes in v4:
> - Add device_shutdown_start to raw_tp_null_args[]: the fallback to the
>   unnamed btf_trace_ typedef cannot see the __nullable suffix.

Please slow down, there is no rush here.  Take a few weeks off before
resending this properly.

