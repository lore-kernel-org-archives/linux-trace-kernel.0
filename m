Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603568;
	b=N6hcqWZe59rbt07zeNjZ2VDAjmLkeP6ySHd0iivaQT0IQ/IOpYI3W5fEq2iMMrmrTIyx
	 sSk036/x1vf9CWjhWZSYccNG1rrS7rgin3kmdSNB0XtlFUbMKvvcivJqCBY5q0wjik+MK
	 oCas5dRnBYX2rmUN94IUh3Ieocg2genbYnjMXWzQkGyslvEuKJr+j33GKVkeFoGNBLwUe
	 GlIN/Lwm0u1nxKMTWfPeXzdHDwt13RREqa5PdX8R+Mdy/r7NwUidym23Tu5hmhWqejP6g
	 NNjD9xDrLf+t80W4qWM8N00zjFkomjKeoKSEnM7a4lJw51TQzCrQQykacW9bohZazyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603568;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=kp0AVQR/0zoMCpPbAwXMFJlDW7OpRQ/IbrReuixbyoc=;
	b=rGhvzzdUnkgoUOmg/GAPbNO5qvYsyyELXF6wef+YJElFsbEBpw7lFpflhoZjneiMKoX/
	 /a+hD4j8AW68Ucf/0lRAoL3aAnY2P6DNj1+kiRvXOvzi7bSSOGS26SwHEX86BxKP4nHUc
	 g20V6KWaLi3wUGrRwRjNOglY+B9huS9+xu2I8I2V0plFjdlBXTY/vULLK8u0LQZP48H2x
	 Yi3HvGuOH+BDstmzEA7zONK2nhTceZ978IOxRUYEJqwJ1jawCigfvJjUQ4q219aB2PykM
	 hPp2jgoCowjPcJ0mTLl1ahTsxilFevMvDwaxkPUMJrW98JU3fKXFPlgH8Mk1rMrTXfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKpHj14X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AF7606A31F;
	Mon,  7 Dec 2026 00:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKpHj14X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207DC1F00A07;
	Mon,  7 Dec 2026 00:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603568;
	bh=kp0AVQR/0zoMCpPbAwXMFJlDW7OpRQ/IbrReuixbyoc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fKpHj14XUACNTzNx9n8MKHZmooZhvahJxpvI/2whDgAwzFequhlgN8ELF7qyn6A4Q
	 PxXwJI/wEB+UnICse81NhjXs2mM3sVzhsVFwhZY2/unyh/xaspfyTlVVY6BPB8bjkg
	 hUdSOrrjk2lrAk3kjd28eatDHYtzku49PVZfnKwuPUMO9fheMbEwweslXP6o0Y5WvF
	 8Rh9Pg6ob7p4/7b/+WM4TG8dpLR2+fE0xFNYLC//g8rcE/JxAzx5lT8APz6dmEyhic
	 CrTfT3h3WX9c5BDPd6SFjpzheo0fhObFB48AMKPkNlcKMSnYEvFXSWWyO5W+ADLZ72
	 5qIynUQDVHIrg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 444D7780043;
	Sun,  6 Dec 2026 19:32:47 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 19:32:47 -0500
X-ME-Sender: <xms:rv4Va_4U9Q8FUH8YoxGHHv5YGh7VuI5B08oQFthN_6S-3-A83G9-EQ>
    <xme:rv4Va_v37HVO9exwwWYXuGC7BQR8jxegqI9R7CpWoLJJWNiA5j_eM2aPZRNbb0uxx
    whNBY58UvrkLkzBJf6N58QPTVzUAhOX7FpH1otsMPmYsdFccsKsKhA>
X-ME-Proxy-Cause: dmFkZTEy6bTJ/CfQoPnGWpAz31NFIk8WC16L1DVeBKjGKebH4JrP01WBkqcUv6rKCgPPgL
    OW0/FrS0a3kQ7Ky/ZLZQ5iPkUEUdvHAMah2zerIuolRoRgaILFhGKzwZUVZV3CHggbGqlf
    CGDilD2L3Ws7/nLaz2Ln2dpiotnYhYVUN5QCh2BnLEReSX03XgE9qEsg1egobV2/gA7gW4
    Wm5LHBovivXKqHFaPrZipSkWGbtB/8/9s368Cs47IHmPnwBw3GH11/NalUcHbKv8V2Xnn2
    Cns3VLAPxnEJVqW6bXNNAlDPomHy4jTq4s2A3FdECiBNBuyabo+LiZ5TYja49kkg6/irHj
    eqtAmbXK/gw4rBWvGzuUW2mFctZEtb+RdKrKhWdUEVgJyNAVyEQ9OehdGG7A9IhQ78kgoh
    a2pagev13Te7D6ReKP2tIJWbja09le979NzrGO3wTLrKPNOMnV+j1ft9+2iDxKYV9juCZI
    akNmHiAIJPNyF5efXZFq5CsLsnbJEC5TUXKCHxjyhme8oERDYS/qo4f8K9TlaMv6lin3YW
    DWe40DG6Z1bna9NLLpaK8QaYd5d/LZOJBYEBTmp58wjgVOwHhezhcLfOhmsKMUi78xOJix
    vBtxWAtYOy2B4VwOxi9ekpiN2tQ7Jcn91ZA06psWSF9i+RpgizB3FDwPiiPQ
