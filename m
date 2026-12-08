Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743193;
	b=A1ATtjc98ufBONFFgCbUJ0j71mTFNc8FDtEvbwgRDceaYjZQcvNS9JZUj00N56C8/7HG
	 PH/tAOM1fGpoVt0qf7o/3dKwBLydp9dvAipnLX7cwSeipRUBF+UVkhQ1RuriD1mLX7hG3
	 zOE5Pgyy1WKp/3Yg1UYytf058hk5KfDw9tdackZYg8blOfSVtBe2zr1diYb75Pa5YhuzZ
	 VcfOqirCi+SP8y0OL9Mrah9CeOC+jDZyXUb9miUWDyIHyAsvJha2koknk+Ened6CpZNh8
	 LZwHFZQQXrt2t2AFeMN+/VApS+ch69pDXW7MJBYlkemC85lLP+UwXyw5qSOaYBclIAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743193;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Vl4ius+7cg932FM8RK8nB4utS/lVjyWBounGHKnZtBM=;
	b=GyBk13E1Gd6CiUanpp72KgjZyX7iBCjAjj7qvl1AXeJffVIaelEfQ4hUb2rmNlN2GNCk
	 M3BVv2qgrThzdRKN0oIaMGIPJO5dy/Ynqt8o4tSU0krn3IxYAgUmZTYRVUSkhTCQMe4gS
	 7Wtj7eFkQziLNY8MRsAzSqtYvrokxDq4+TOxZrLk5+Vy2S4NP28RNPJbuenQouVNuKJbA
	 ZhLgDjx7guO0B9/y91JEd8yaPwU2pTkSrBoWFC1xnEVB7VZ3jDXrUMZP+wrdo2juDt2Gu
	 lf5f2m3mfHghDilzgJYGACzAcVlqwyR4qcsr3i9+4eJx++tO7AzO520HwvviOq1UizA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB9naeZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79216606A31D;
	Tue,  8 Dec 2026 15:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB9naeZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06E201F0092B;
	Tue,  8 Dec 2026 15:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743193;
	bh=Vl4ius+7cg932FM8RK8nB4utS/lVjyWBounGHKnZtBM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=UB9naeZ4wx5wbucjq9a/YEhvxP8nylI2YoQ8KUT1lxil7xlRNOh5CCvGwyrzZ+uJT
	 aUDqwXRTxZatA98Njkk8H2dzOteH9FAeYFZmXBxFHBiXHaxuNjNOtNh2r8k6GSr+xX
	 /snoOIACEYAADWBqJ5eFOgoskvCQoSPFBH+cACi13kcjkAA2va1DRxgiswMYSvoF9C
	 dJ2mgPgiluOulUpx9VHbFm49KNdY1J1WGLHIBfqRcduISL/gf18HVhanc/j+V2XCx1
	 nd3/J68tVng63WhEhNbHCFvN4FLd+emcVlWAaKsQsXFH0WpotpP8/FICiw45gmwCCF
	 1xBRtLiq9tlnQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 65775780043;
	Tue,  8 Dec 2026 10:19:52 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 10:19:52 -0500
X-ME-Sender: <xms:GCAYawDit6pxOIvBQQ2yCqBrhrFsz3Me06l6uA4RBGykkNr2H2UgTg>
    <xme:GCAYa9UN5hjeHw01Bw7bOd69E7UGdY1ZHpIhUe4ty8B93-L4j6FlClWPqH6nISVKn
    MFlLojC3FvkiQb_rJEzlOBBEdWAKU9jsb5aB_3oR80Mb5Mll7k8D8E>
