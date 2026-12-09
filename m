Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811210;
	b=SNoSbticmpejsRDJ6EeZEAXgAMDfKU230UxqpqscWfx4HhG9YSEH+XIOpRAnYNgIhuUs
	 TC87oLBVjBt/LiEwQv2fIU9+CePGbOhS/GUR+Wg0vC4eURp9eeQB9iLmjhdYj0dZLMFr0
	 g1MP8xo7Ukvx1pKFZn96iOq+qC9VAHF+3BbVHfyvmHfPc4+BIXW/eQhURXcdrtDHVKpKU
	 ZEbCYJJCJkED4sVNqkqEZ9xlRtDLJsOnDFl+H9PjTlORym8ieEE7M5y9mk8i9pvUZYjiB
	 Jr9KPKSrn5M/+DV814vVeWlgxeXHz2mCAQWR/R5KTU1VPNjX4qpn1sy3pwlfWLsoNrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811210;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fLMQc8s92TYp1c4O5EqxgEaQFeBk8JNnQ7knXIwRKws=;
	b=BXkCeqhXq2jgUIJ2rlfiVwVXA5LM4g4mFu5PUtCZVLXo7C9/m2qmioXAKaR64Yu0rnxM
	 eJYaVNK3hb5t3Pb83GdLFIrIm6fi8uMl7vd/MkXn5gwHaLt50N2DGD1NYW+9wg7kXKxc8
	 9VQubfEOjueGz3HR1JbnZlD3E+W83Nk3dOQSNHxlRXZGaGEmdINVxzAkEFfGxN6ou6B+w
	 z+C4m4L/1eK03hdVtngvLxgxlM6IRMKfjeJYyFvCiamvzpMYBENHMzh2MgAV1Cf0dmGAy
	 OZ5BtgpZtZCO/gproRZMb2TBQD1j/WEjoVjyr0tzc6u5B0S6SWX1c3myufaL6KuPAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834E2606A31D;
	Wed,  9 Dec 2026 10:13:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8821F00936;
	Wed,  9 Dec 2026 10:13:24 +0000 (UTC)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/5] schemas: pci: bridge: Document the REFCLK supplied
 to the Link
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Damien Le Moal <dlemoal@kernel.org>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Koichiro Den <den@valinux.co.jp>, Shawn Lin <shawn.lin@rock-chips.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org
In-Reply-To: <20261206222606.2922399-8-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-8-cassel@kernel.org>
Date: Wed, 09 Dec 2026 15:43:20 +0530
Message-Id: <179681120034.82809.7855405933888523639.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=835;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=S5sppBG4FytfeW85PkuOsE3ONtRw2vD4ESDlA49vX/Y=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGSnE8G0rcmX3nPFIDRjQbZ6aSgVQooosZfEnB
 9yzzxYeoS2JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxkpxAAKCRBVnxHm/pHO
 9TDAB/4yKrGwSgf2cRsLLWWsDG0xJDnLWhxTViqrXh3IQTz1xuxSntYMBwEJx58LlHYWwH1sD+l
 zFZXVlJkWpL/OQQkY6/jWLu7D+Xk0885rd0FcnpycmHUtb507tFxjAHV8QEin66jPlQnJzZ+8P3
 xQgF5m/49Fqd2Y78GNXLHsnA7zApnTNxUFsRbu1WdsOdJxZ7gCOLpNgdwmEFgqqvCHhi8BeVnVB
 +nlGprrCPTspfv+biI72mSloykaqFXiZcV0xx6RbX+s5gkytzpZ+rHhPz0mZsEnU8jXzV8EFNql
 kaaPZDnR6WnLLeRs+Yj7WeR5LPVOM+RpJmRYb+Pcf7o0/7tG
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-06 23:26 +0100, Niklas Cassel wrote:
> Several boards describe the reference clock (REFCLK) that the platform
> supplies to a slot, or to a device soldered down on the board, using a
> clocks property in the Root Port node, e.g. the R-Car Sparrow Hawk,
> Salvator-X(S), ULCB-KF and Geist boards. The Linux PCI slot power
> control driver enables this clock when powering on the slot.
> 
> Document the property in the PCI-PCI bridge schema, since the REFCLK is
> supplied to the Link of a Downstream Port, not to the host bridge. The
> spread spectrum clocking (SSC) configuration of the REFCLK can then be
> described using the standard assigned-clock-sscs property.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani


