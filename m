Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679765;
	b=R0EYcggIM0XEp4zxgKLELf3tJj9VIuqavT/aFTV9WvFOOetXNRD/0yezdVm1qoz45O/+
	 oTXi4iVLA9bc2lEfxt4U9gbOfiyzRtB95ZbSEii+PJUwB0omzPbH5w3fvSFtE7Vgbk+Qt
	 PTvf8dUldJ7pPzqyk2Z6skJYhUHD+kHucAnUiqj/XmXEKSVQFzsbOXTYn2rA6yJd5FVxo
	 Bh70LJ3wmsNs3FBukR3gvJDCjDUar7xBrNw2pCR4xNeR6IGrf8el+gV9EvpGDASRp21SF
	 xjtSILk7Lm7C7QDMUB+kEa+RrUom5DlloOzHuAeS4ma4o7kNaUUw1pE3RGe4jfZmdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679765;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=yhPlk23fZFY0klDHGJ7I8M7pstCliMI5y7vy9FF1a6k=;
	b=tTQTiQXz+5qBLs0pbKJx9IEyEBIlmhNV+K9Y5OzliELM4p39kn0UaAYeoBet+UcBAjMQ
	 fupFTj2QsPQG1d5dO7VMeTdepvAoLGONd3AnWQNvkcJ7i1oFRBV4yaYjVUz9KQ3UIbAYA
	 Qz5Kwq78EQdBkiLf5aWbk/tbBFFA+OlDw8ya7KPeb7H/S7IA5E+LbSHrReH5mZcoqw+uR
	 f0sml7/aRfoKI73WAWoWcGAhMUrL3FxbEIPNnICm8Xetw01Lg9NuuGP/GkKP89kyCqKei
	 g34omG2TbLDPK3xQIjCI65b+nEXFqGfbVkTXLoP6vgw7d8oFXt7kRQsy9hP8lK6bIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAX15s7F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F49606A33B
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAX15s7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05CEC1F00A12;
	Mon,  7 Dec 2026 21:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679765;
	bh=yhPlk23fZFY0klDHGJ7I8M7pstCliMI5y7vy9FF1a6k=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=lAX15s7FHdj79y5V7DS5t3TZZHbzLVqFZ1kSUsJLdXiJerKQxbwUJxvBzoyknNDhM
	 GKDH22z6tn6JMIAYZyZepYMJifZjU8Uwn+iEBcQ0Nb+96IjSKJd0srwcH5IuBig3JR
	 Sv7hGJh+XY9ggs2lLx0i93rW7SC3t5IPmwIYFTkK+UYhnAT62PXAbO9JI/SzSH/Yoh
	 30nfXKPpO0rpdc/e1C/9La9BKnJ1sHRJGPzNwFFZS/lsO/aTf9GY2NBlBUTzw5cz4l
	 U51mXhTmXFdrVgUgcSsj5Mtpnshh8RVJxSr9t3CwvG8pXjCa27uaCNSh+MRg/v6uuA
	 c0wRiNYpRCutQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 90205780043;
	Mon,  7 Dec 2026 16:42:44 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:42:44 -0500
X-ME-Sender: <xms:VCgXa_fdBJlj-r6gnvEsOLaYXxAnsWT2N3O-eQJK_TssjOSXr0QVpQ>
    <xme:VCgXawBAwTN6LJi1JMBnQ-W20ITiu0vc18X_bLNNPNM5YOIQ9yZA22QI-bmc66UBr
    CIL-7DPjd11lbRpKKO1NWgjWX5ASewa5IlRXgNCfTK8wYdTbrMTa1IX>
X-ME-Proxy-Cause: dmFkZTEY6Jg6dYpnOxzQe2/BpMnxDBSEyPc/UoQq4hBkjfFsm4diyXbiOYKpx/gBjTBImU
    ehDLHx/PP5oJzaFnrXxEpLZ5qutCmaS87RAm3aosVzuJevtg3aova7h2xSQeT3ovy6fOms
    HslCneMO/4v1hkd/emjr7EguQH6x/kJ0Z2pvL/DpPBZhU3tKXNzqFKtzyrkrLySERJ0On5
    2cCNt8nSxqQ0ht4BNFPOrcu7GOEkSF30FMBjbydQ6cBnSixkNoreCRnDkl/VxgPVsGsX2C
    b8AAsypFRdEHE/7HXXyI0QzxyEVyHGWy52VdjrtgBjMuUQt7pAAe/rYXaAlqQy3iwlEHgl
    JE6uOxz/1c0kYEbJRv/2IOCC9c+tIPGp8HavD87xmLLUrpYfXod1IfyGC+LWBgbFn1WvwV
    OnwIyPzz6PxFrYJ7aqdx8+uFPhFfGr7ru95rL4Jhc6U1/J4BcQKcnJWCeanso10POAz3CD
    0ttJBB7tlRDK9J4TPB8KbKTCGxJMQ9rCXJMtPL13zFpWaNAgGCc4zfQn2wQ3YkpDGrxqvf
    TnQmp0Ezzd8NWiCQQWxbsjwNmKdQAhO7PSSowf8D3EZqJwrZOHeoCAakejcF5+WnNVDSGt
    5sm/WdGTZWY75bbV28RnA3dXC/U5V7qPA68WUCtTAma7zTIVrVhbkPV3jsyQ