X-ME-Proxy-Cause: dmFkZTEDQzBTaBYeOW3Oyt6Bywgl9WqINkwOoca9URfSqJd9mHcyO0X/lbARk0013VPW86
    4ckq1MtHeeuBuxYNixWu5+tlYt1dNjYpobt4/KTQ6sCIFETAaVc+psMj4dYjnINsEOH//2
    I5IPNQVCpk3vZOpCHr5NeqP5XN4Ivl39cxSN0WbxWg5C4NtwzpRKzfNL9K5oBgXkDpy5lw
    cHfFm2K0LCkBKoHW+On3eTSAt780JPo2CdY2LFaxUmydFgwSy5KdWGT4mlbuhA9UmWDukq
    XkrYwUtR2igrvYeCyp06Kpj0OqIl6C9zHjRN/u4V7aa4HEtW9mQkaN/9lkPr4+Lfm50VWY
    UDSy4ocyGU2df22+1Kv6jrFN+bMszUdIffjDsCMlo+sNMFuDRf9BAh3QllmDZ3NzcaO7xp
    pBHX9kQSVk7zcXTnQj1O/gIp3T/WQbSamgivEjq6PkiW3YaXTKqcMjwEqkiy5MY9wOp4sz
    x4Bw7igyIonkEgljriwyQZCYfQf9Re/2UFwxQZagjM9idLsqUNbjUu/NVecmcM8QLMAQRH
    nrWxawNmP8hjwvwdo/PW/Pgp/aWM5banXXPaxq0nBX1wbgI2m5Yy/IrK/HtJeto7oTr8h8
    8g4uPAeaFeVHmk13kYn6PMcW0aMYN4coTIM5uqo8Nxr/R7hfXkmNdJ770ABQ
X-ME-Proxy: <xmx:GCAYa1IOED-PCiDm8rtsJP38TP11jKevKyrA1PpiKK2qdwV6_mUwDg>
    <xmx:GCAYa8nWlJVwKtKHgowvkSloh2OGWzEWTOqf9R3A-IeqjzNj4JvDvA>
    <xmx:GCAYa8YvlQjGKJBw8920Hbp65E9ZteKmUbj-yWz6-Y5gLHAKeZTxwQ>
    <xmx:GCAYazhqm8fvyf7jxR4OPtcWzVX4DkpuFBLOSjDqEWikf8PLPubyRQ>
    <xmx:GCAYayzWhEJrQQ9Tm6oSivdz_NN5o2VJgw4p_diAWAL343-BmV8RLRVL>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 32002F60088; Tue,  8 Dec 2026 10:19:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AaFrYcZdFvaR
Date: Tue, 08 Dec 2026 10:19:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Steven Rostedt" <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <1796742253.1.5864.0@kernel.org>
In-Reply-To: <20261208085608.51ea3c7f@gandalf.local.home>
References: <20261207201254.15208-1-mason@kernel.org>
 <20261207201254.15208-4-mason@kernel.org>
 <20261208085608.51ea3c7f@gandalf.local.home>
Subject: Re: [PATCH v2 3/4] tracing: Reject event references on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 8, 2026, at 8:56 AM, Steven Rostedt wrote:
> On Mon, 07 Dec 2026 16:42:27 -0500
> "Chris Mason" <mason@kernel.org> wrote:
> 
> > --- a/include/linux/trace_events.h
> > +++ b/include/linux/trace_events.h
> > @@ -431,7 +431,7 @@ static inline bool trace_event_try_get_ref(struct trace_event_call *call)
> >  	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
> >  		return trace_event_dyn_try_get_ref(call);
> >  	else
> > -		return try_module_get(call->module);
> > +		return !strong_try_module_get(call->module);
> >  }
> 
> Hmm, does this break cached events for modules? There's a feature to enable
> events within a module when it gets loaded:
> 
>  ~# cd /sys/kernel/tracing
>  ~# echo '*:mod:trace-events-sample' > set_event
>  ~# cat set_event
> *:*:mod:trace_events_sample
>  ~# modprobe trace-events-sample
>  ~# cat set_event
> sample-trace:foo_bar
> sample-trace:foo_bar_with_cond
[ ... ]

No, those still work.  update_mod_cache() enables the events without
calling trace_event_try_get_ref().  With this series applied, your commands
give the same output.

> I need to add a selftest to test this feature.

It looks like your event-mod.tc already tests it, and it passes with this
series.

-chris
