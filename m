Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385937;
	b=PFQtEUWAPM+cAuTHZMmTIf69x4e1jOJvxPRkDUhF79h1IXGxSB5gGcCmBUPsuB1YGEoG
	 8WOd/jMKXJbSjloB4WHKt5kjioYNGwg5entBABTFMzdJFhJFX5dOAmpfYYaZa2CiSlpoV
	 jTlTqbEEcOZkKCLNxNaIORFZgU4Bd7fRx6CK8AOQePUm0SvkXkCCs/t4qj7XrZ7xXPk0e
	 oYMIsJ0fC5Ry65lVBHaswVThTePQH88Y9sacAo3eWkGfjDGJ0frPG1uZGibFFsRIh+Kzd
	 H5kNRazlNN560y+qOLu3X5Ntakt9Am98U+iChBqC6Q43iqKl9dP+zNbF5xZc711GwKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u/y+C+FUlKUOQA74lepZ14wVKDm3T+2ClL/w5DC4kJY=;
	b=dH74UlM2WZJ08pAO8b0+LHNyPmLatw5jVtrr/nBYsbmpzHNENZ5mBg68o1DYKdpPM/w2
	 CX/NgUn/n40Fn/+mlj7qzvxQpIVtPjwMUR25wqhieBYvcSaSuaNlkFI3BmC7jr8x6fK8y
	 HxWlr3gnQkGO+5Vj3yrQlFfdA8EO7O+Zvyo54fHGtZJUnOPSVjc0t1kQfp/7naTzw2HQN
	 aj88crVKRqGHS1ogPcQOGime7/l5tlgyHfidh1/Z4955to/sdcSBoMcyhU+2aTKu7DzyJ
	 m/WefTv0w0IOOm1R3l/aL9EyywqG990EeIV0m/AHHy6FVrCt6R8E3UdBTZUTgZ/Ry9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1QW8kLl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EDB606A31D;
	Wed, 16 Dec 2026 01:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1QW8kLl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230121F00936;
	Wed, 16 Dec 2026 01:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385936;
	bh=u/y+C+FUlKUOQA74lepZ14wVKDm3T+2ClL/w5DC4kJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g1QW8kLla+O8DKA0O/wlQv8DvuXm42SpOda8IpeDHKmFkXgCOl/JQ/X3XfWzVdxjU
	 AGlmO9ubMPC4Lpus327+CsDohclQ78e24ViskmWM0xCAfULqhbcQe49wmUzNBkhyuq
	 B86WCOAdb+ohdnpWe25OX6/+PMuulDZ8TkCcxT4g8Nd9WtBr1WNqVuskw0PtCWyxMb
	 rUa3J+F9myQWNcNBwPRXUcRgb6yiYd5L2sXbEr/DztIbrBmqRStDy0sdMEaHHEcv6r
	 6a8ImranLvXbTyBBKl79qtpDG0ntoDiP37+1PNo8fqhbXyr225IGNzBfVEJ7f42eYT
	 cRAuJxaBwC4mA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: rostedt@goodmis.org
Cc: linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/4] tracing: Roll back soft-mode and trigger-mode refs on register failure
Date: Wed, 16 Dec 2026 10:52:13 +0900
Message-ID: <undine-1797385933386900412-44666c2ad85a16ab@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261215164655.35f3568f@gandalf.local.home>
References: <20261206215935.55714-1-mhiramat@kernel.org> <20261206215935.55714-5-mhiramat@kernel.org> <20261215164655.35f3568f@gandalf.local.home>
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

On Tue, 15 Dec 2026 16:46:55 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> > diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
> > index 7f5ec9ff19e5..6fdcfd804a65 100644
> > --- a/kernel/trace/trace_events_hist.c
> > +++ b/kernel/trace/trace_events_hist.c
> 
> Looks like this should be a separate patch.

OK. Maybe Sashiko will have some comments on this, but I am splitting the
patch to prioritize readability.

> [...]
> >  	ret = hist_trigger_enable(trigger_data, file);
> > -	if (ret)
> > -		goto out_unreg;
> > +	if (ret) {
> > +		struct hist_trigger_data *td = trigger_data->private_data;
> > +
> > +		if (td->enable_timestamps)
> > +			tracing_set_filter_buffering(file->tr, false);
> > +		if (trigger_data->cmd_ops->free)
> > +			trigger_data->cmd_ops->free(trigger_data);
> > +		goto out;
> 
> Please keep the goto out_unreg and put that code there. I'm guessing AI
> likes to add ugly code in the middle of the logic?

Sure, I will keep `goto out_unreg;` and place the cleanup at the
`out_unreg:` label. (maybe I need to update coding style rule to push
error handling code out of main logic.)

> > diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
> > index 96203ba72ab9..34943c648fa8 100644
> 
> Same here (separate patch).

OK, thanks!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

