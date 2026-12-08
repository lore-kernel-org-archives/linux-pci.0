Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760979;
	b=Be8zmx2j6zNs4CpbRs4LCwYsOl9TkoEaKNoMNawcmT++88645lkkG3WDzjLYijFWJpvA
	 nCAhKX46fMW/FCb2YHffhIZJg/i3wMslGHKRzWXmkEupaO2fEm/Z6fhJiVp/djlC2Uj4Q
	 Dzc6lFGG6gqKqRHZn8cwMlN9hKX7lf28HjfUEPL9tcWU6HZdrS2s+6V3VZ8bBudQWWIQ3
	 sBZmI+m0yidKmgXpXcE7E24HXoOiRU6fqDAybhLMWkRcfaezTW20fMe+FkmXFdU3iZbHr
	 45riAojgEOWKoZVejD6wy2CWM0IZYc/BUqnge5gjVihSISoVZOjfHqVknj+Ky9BETKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5M7hpCgR9m0BJ1+4rDt14jQB5wfTD/PpQHA4/A9Ozc=;
	b=cWBrxdoW1gY/Fbl5+9tZZYI5GyR5kflSOjHWN29IFI9jsY0wJP9Lw7l69MhhQTokzQl1
	 rTz6z/h/utbqktEUnw2w2vEqdXlKMNyJvsDgJfgM3z0VjrfljNHXNgYppbBU7qW7x5uZ6
	 FcBP6qFRLjQKYR3NRokJK+Wb3bt+rg87Y/HJ+nKJB+KIk2IXDe3h6OZNUCV3OBzyXXrxp
	 CL/JU3i/lN23u+AuCKF8xpBX1mxZFClcX69D3uC1M2LJzpMGJyoOQIG/IsGT8C9rqwlyt
	 bLP5MxjheTf+L16jXvdQDYIDdiYbjgFP2cnbeHr/5l8K29K+JevRV9qrBTnk0tYHhpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUZERS4j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32CC606A33E;
	Tue,  8 Dec 2026 20:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUZERS4j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419081F00936;
	Tue,  8 Dec 2026 20:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760978;
	bh=F5M7hpCgR9m0BJ1+4rDt14jQB5wfTD/PpQHA4/A9Ozc=;
	h=From:To:Cc:Subject:Date;
	b=eUZERS4jRZpHJq2fXjFxEZs69tRimJ2ASFHACcK+0e04D4nrmVChm6rIhSS6CROHm
	 nWDr2AxT4brfofCt3nSYDEAiE05ahSeJc5z7WkJsMeWPYSwA1IdgBqPTod40yUy+Hm
	 RFEI19NQgTdYdMXgUWZtZRUyi/8nUiNrUHVf6QFabEp/92/ZDhy9D5b0t4MCtJSUIA
	 8HT+8bn+bs7m2fjfxXC8+aM5Yh1vR3REL1ppZCAXr1R6H+LMMWoPha1EUWu6X54Dq3
	 zMyhTZudHCWanbYPqdkxoR5HEOtmpnahws/0sxVXHFQpF1yubLrHikQBerlsl0y72k
	 bE9EQ7aiMmTdg==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	p.zabel@pengutronix.de
Cc: claudiu.beznea@tuxon.dev,
	linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH v2 0/7] PCI: rzg3s-host: Fixes
Date: Tue,  8 Dec 2026 22:15:58 +0200
Message-ID: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

This series adds fixes for the Renesas rzg3s-host PCIe controller driver,
identified while working on support for handling link up/down events [1].

The patches were previously part of [1]. Following the discussion there,
they were split out into this series.

This series also includes Ovidiu's patch, as suggested by him, since it
is needed for our testing.

Please let me know your feedback.

Thank you,
Claudiu

Changes in v2:
- addressed Sashiko review comments; each patch contains its own
  changelog
- added "PCI: rzg3s-host: Track the controller suspend state" as
  result of Sashiko review

[1] https://lore.kernel.org/all/20261019065025.2146539-1-claudiu.beznea@kernel.org

Claudiu Beznea (6):
  PCI: rzg3s-host: Track the controller suspend state
  PCI: rzg3s-host: Follow hardware manual clock/reset initialization
    order
  PCI: rzg3s-host: Fix runtime PM handling in the NOIRQ suspend/resume
    phase
  PCI: rzg3s-host: Create the INTx IRQ domain before setting the chained
    handlers
  PCI: rzg3s-host: Initialize the IRQ domains after the IRQs are masked
  PCI: rzg3s-host: Drop read-modify-write approach for the R/W1C
    registers

Ovidiu Panait (1):
  PCI: rzg3s-host: Fix NVMe resume errors after s2idle

 drivers/pci/controller/Kconfig           |   1 +
 drivers/pci/controller/pcie-rzg3s-host.c | 134 ++++++++++++++---------
 2 files changed, 81 insertions(+), 54 deletions(-)

-- 
2.43.0

