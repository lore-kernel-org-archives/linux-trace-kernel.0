Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560435;
	b=dgptqdceB1dCezrpHm/DSlRL6FS/LNFAsscmT/SkEtjGTKcr/9HXITBl1JqGkUBi9oLv
	 Lmn2QHL13/lohaxQzcKxIh8prnBhvUPqgxflHfAM0DxheQn5Lek1bTtIlelx6E5fk4aXy
	 UiBqRTxx5mDPq9CO6bhMq51nnPZJnhuEvMkV2bikKkQ5xmGeUPYjI4syIXzWsICiqXYNO
	 mgFyP0QeaqYVOQRzOYlRrO/0NufzrRy6Cb7KkycMyII98d68QeQcaGTpHpEGRKtrBAI6l
	 Iz8s9SJva4GZsOoQ5ot2Wdrojl+TZgpWlLARiMF7Hne3EXe3XwL9UEetyLAvmoH/1NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cP6DxYleMfscPoXnJOnMBXY/rUBaETGux/MucbJlkNE=;
	b=Ep1rL+L0HvFR8OXTInEuUYzuUJOWRyHY9oThHH9da8vGlFBbgqL5JcrDXp19kISuRXf8
	 OlveqPvDBIDSqVTi8U2yO4eJ91s17IUNezfBO6BBg6bV6eFXa9GPvnomzB0ydNP0V46GE
	 oLcoiHjcXYV4ONq9UH7537vRIr9wVPilwJN4k39hVFZYy8Fb3FADzodUt8R4OiwHVBLRR
	 sd2/S7cCrnel2r7wetHXckB4pgzHeNLmbZLPUobq3uH/Z0LzCw5SzAG4yZcPlaisAjA/4
	 pHiVtKO504Q7V0Edbtzw3qlSlM/ui/VpPxfOSk1elfRcMEZvStlRGJaHgpaiMABfDcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS3NKwT3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B249606A31D;
	Fri, 18 Dec 2026 02:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS3NKwT3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710C71F000D9;
	Fri, 18 Dec 2026 02:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560434;
	bh=cP6DxYleMfscPoXnJOnMBXY/rUBaETGux/MucbJlkNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lS3NKwT3hovSRrHhuYwt7L+tER+qc/V30dLn8e58nNvpT4d6bsBZPkJ/sYgp+EcYX
	 x1hv9J0SzTFR9JLNpFC9PRQoM63nxlS47D/y7TQViD3dQDwhm+e3VyxG7geO/dXqJQ
	 A6lxeSqCyXRnQa5GQzlf02q/0dgvrg/+OIvssr59WcVoZCJxlgi4N1Uyhqv5QND9o9
	 jpahr+3QnE0B1vJKdBKUntWin1x1eppN41k1XRa2XgcqxysdnHQgRjOSoqsZovpkTk
	 ew6KHSUjuI+lS4VgG6AlMtqHnlYzXkiLVKRengo8n5B2hGvGlhJ0I7t+JuMFQDva3a
	 HRZ9okN138JVA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: bestswngs@gmail.com
Cc: Steven Rostedt <rostedt@goodmis.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>
Subject: Re: [PATCH v6] ftrace: Finish removing subops after a hash update failure
Date: Fri, 18 Dec 2026 11:20:30 +0900
Message-ID: <undine-1797560430536061205-46bd5b361a9ee352@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261215164349.2472870-2-bestswngs@gmail.com>
References: <20261215164349.2472870-2-bestswngs@gmail.com>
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

Hi Weiming,

Thanks for the patch. The overall approach looks good to me, and I have
a couple of comments on the fprobe.c changes below.

On Tue, 15 Dec 2026 08:43:50 -0800, Weiming Shi <bestswngs@gmail.com> wrote:

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -279,6 +281,25 @@ static struct fgraph_ops fprobe_graph_ops = {
>  static int nr_fgraph_fprobes;
>  /* Is fprobe_graph_ops registered? */
>  static bool fprobe_graph_registered;
> +static void fprobe_graph_cleanup_workfn(struct work_struct *work)

Nit: please add a blank line between fprobe_graph_registered and
fprobe_graph_cleanup_workfn().

> +{
> +	unregister_ftrace_graph_finish(&fprobe_graph_ops);
> +	ftrace_free_filter(&fprobe_graph_ops.ops);
> [...]
> +{
> +	lockdep_assert_held(&fprobe_mutex);
> +
> +	while (work_busy(&fprobe_graph_cleanup_work)) {

It seems better to avoid using work_busy() as a synchronization condition
here. As documented in kernel/workqueue.c, work_busy() is only intended as
an advisory hint or for debugging, not for synchronization.

Instead, you can track cleanup state explicitly under fprobe_mutex with
a pending flag and sequence counter (for detecting another
__fprobe_graph_unregister() call during waiting for flush_work()), for
example:

static bool fprobe_graph_cleanup_pending;
static unsigned int fprobe_graph_cleanup_seq;

/* May release and retake fprobe_mutex. */
static void fprobe_graph_wait_cleanup(void)
{
	lockdep_assert_held(&fprobe_mutex);

	while (fprobe_graph_cleanup_pending) {
		unsigned int seq = fprobe_graph_cleanup_seq;

		mutex_unlock(&fprobe_mutex);
		flush_work(&fprobe_graph_cleanup_work);
		mutex_lock(&fprobe_mutex);
		if (seq == fprobe_graph_cleanup_seq)
			fprobe_graph_cleanup_pending = false;
	}
}

static void __fprobe_graph_unregister(void)
{
	if (fprobe_graph_registered) {
		if (unregister_ftrace_graph_start(&fprobe_graph_ops)) {
			fprobe_graph_cleanup_seq++;
			fprobe_graph_cleanup_pending = true;
			queue_work(system_dfl_wq, &fprobe_graph_cleanup_work);
		}
		fprobe_graph_registered = false;
	}
}

That keeps the fast path a simple flag check and avoids relying on
work_busy().

Thanks!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

