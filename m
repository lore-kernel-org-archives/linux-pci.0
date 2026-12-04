Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422968;
	b=TfVxdq2QetyAuc/fl+3Isq+BLMs64Q1gHyf3fEYcl/1iZZAvoy03qqLqa+/uL8FuEnja
	 a2oAnNERY7HyIsf0oNLmNJwDbu0X9hNYyyM/Hvnkuy51jtjUlybJ/dPaoRkGsoRoEKd/p
	 CUAs3QaPrcVOZscSny9OLRIGfLKDaXrf5Jop20GpqNZ/DRawF+ATVDelR1xfPHDextW+1
	 yrkZXmZ9rjRXU8omGBxuGzP+rdES7Y0iwiK5uztRCOx5ko2p/HaJuWUSfVxDS1FwiiQwN
	 ccz4rvJ8FkkOzR0/nOJXT1K84VIsG9OAaNyg+njilnlEPUqffMSg2oxvjjkewHXk4iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9tyMkUr9+zYWv3mAdl+/oTYNIcjMUy1JAChBbK6vIio=;
	b=o7oZuxCUxnFmjdL/j1m/BJuL24Zp/ky/8jtecVjtQ/tUL+ooXLipHGO0Uz8AOY6i2d0R
	 feoN509sf+dNkpUFIEdNBFfNv3MIvfi0zx1MOamWEP4soTPqWhQgJLFJJk67tHLxu+/1V
	 jLZN2W550UOT0mb4G5G0bG2mxekTqnBSSHuEkL8Ol91iR/19SurO96K3OnG86cIRfLCiZ
	 D3wuLZBzcbjzXblER1BsS+5OExdbuiPN/1hJrtJohuJozdXdMRDNOs6QVuN3Reg9PdBuo
	 mZOc3lhWZYsuobMlcdkapc86mgNpppNGRzv0C5WZ9sNmYmAa2vGxioec2Wjv5ykFixg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l2oM/nEx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E65D606A32C;
	Fri,  4 Dec 2026 22:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2oM/nEx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422967;
	b=zr5lZ4QJiU+UzKo8g0o7DV8vbBxueoECHCnryQrAxX1FCDL8lrkgB+uo2z/4opXMzrWb
	 0tkxkdg9/g0+sHcpzk7FMg6jRrcc+csRIrwdZef0/5wlt1ZupuejBMv+AdRWhotv56awO
	 o34BxaqbQHMytNHvIEcRQpXgDze6ABMTZTMeW1l5Ozckuccl75t2XUBjOtPjhj6rlpFqf
	 r/Zg2Gu9rfwFRfc1ncbhF3rLTNVcxjXkesgPyD9EMdE11CxkiyLv0CBvvDcpfFnp4Pu1F
	 3mQ782vcmNMCXwgR4bzrorD+9+Sp8JnsQd4FRMKpbbQDOJCSqGVhAGX1tAsH8KGy7RA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9tyMkUr9+zYWv3mAdl+/oTYNIcjMUy1JAChBbK6vIio=;
	b=C1g8/vcrGPTWhRwxKztP0+4KzQ22T34KYAWRkfG0WM1ar3EbaiS9rxSevneGcff2Duwf
	 AX20VyRC4e9lAvrAwg0qlBBR5ewHVyriJeNI1vmHTF4dAhKMUUZL5bHFt7rKFoTIg0mz2
	 drTd0nbbxjCbbU4sF8E9i+CbQqUf4TEcw7UhxsC/vv/ie80L+c8Y7+qy/A9VWKeUwUTzg
	 I9qwI9LPyRV9XRMRoXdt2/2bzJDHof5FbzXBZ0/a9HRJORwzO2Q3eTEJxiq9mv1wvgilv
	 oSSugS3OhTCf1mfs2eDuwxjWS/EBfPycAQePPX0mxLHjYjF9uOHR2/dM81druPzKOXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 283CC1F0093B;
	Fri,  4 Dec 2026 22:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422967;
	bh=9tyMkUr9+zYWv3mAdl+/oTYNIcjMUy1JAChBbK6vIio=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l2oM/nExOgb6P7Vj2PZUDyOMb7Bs8X9+QXnLP++k+1IUEQTcgyqNYvNrRo66uSXm1
	 vcW4T4zXqkI+vdbe3PkSoPfCbiDAJtCvVDMcxsCiDZ7iFUSfnT7nwuSKdqCv40RtZj
	 IP+Olse8b1O/aoYlTESY4pggmbyDCv+NvCg8aF9b5RPhR5UHoY4hftkJxA5aEG3WkS
	 PKAHeq6PH3ffPTM5HV3qKTdjsBwl+YBCtb1X+KdAd/H6/vbd+gm1Y8bBA/ti9q//cp
	 8bZfjj1A1wWKkOKdUkIOnEzMBsPTJVGlT+WiBNY2H7DqMbwlYKEFdOyJ+5oBNVC66F
	 J8eYHwv9eNjMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD46D50093;
	Fri,  4 Dec 2026 22:22:46 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 01:22:45 +0300
Subject: [PATCH v4 1/6] PCI: dwc: Export the multiplexed MSI interrupt
 handler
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
Message-Id: <20261205-b4-cs7542-pcie-v4-1-6d0101b281b4@gmail.com>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
In-Reply-To: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796422965; l=872;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=Mna9V2FvctfGCov2fj28CrWMP+FmQdEcH5a5uq4pt5U=;
 b=dln1TOShnvuhWFkakrVWolPGjRvjo7+LrRntKHs0AjaGw58EGYJb2ulR+ZHigLDECKEJl+56L
 4tusnkft6EGAVADcDZveBWkZ0lWnYJN6oyVWOqqYwcXroxTWafu5/Jk
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Allow modular host glue with a combined application interrupt to dispatch
the internal MSI receiver without installing a second chained handler.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index bbb02458a..1d076bb62 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -85,6 +85,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp)
 			generic_handle_demux_domain_irq(pp->msi_irq_domain, irq_off + pos);
 	}
 }
+EXPORT_SYMBOL_GPL(dw_handle_msi_irq);
 
 /* Chained MSI interrupt service routine */
 static void dw_chained_msi_isr(struct irq_desc *desc)

-- 
2.53.0


