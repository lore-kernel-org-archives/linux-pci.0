Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820953;
	b=g5xUJH1qJ8uDzizTT6QrUSDeSups5t7aYP62uRxZX1pUHnSSEt5+l+GPYpKpyIoYcJXJ
	 EQfn4G8ZMwnReTTZTDnBrEGqLLaRfjH81XpAu5X/6tRBsyfZlL5C7CnRjIuqCtxhCi/ik
	 4nVvrX1rh7HycByBWeT1+hYz2F2j8r7khFPWpAn45WCQLuiArDSdmCZKRRumiujMWSmoC
	 oVGceEh/zPMCEkWrR6Rt2D7my8UbYEQiF3Htl+blnsHKYPUZnrOgS5cTvF7VQ/JDO6xX1
	 t4CQcm4LcgB3MgjXxTae5a8CgqxsE5gcjfN2z/e43GUr98DIqKSLlfs26L1DessUMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820953;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-Rspamd-Queue-Id;
	bh=ADng3Znf8CgDL14f0w9xH9fQ2QeXF8QWhVjfc1SVHFE=;
	b=MYW2F/azpZhFqn1aYrLNkW8dR8BAEhiZt9pye10ZCUSFux+pbrbxUUXxHiOEXKOXPVvy
	 M/A8iUmun5mK8lsPBXb+TNpzIaST5HyEvAuG2ndyKz9+Ytd/HQ61oYqjZNHNkPIf6DMgk
	 7DzmMnWDWlALBVkICB8Ry92WnERbZpxelxvd7kTCyrzKMsEAJSIT0FI1tQCJrN2hvb3RB
	 vldOa6SlAAspiIwD9DaWIqi9XHsoRQa4B0NwnwoZGMbd/yY7zlyLEGaBfOyi0wYVvjDjz
	 v2uHkcL+OAm2TsOtvtmYDLay5R1A0gN6ZTYZ2OP33p9YI/qis7y1JMf1btICbX4WehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7B2606A31F
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 16:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4k18QK5W9WzKvwD;
	Fri, 01 Jan 2027 17:28:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1798820937;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ADng3Znf8CgDL14f0w9xH9fQ2QeXF8QWhVjfc1SVHFE=;
	b=sM5jSJO3d4vOgwjQPm4DQkk6rnn9g+PQGzfC2Oa6r3dzyWdFEQYXFGr4EM5n3JH54C/rRG
	MFmoOiOxYZhb/nWiIId+WIrh+GDfV0OBVup/k+s7yQTjR/JPBQpq7qVAKAQyhylD1Q5fln
	Z8ruFZ/wjifz3HTd7FA78M++z5o/y/0iQfRhhgGbc87s4Pwadh8V9yNXNl0hULMJZSYSsK
	Mo+5neqC0UX99SFYy+hgOqSbpxt8zIe546//SA2KqkfCnJd6z8EhbkmrbOeSlNPQF5/+g9
	Gc68oFOZdBgB+7VrNftU9/E0l6WZWBQMHWI18IL3JQj26qlPbbguz9qdul4b3w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=hugo@hsal.es
Date: Fri, 1 Jan 2027 16:28:57 +0000 (WET)
From: Hugo Sales <hugo@hsal.es>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
Cc: linux-pci@vger.kernel.org, "bhelgaas@google.com" <bhelgaas@google.com>,
	"lukas@wunner.de" <lukas@wunner.de>
Message-ID: <1072678948.266196.1798820937328@app.mailbox.org>
In-Reply-To: <sashiko-outbox-294283@kernel.org>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
 <sashiko-outbox-294283@kernel.org>
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-Rspamd-Queue-Id: 4k18QK5W9WzKvwD

On 12/31/2026 9:39 PM WET, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does this lockless READ_ONCE(ctrl->state) introduce a KCSAN data race with
> plain writes to ctrl->state?

The race is benign. state is a single byte, and no_hotadd is set under
state_lock before the wait, so a hot-add has either already set
POWERON_STATE or sees no_hotadd. By default, KCSAN doesn't report this
either (CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC=y).

> Using WRITE_ONCE() for updates to ctrl->state and updating the @state_lock
> comment in drivers/pci/hotplug/pciehp.h would keep the lockless read paired
> cleanly.

pciehp already reads state without the lock in a few other places, so I'd
rather not change all the writes in this patch. Bjorn, Lukas, I can add
WRITE_ONCE() and update the comment in a v2 if you prefer that.

Hugo
