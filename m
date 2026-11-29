Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969424;
	b=ZubX7wbZoP29jXXVHA3ZQg0qWStfDnaqT21fAr7rFXJC1IIuOghw5d7X36p6osHjLHbR
	 AZlEEYk9w4a7xhF9oik4d+YKa2a0QtdYXnOEAxhjy0Or5jEcgYpcAzdd0oytVgjzADBkA
	 iQ66YHIT+hMOzIXsIsIOBC21uILJtaqZhVO9oDIGFaxzu5SHE4tD4aLYBLCNNNVv8+gXD
	 9UFgW9NL2Pit24ZwJV6EgM6C+ei6Jf5oCwkCvvTxnUNHjXgCKwZFM1ZuQkFYJV8jmF8PA
	 m+rMid/28+x1WlnUWXwIIMdbbA/Q81owtqQZZ0lPd/K0Nb5h4zddn45qoyd2+LqUUrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969424;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=6G0q9Fx3chmEsQ+E9jI4mZL4BNuAnDBl7kdkKeu25nQ=;
	b=5Sw+LITSor5wzsjbNsBmnSsiy98/Yt+xBxqkWGzdmLto+/XWz9I+e0V/45FoZVSfbyKV
	 38a2zcTGycxqewX20nLmBiFPdsBXRvC/ql9YCW5MpKp0MsEyd0tjrvGo7QlEMsa88G3uM
	 RnMhHiWXqxWXOPvlAsP6uBWWyhrCV1Idelut+UTKND+fuIwUXYj1hvcSnZBi3PCxurevg
	 OaO3ehZID1EIb1H9sHbRmQg/B7SR5I5limVPic0a6OoVdhk4TnxWQg08APz5WA0XcKPQW
	 KJl8rKgTASTjkrmDj8K8ItOC9zaPAlU44jO/ItWWVHdBGiflixhzkR7V8NNn30vfSiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gADmWPBL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E84606A31C;
	Sun, 29 Nov 2026 16:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gADmWPBL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CF91F00897;
	Sun, 29 Nov 2026 16:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969424;
	bh=6G0q9Fx3chmEsQ+E9jI4mZL4BNuAnDBl7kdkKeu25nQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gADmWPBLUCXpX1e1IU6xMCsiMKTYKJ0jQPS6lR8UscYTAXH4YQsVzh7xTw4uK3P5Q
	 LS+OVpl7GaoTryxm1oPF9i0wzrf/1G5vIdf/b1VDAyvx5IAuMQB7L2NeDtHjWrt6Dy
	 QlO5jb11aZALk8ziIw15VgkbHFli3rdxlzJ0tDZAoakkwjEhjIURP/RdJTVG8yvuns
	 icoX6yzWYjwlGh6jOkQAx4j9uf3JV0ZrMDHO7Mb/eR8VIXgZzmb8ZmrnHEF9obwySg
	 tU+xe4P/IqbRMyntnKjEGpU2EH/aYRmmk+0UFD8OP4D1PxIfgl9rWC0Eh8jcuH7+Qo
	 gzHzOk1ZkO5GQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Jacky Chou <jacky_chou@aspeedtech.com>
Cc: linux-aspeed@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
References: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
Subject: Re: [PATCH] PCI: aspeed: Drop PROBE_PREFER_ASYNCHRONOUS to fix
 enumeration race
Message-Id: <179596941934.38991.9685777776951105684.b4-ty@b4>
Date: Sun, 29 Nov 2026 21:53:39 +0530
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Mon, 09 Nov 2026 19:57:44 +0800, Jacky Chou wrote:
> The ASPEED PCIe RC driver opts in to asynchronous probing via
> PROBE_PREFER_ASYNCHRONOUS. This allows the driver core to probe it
> on a kthread in parallel with other drivers instead of waiting for
> it to finish during the synchronous probe pass.
> 
> On boards where a PCIe endpoint driver is bound early (e.g. built
> into the kernel or probed from an initcall that runs before late_
> initcall), this races against the RC driver: the EP driver can start
> probing before the RC driver has finished enumerating the bus, so the
> EP device is not yet present and the EP driver fails to bind.
> 
> [...]

Applied, thanks!

[1/1] PCI: aspeed: Drop PROBE_PREFER_ASYNCHRONOUS to fix enumeration race
      commit: 39cedf243a0fff9b3374506a03d37c9502161889

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