X-ME-Proxy: <xmx:r_4Va700UE2SW1rHO9KS9D4jG2X5WpuTDBiMaMGt0_TRZ2aFZ3UECg>
    <xmx:r_4Va5hmK5qXTM6HpgkoePyE9kOlRqYtHvoNtkicuflpZ-rnXkMtJg>
    <xmx:r_4Va89D8poTdPqSLlHyTN2l4sU3HT2gJCVhpDd4sHBkLhEvOzlReQ>
    <xmx:r_4Va1JMkdrlkZU_QAwtiaemLLvkRmMfXJUkEIRuyH8g1oAf8FmFYQ>
    <xmx:r_4Vaxyb6nL7ZwwU0U5yZp1IfY4-qGW_Sqjizx9PFpno5I6lHRvxkWrs>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id C8A8DF60088; Sun,  6 Dec 2026 19:32:46 -0500 (EST)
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
Date: Sun, 06 Dec 2026 19:32:26 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Steven Rostedt" <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
 mathieu.desnoyers@efficios.com, jolsa@kernel.org, petr.pavlu@suse.com,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Luis Chamberlain" <mcgrof@kernel.org>,
 "Daniel Gomez" <da.gomez@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "Aaron Tomlin" <atomlin@atomlin.com>
Message-Id: <1796591148.1.3519.0@kernel.org>
In-Reply-To: <20261206143426.6f1d5b35@gandalf.local.home>
References: <20261204130200.15208-1-mason@kernel.org>
 <20261206143426.6f1d5b35@gandalf.local.home>
Subject: Re: [PATCH] tracing: Reject event references on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 6, 2026, at 2:34 PM, Steven Rostedt wrote:
> >  static inline bool trace_event_try_get_ref(struct trace_event_call *call)
> >  {
> > +	struct module *mod;
> > +
> >  	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
> >  		return trace_event_dyn_try_get_ref(call);
> > -	else
> > -		return try_module_get(call->module);
>
> Hmm, isn't this a bug in the module code?
>
> I mean really? It's not up to the callers to know the module state to know
> that it got a reference or not. If it returns true, the caller should
> assume that the module WILL NOT GO AWAY!

Yeah, it looks like one.  A failed load frees the module without checking for
references.  Mahanta Jambigi has a patch that waits for them first:

https://lore.kernel.org/all/20261204104104.1711861-1-mjambigi@linux.ibm.com/

The bots tried v3 of that without mine.  If the init function fails, the load
hangs until the perf event is closed.  If the load fails earlier, on a bad
parameter for example, the use-after-free is still there.  With both patches,
neither of these happens, so it looks like we need both.

The check can also move to module.h, so that tracing doesn't have to know the
module state.  It can't go into try_module_get() itself, because add_disk()
needs that to scan for partitions while a driver is still loading.  This tested
the same:

diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f35964773..4dd1df232d1c2 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -734,6 +734,22 @@ static inline void __module_get(struct module *module)
 
 #endif /* CONFIG_MODULE_UNLOAD */
 
+/**
+ * try_module_get_live() - take module refcount if the module is live
+ * @module: the module we should check for
+ *
+ * Like try_module_get(), but this also fails for a module that is still being
+ * loaded. A failed load frees the module despite references.
+ *
+ * Returns true if the reference count was successfully incremented.
+ */
+static inline bool try_module_get_live(struct module *module)
+{
+	if (module && module->state != MODULE_STATE_LIVE)
+		return false;
+	return try_module_get(module);
+}
+
 /* This is a #define so the string doesn't get put in every .o file */
 #define module_name(mod)			\
 ({						\
@@ -840,6 +856,11 @@ static inline bool try_module_get(struct module *module)
 	return true;
 }
 
+static inline bool try_module_get_live(struct module *module)
+{
+	return true;
+}
+
 static inline void module_put(struct module *module)
 {
 }
diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 7a0aa23825de4..8a08f040581c0 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -431,7 +431,7 @@ static inline bool trace_event_try_get_ref(struct trace_event_call *call)
 	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
 		return trace_event_dyn_try_get_ref(call);
 	else
-		return try_module_get(call->module);
+		return try_module_get_live(call->module);
 }
 
 static inline void trace_event_put_ref(struct trace_event_call *call)

-chris
