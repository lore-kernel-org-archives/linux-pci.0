Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812400;
	b=HtsKpRYQWXnBzAkJSYOh7+e4Ruxv+BMH8kgVJ6ueT96SAJG7ZJWuAzZmEPfjwNtn+m6f
	 PeUms/Vu1npO4fMND0Jr4HGDO8flLgvItyimsiLFzF2cAFX5VT/2neoO0VQtqdbAcCrcW
	 1Lh/fbfaeGN5aL1o2k06CwuVfj+yUR9zzZEuFbOO4ZaNGGrKkc9UGVYg42NR58XnF7fNR
	 jER/eTZwFvQgW36bFNb8qL4cQZKzJDQPc+HthhTkCUiDuxv1OBgnERGz3Aon77RIpNHP5
	 gnSo0uZth6NBQLk0oupVUZUqDQByj8zHTDYzqBu0Fe9I0cMrsOXEHqqiENdiG7rz/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812400;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5guSLIJN2D6PbiSdpuWXe1SZYrR0YqzgXB2MQZm3Pt4=;
	b=DW/CpVu/nPvGkTp2n9eIqrdKVwBZIrF8CHpfy6xfK8n4d3V+/rYNR5TlG4GlSjznbnii
	 XbBRd6H/nxmvvpeW9xGtD9n8a6meqYf5DQEk77clFrOhXrbFjiLK518hTEfXpO568YNr7
	 QUgGQsTFvxjiJoKmhx0SbDZ/1haIFiWoQvU0GeR7AjjHJ6pbh5MADPEkkQVE6Lpgc27w+
	 OMPU8sdmHYGThSUZ5/KJBslw1uCkKffuyZnlTK/b69o9VxM1oqUUWa9xOZkSqW1+z8yNF
	 7gChY3SJrP7sIdl1d3tMfSj0aXovZSzq9aTqDNyvxnM9WInz5kev2Vo9EokKr6vDisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37EF606A31D;
	Wed,  9 Dec 2026 10:33:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E97F1F0092B;
	Wed,  9 Dec 2026 10:33:14 +0000 (UTC)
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
Subject: Re: [PATCH 2/5] schemas: pci-bus-common: Add 'refclk-mode'
 property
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
In-Reply-To: <20261206222606.2922399-9-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-9-cassel@kernel.org>
Date: Wed, 09 Dec 2026 16:03:11 +0530
Message-Id: <179681239120.82809.15432175055695837546.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3734;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=d58Ha89ddumLmFYBaVl85l7sE1hQ0E+WCTVdPMdqVJE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGS5qvgYux/oud16+sE8MP70CCgaM7K6FrWqLM
 9dpGAfGhDiJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxkuagAKCRBVnxHm/pHO
 9c5tCACPTI0vizi0v4m1zO9nbdchSQOQjXTSbr7rpna/f7lX1aWNGUob6eXXSA62Ie54YPhctzF
 Th/EIdyjc1UDmOq4N9OxHw6HWOxkozd5UZlXnW6ISCJ872EFntGtZq8g2zirkAZnJwoF7b9zRkZ
 /SrtRIa2XxI/pxLKkF7LJnYeVSDeG0/T4vrPl4OMUpx5+q3TlDkt41a7P9rf9v5E848FW5dM2Ea
 MXFUXqc3W8irbGyUeR5ig8UigOoSrrs3GP4/OSDyuQEct/4+iqN2ZPRgftiORaJvEvqllaZUVts
 pKsF+LN5AHaMO3SLJMpLH8EyX4J8Yz5gCU4cIgCUBKsPQLMd
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-06 23:26 +0100, Niklas Cassel wrote:
> The PCIe Base Specification defines a Common Refclk architecture, where
> both ends of a Link use the same reference clock (REFCLK), and separate
> REFCLK architectures with No SSC (SRNS) or with Independent SSC (SRIS).
> The architecture has to be known before Link training, e.g. both ends of
> the Link have to schedule SKP Ordered Sets much more frequently in SRIS
> mode, and some PHYs need a different receiver configuration for separate
> REFCLKs.
> 

You should quote the spec reference here:

"PCIe base spec r7.0, sec 7.5.3.7 Link Control Register"

> The architecture depends on how the REFCLK of each end of the Link is
> provided, which is not discoverable, and which cannot be derived
> reliably from the clocks described in DT:
> - Deriving it would require an absent clock to have a meaning, e.g. "the
>   Root Port does not supply a REFCLK" or "the endpoint uses the REFCLK
>   supplied by the host". In almost all existing DTs, an absent REFCLK
>   only means that it is not described, so such a rule would change how
>   existing DTs are interpreted.
> - A Root Port which supplies a REFCLK to a slot has the same clocks,
>   regardless of whether the device in the slot uses that REFCLK, or a
>   REFCLK of its own, e.g. an FPGA card set to use its local oscillator.
>   Describing the latter would require describing the REFCLK of a plug-in
>   card, or of another board, in the DT of the host.
> - Both ends have to operate in SRIS mode if either REFCLK uses SSC, but
>   the SSC configuration of the REFCLK of the other end is not known.
>   Always using SRIS for separate REFCLKs is not an option either, since
>   SRIS is not free, e.g. DWC based controllers do not support L0s in
>   SRIS mode.
> 
> Add a 'refclk-mode' property, which describes the REFCLK architecture of
> the Link. Who supplies the REFCLK, and its SSC configuration, are still
> described using the clock binding, so the property only describes what
> the clock binding cannot.
> 
> Today, this is either hardcoded in drivers, or configured using vendor
> specific properties, e.g. "nvidia,enable-ext-refclk", "nvidia,enable-srns"
> and "rockchip,rx-common-refclk-mode".
> 
> The same property is added to the PCI endpoint controller binding in
> Linux, so that both ends of a Link are described the same way.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
>  dtschema/schemas/pci/pci-bus-common.yaml | 30 ++++++++++++++++++++++++
>  1 file changed, 30 insertions(+)
> 
> diff --git a/dtschema/schemas/pci/pci-bus-common.yaml b/dtschema/schemas/pci/pci-bus-common.yaml
> index bfac42a..5480c1d 100644
> --- a/dtschema/schemas/pci/pci-bus-common.yaml
> +++ b/dtschema/schemas/pci/pci-bus-common.yaml
> @@ -160,6 +160,36 @@ properties:
>        not to advertise ASPM L1 Sub-States support if there is no CLKREQ signal.
>      type: boolean
>  
> +  refclk-mode:
> +    description: |
> +      The reference clock (REFCLK) architecture of the Link, as defined by
> +      the PCIe Base Specification. It depends on how the REFCLK of each end
> +      of the Link is provided, which is not discoverable, but has to be known
> +      before Link training, e.g. to configure SRIS mode, or the receiver of
> +      the PHY.
> +

Since this is a slot specific property, I'd prefer to constrain it to bridge
nodes alone and not extend it to Host bridge nodes. Any platform that wants to
use it must describe Root Ports in DT. This means, Rockchip platform should
switch to Root Port nodes as well and this property definition should be moved
to pci-pci-bridge.yaml together with the 'clocks' property.

- Mani


