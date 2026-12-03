Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290353;
	b=N7qoLu7W4cxKLqkzw9y0iMhkFHYqV0zm5z6Wn88qp46ksjZN8z6ob8ebcGrNUIkXlPZf
	 GjPCXyc3u+0lN+9nnIlDRjxIop69TKgHZY0BmUTfytS3qGghXwzC0EJ210xnrXOCRR27R
	 qzbtiZdBny6+Ia/QGwo5o+EL4ubTVS9xs8V5FOpGF+vXDBRwTY3OnZBDJBAFzddjeu/3W
	 TdCcbpdMexLQy96PchdqFRBqCYKo74EKPrrNUVGqqBLgYj5wG+ZaTiL/S+/jdfl64R8Gw
	 d68d43g8uOWf0Dd8PKzt6QAoJ33jjIqQNc3n0SxvgAA3/bJcbN316fus2mDGKXzFYLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1WEXr6vdQbCoVFaN/kflF7RGYSS2Ku+VJ4jyWD888bI=;
	b=jM5OJKwH+pgpuIbVSG3a6pBrtnkYzpDMtpW+yYVDSg46mqq9JkuUyIND7MzY0MMFiEt/
	 3ftre6Kwuk14Mi4C+zTCP3QfLijz73L0oJ68K8F/1E16bZH5tfVbe0Q1K3K95Ph+ONdcl
	 m3gaFk3D5MwvB+k4JOQuXcg2ML87ni09uVtoNN6rNYpPZMHPkbNpMPMiFjoWjrRSNmEUf
	 EHdkFZIYlMRZd8hiDvyGyyadJB9xx+FGg8CoI5WEPXhqwco/npRYi7zpYW+TQmwuehnV5
	 lyo9dGrZi8wfIczxtPFkHag+xA/ZvyHfvEwMv7utQrhVZWoDJqdX/AJMQQpXhom4VLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DznEFdkF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24B8606A333;
	Thu,  3 Dec 2026 09:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DznEFdkF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 244151F00893;
	Thu,  3 Dec 2026 09:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290353;
	bh=1WEXr6vdQbCoVFaN/kflF7RGYSS2Ku+VJ4jyWD888bI=;
	h=From:To:Cc:Subject:Date;
	b=DznEFdkFwBCGcWKE3joAdMDR45KeqnbXyxZM4+y6htQAR0eDAMHCIbeELVJ5rlziH
	 EIWqP5vGYlbuZXdyqRyAJ963UzExix0xihj8gonbA3UHUI+WV2zoMHRCX2bl21EPpR
	 20LQZ9zXKA/lN9lHagEcKZFJJWEQCH6orouvieUAlkaAH7cQJ3hWllRlwxsTj0kBd6
	 Nfrym9pfQkKWf/kt245b+Uf34qxoMt4AxwA5jBBtNKczsRRnMdClSTy3uQjDUaV3w/
	 S/d/plIF19u/wi06L6wSxj2Yk6ItLmu/P5fkMWDM99HGDmXeZnKj1c3SJqx3T5p03y
	 cDQbzRaol52gA==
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
Subject: [PATCH 0/6] PCI: rzg3s-host: Fixes
Date: Thu,  3 Dec 2026 11:32:18 +0200
Message-ID: <20261203093224.247349-1-claudiu.beznea@kernel.org>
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

[1] https://lore.kernel.org/all/20261019065025.2146539-1-claudiu.beznea@kernel.org

Claudiu Beznea (5):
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

 drivers/pci/controller/pcie-rzg3s-host.c | 122 +++++++++++++----------
 1 file changed, 68 insertions(+), 54 deletions(-)

-- 
2.43.0