X-ME-Proxy: <xmx:VCgXa1nWXApl4Wgela0_rasjUWBtM_daJOw7r-jthoeKcbb8ObEruw>
    <xmx:VCgXa8RLcJmMmCHwdRn28f8THjbrlzBirFo9gLiL3bzq5zv1yMYt1w>
    <xmx:VCgXa6WAg1ltATUOIODuoXvZzScS-9kJefz6tpI09l2BulDVCnEq6g>
    <xmx:VCgXayszUEmTVyhDuanvUCjIoUpBVGHPEl6YjFxQrlD15Emj5rNFag>
    <xmx:VCgXa6O3DOOZbfVwFiw-DjUbGqC99fsUI-iZybQX7Pxw3sq-1N-YNjGY>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6028AF60088; Mon,  7 Dec 2026 16:42:44 -0500 (EST)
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
Date: Mon, 07 Dec 2026 16:42:23 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261207201254.15208-3-mason@kernel.org>
In-Reply-To: <20261207201254.15208-1-mason@kernel.org>
References: <20261207201254.15208-1-mason@kernel.org>
Subject: [PATCH v2 2/4] module: Move strong_try_module_get() to module.h
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

This is a prep patch that allows us to call strong_try_module_get() from
tracing code.

The later commit "tracing: Reject event references on coming modules"
uses it to refuse references to modules that are still loading.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/module.h | 26 ++++++++++++++++++++++++++
 kernel/module/main.c   | 18 ------------------
 2 files changed, 26 insertions(+), 18 deletions(-)

diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f35964773..1b386d48a7440 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -892,6 +892,32 @@ static inline void add_taint_module(struct module *mod, unsigned flag,
 }
 #endif /* CONFIG_MODULES */
 
+/**
+ * strong_try_module_get() - take a reference to a module that has loaded
+ * @mod: the module, or NULL for built-in code
+ *
+ * Unlike try_module_get(), this fails while @mod is still loading, because a
+ * failed load frees the module despite references.
+ *
+ * The caller must keep @mod from being freed during the call.
+ *
+ * Return: 0 on success, -EBUSY if @mod is in MODULE_STATE_COMING, -ENOENT
+ *         otherwise.
+ */
+static __always_inline int strong_try_module_get(struct module *mod)
+{
+	if (mod && mod->state == MODULE_STATE_COMING)
+		return -EBUSY;
+	/* try_module_get() accepts MODULE_STATE_UNFORMED */
+	if (mod && mod->state != MODULE_STATE_LIVE)
+		return -ENOENT;
+	/* With __always_inline, the module_get trace event shows our caller */
+	if (try_module_get(mod))
+		return 0;
+	else
+		return -ENOENT;
+}
+
 #ifdef CONFIG_SYSFS
 extern struct kset *module_kset;
 extern const struct kobj_type module_ktype;
diff --git a/kernel/module/main.c b/kernel/module/main.c
index 56eb3683349e2..93125ce5d20e4 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -176,24 +176,6 @@ int unregister_module_notifier(struct notifier_block *nb)
 }
 EXPORT_SYMBOL(unregister_module_notifier);
 
-/*
- * We require a truly strong try_module_get(): 0 means success.
- * Otherwise an error is returned due to ongoing or failed
- * initialization etc.
- */
-static inline int strong_try_module_get(struct module *mod)
-{
-	if (mod && mod->state == MODULE_STATE_COMING)
-		return -EBUSY;
-	/* try_module_get() accepts MODULE_STATE_UNFORMED */
-	if (mod && mod->state != MODULE_STATE_LIVE)
-		return -ENOENT;
-	if (try_module_get(mod))
-		return 0;
-	else
-		return -ENOENT;
-}
-
 /**
  * add_taint_module: add a taint flag if not already set for a specific module
  * @mod: pointer to the module that caused the problem

