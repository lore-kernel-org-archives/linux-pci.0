Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514606;
	b=KobW9vmapM2my6u6jqnbuX2g2e3F6s9DMNxYNJrlDSwa+DeFE/F+mTBY563DFb8W5d05
	 uRx857z7HC/hiDgn5ek/E5ZtueWyNcPh3Z2wzTJMTuawQsFO+6PWUKYA5layICD1/iVur
	 CKYqIxbY8VWgxSujatWP5COD6gp57cMbnPe6cZVo1/Jzp5NofvNtCjzKt60P7BFwN3mNq
	 7UF26ZwP9vFdhTC4UhRawKDMQQZ4RSArWMiS7EbcqpZycQJu8emarfxMx+CIUdIGkOKLe
	 DzjZNDq9u7kIdZCuIvFFMu4mLe9HteH+OATW5jYn/cwbpdpVMe5z4T7ebLaeJshXYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514606;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0h/6h2A/b9nX4i8vozlGQwo7JUlj0+r6sEO8dVxTLds=;
	b=gtxNyjc3/Bcz+xpoqtIi2YwXAoN8RWyD039riYx5B3c43bi/0rmZlz68qy0xxtTWp6ed
	 9EBg6+WWyPEleki367pfqWzzL7zD0EGLUh1gBifCGT383g/7ONgw/YbM4aZieE7PkLB/l
	 xeryDubz2L5eEqS5+fQRk4a+5up4XRFKzVtnjTQzViGqASN/SE/ZMHBp4xRFZrdT5UoSo
	 X5hfNtd2EudQJHGNGQolTnnJ2pI3oENuVpqvUjPBaFSXg707xJzAdfcUEkHV/rXW6tYOr
	 LsMPzmnxiMdZ6XEP3JPRdA6FAYacHhUK0kUwRtbYYoJGYLxDyIYe/GXE4GA6BKdwf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCD6606A31D;
	Thu, 17 Dec 2026 13:36:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CD21F00936;
	Thu, 17 Dec 2026 13:36:40 +0000 (UTC)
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
Subject: Re: [PATCH 0/6] PCI: armada8k: Add device/MAC reset and Root Port
 reset on link down
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Shailesh Rokade <srokade@marvell.com>
Cc: linux-pci@vger.kernel.org, dingwei@marvell.com, salee@marvell.com, 
 Andrew Lunn <andrew@lunn.ch>, Bjorn Helgaas <bhelgaas@google.com>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 Gregory Clement <gregory.clement@bootlin.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
Date: Thu, 17 Dec 2026 19:06:37 +0530
Message-Id: <179751459730.62896.15227275256706455707.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=974;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Cji9H22TShTK5xpxEpmGDpVrtwDExcQOWxbzlNRKe48=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI+VofA82uUPlUOHkXemg8Qpdh1XH0zjGUXpYY
 enUVCaLokeJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayPlaAAKCRBVnxHm/pHO
 9SgvCAChHRHNoU3jixMmr4TL1LtQevFLlL/wX+55FcHxnt3UolRQIKh3iNkbu2LvrWtwY/oawDY
 M2CvGr6yFJkO26zMSAHSxr0Os13UuP3PHbG2wqDJSI1U3jJ9JLqICpV2q+Z3Kwvv91Ea7COANS2
 gGan1XtV2FP47J0R/vkQ1HFeqN6I3vCI0uAvum6J+qm43vPFQiyZYfwR8+jE69sANGSmoHhbgfP
 NO90ez00goVRKDlkl8RLxb/Vd24r3NsS6rE3pjTkYFWMZ/i84/GWkOMF5vrrdHwJaIFsk7c/jze
 Ll1mp6eUOnDMJCVVhif2yG9CdaSmazKcpIXHW5kycsMlgjgn
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-11 06:09 +0000, Shailesh Rokade wrote:
> 
> This series adds reset support to the Armada 8K PCIe controller driver:
> device and MAC reset through a syscon, and a Root Port reset when the
> link goes down. It builds on pci_host_handle_link_down(), merged in v7.3.
> 
> Patches:
>  1: dt-bindings: add marvell,system-controller
>  2: cn9131-db: fix PCI reset-gpios
>  3-4: device reset and MAC reset
>  5: cp11x: add the syscon property to the PCIe nodes
>  6: Root Port reset on link down
> 
> Testing: SONiC-adapted versions of these patches were tested on
> Linux 6.12.41 on target hardware. These exact patches build on
> v7.4-rc6 (the driver object and cn9131-db.dtb) but have not been tested
> on mainline hardware. dtbs_check has not been run.
>  

'reset-gpios' is a Root Port specific property and also PHY. You should move
these properties to Root Port node (check Qcom, Spacemit) and parse them in the
controller driver.

- Mani


