Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530773;
	b=s+T79koi6LAk9XcL9Iqp0rk4MexSQUk4iUM+2pgtMSUZoCsISAFATH/LWzWCWIyzc2PJ
	 APAHS/BVbXqADJNz3uQQxXXZXoAqdJIf97tUk8mO/0tTiYJYqGAC4Ho7S5iEjJl05E5iR
	 ToL5mqVbTagItaZWEeA5KGlKGIsnbuDiqFiKZJIWeVnEEH5vEWERN2Ua4Y3cP48iYs/To
	 8SLiFpjqsq8uIVyQOR1668VUe2XsQ+wcMTGselRhybS6qjMsE6gI+qF91ym/w+UnLtrVd
	 P6tt65jYnVyW4OPvr8Q7pdqqUwySLMKrvnyX+1NNmr+Po9ZSyPVrItCqXu5YQSoEWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
	b=xBQgNcpYuobzonBO1zgz+oUqEGg7p22N6hG6wb6dZWceCS8KUeP8J20p2qC3EsUs5v+u
	 AftA5fjw0622QlWPLXsSrLKde97OwesA9KveJxFsV7nBLBECMAeQkjyVh0nlk/eqEqnIF
	 7YgqD5IhSO5ch/2UhHAQwqsjOqRirwCCurApTiZT36cG3biRDONqJlhZkJpEugmus/nVL
	 vt8Wm92ZR/1uyPeoX0C8xnInFAD78PpNz/CMGzimh5tHwRfcJJ7Ddt38Vnzck1YJ8EtAN
	 Pez68iKlYwE1i+5XlCBkZKldias7OYZqnbdQnS+w6r7GxvV7klZ1lasG6RwEH42I/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OOMaMBZO;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183B5606A32E
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 18:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183B5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OOMaMBZO
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce138f05715so1066725a12.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 10:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530772; x=1798135572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=OOMaMBZOPSxngmLPFHumfBSpSli+wfNwBv11AlRygJoCtfQMZyAARWeqK++72VrBwH
         mX5ysuyrHirD/2zOhWGo7UEJFKvd6UuvZClZRLedhZEt2aXANMo2KJOoGtN/q6IKwGpk
         NM7Vy39jHG9QPXwrYUd6S8QvYb2FEIjkNpklw+GqTrLWsRw0km2xxVhEI8meTmoKCcxg
         xTcVCHycAjC7fLLvCtPyfrLoHpxu0h2qXy0n0PTdAgDSJ44mov1H6oalBRqy/GnlYaaW
         CEy2duoYaGOjANejmzZ/sK5qYgZAHKkmIFG6f1klAbtcRkOExGse9YI6QszkI6FJsbDq
         gRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530772; x=1798135572;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kln0q9PUxjL5rFj/10mw+8JBvE21nQLhmeWb0Q2FffY=;
        b=V46/26bF7SyHSLDrKsOwAbZPerWzO3GILsooMc5Hcr/UTxoBrjR4niBnrhLzagI7D3
         A5ZrdqlaLR1gDu6O6BRMOhiIIsgAdpOKnd2xWAo3ebYFZkdPsnkM9deoyXPSsRC6m7ym
         fxdLTikL4TjEHgDzqypkWzRE+kwfigzWzJeAbVOmvttJVZ3KWm5/K/Iou17bjOXpw7l1
         83KZ5qTp2kSW3SPEaj57VJP2Pe7ZDaYm1F0cPaYSq/yFWMVQpZaSdHKFZ0fh1Fz+NtBG
         7fhIuzUexHoDhckHuHnkOHCz6Iuj0W06fiARHNPZYl8j4DSvtgnYSWCOhozSk9jkjWV2
         +0IQ==
X-Forwarded-Encrypted: i=1; AL+hErG+YbTABNoDjf+hKz3m5K8FFter7gfkJIGDvgdYTxBEe6OpjkD1Shrsu7KLGIq1eXrAq0bClf/EfwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLZXMlWZ5OLOS3/XCf+b5SmOob0734Qp5wWWxPhiTdfchtqPp4
	bWDXrbkJ2OhRYsiK9ST1WdkgsYPHUAneLw6EaBDANOxVRFh8MhBEFK9aAiSUhKh/C2WUoNt00nj
	I5bMg1lLlr+Mhtq+eVy4NRr4pAJ82+bjCag==
X-Received: from pgcle14-n1.prod.google.com ([2002:a05:6a02:8b8e:10b0:ce1:47f7:7b69])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10d1:b0:42a:1e17:e659 with SMTP id adf61e73a8af0-42a1e17e71amr2814917637.44.1797530772229;
 Thu, 17 Dec 2026 10:06:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:06:11 +0000
In-Reply-To: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org> <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217180611.1137866-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
	Lyude Paul <lyude.paul@maintainer.cc>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
	John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Ryan,

On Thu, 17 Dec 2026 09:01:55 -0600, Ryan Brue wrote:
> Both are valid, thanks. v2 will hold a runtime PM reference until the=20
> work item has run, flush it in pcie_pme_suspend(), and only clear=20
> port->pme_poll if the port=E2=80=99s own PME Status was set.

Instead of scheduling data->work and downgrading the spurious-interrupt
pci_info() globally, clearing PCI_EXP_RTSTA_PME synchronously in
pcie_pme_runtime_resume() under data->lock (with spin_lock_irq) might
be cleaner.

pci_pm_default_resume() has already cleared the port's PMCSR.PME_Status
and pci_pm_bridge_power_up_actions() has already resumed subordinate, so
pcie_pme_handle_request() ends up walking an active bus for nothing and
still shouldn't clear port->pme_poll when no IRQ fired. Clearing
RTSTA_PME directly avoids the pcie_pme_suspend()/D3cold races, keeps
pme_poll intact, and lets hardware raise any PME Pending event via a
normal IRQ.

Thanks,
Priyank
