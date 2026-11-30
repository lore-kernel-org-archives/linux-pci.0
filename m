Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031266;
	b=zF0yFBZs4FUUoZmGzYCuk2H72bnhWc3TPsxmiVGq8rZeBaAoc/RT+L/DQNNPrS8M/W23
	 BskY3SalFvixV7RiUYk8POMWvKyY9fI1Dgx/BEf8dYEfWxi6y6gdX6VclnLuDNj3hbtmc
	 3aJGLyVeFvbrPCtz9GBSRU03YYyWMshcbOeCskD/etNCOlAW/EgqNHswEdvjij9S57Wed
	 1c8c+sQS3CGim4cCaCK7nK9fVGZrsxFODafvyIlHtuZNDOod0ac78Y2HYUwl3NaV8syZV
	 uxTiKS3sQ9OG9k7YwFAUnCRIrtfpTaeU2/sh8uD5/6u+e9t2ZoN8K4Dq3DGNeOyvQ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031266;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ZnOOaGqU0Zx2W760mN+zWoz9X6OJJpSNomgNwyOniBY=;
	b=N8LRtO9M8IQFwsrKb0i4gt9UMBWFPQP937lMHNaTZV9T8MhOWHoVEMVsN6U1kA2g/s8f
	 wP0oyrUqZll7x4hKJB8a8WW0ZUsERSXx7AFHD4pCL73FUAQuEEt2dGurW53vIJhU/s/DG
	 fEBT67jP1bCjh9EJisv2aUhU/w4Z0s1HevulBbDDhq4tNt73wAAIvSam2ZrSlMuBVHEXv
	 Sh6ewXuwEqP2bvxNGP1HQdlGN7OFZLA9dNESiQqLGaIrV+fekc3QdLnqcJd0HroItK6l4
	 K9bnTMA/vUZVDpGozM7NFHRH/z8pslTTLp5tPDIW3XvKoPkIIw1nrw0kL9DLFZYe8zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFoTiJ0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF81606A332;
	Mon, 30 Nov 2026 09:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFoTiJ0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BB61F00919;
	Mon, 30 Nov 2026 09:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031265;
	bh=ZnOOaGqU0Zx2W760mN+zWoz9X6OJJpSNomgNwyOniBY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BFoTiJ0rLvFTkWSxG9bmMbrNzP7ye+Xxfn/QA+yxmwBKp64GntgArwSlPaClfQKk1
	 3kfVrmpPP2QAOqyg2lGHP2xIOxjJpb6x32Mv+2/JbXL7zMPt6Oo4TFCroh8TPkGzo8
	 pvbzhTLInoPE/f9rkFARC1w7+i9Woj2X7MEVREyuMEognOGHeQsed6UrIA0CC8/f1T
	 iaJSz6kExtFjj8NHeMeb2UzfHMVkEPBpQptne819d3au76IdIBsKi/5kpkx4frnSge
	 l2e2MCDXnxJrnFmxpYDHCX4TqUFQpzQ7FEJyyfpyGZWALLw0O1rVgFbxYwJfjRGQxV
	 SaR2wBxX19vVQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pci@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-monaco_ep-v3-0-7fe227cdfac0@oss.qualcomm.com>
References: <20261114-monaco_ep-v3-0-7fe227cdfac0@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 0/6] PCI: qcom-ep: Add PCIe Endpoint
 support for Monaco
Message-Id: <179603125980.22856.6633130298071699280.b4-ty@b4>
Date: Mon, 30 Nov 2026 15:04:19 +0530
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


On Sat, 14 Nov 2026 06:43:02 +0530, Krishna Chaitanya Chundru wrote:
> This series adds PCIe Endpoint mode support for the Monaco (QCS8300)
> SoC, which has two PCIe controllers capable of operating as Endpoints.
> 
> - Patch 1 documents the dedicated 16 GT/s x4 QMP PCIe PHY compatible
>   for QCS8300, correcting an earlier gap where this PHY variant had no
>   QCS8300-specific compatible of its own.
> - Patch 2 documents the QCS8300 compatible for the PCIe Endpoint
>   controller binding, with SA8775P as its fallback.
> - Patch 3 adds the corresponding Endpoint PHY register configuration
>   to the QMP PCIe PHY driver, reusing the existing SA8775P programming
>   for the 16 GT/s x2 PHY and adding a new configuration for the 16
>   GT/s x4 PHY.
> - Patch 4 fixes clock-enable ordering in the qcom-ep controller driver:
>   some platforms require the interconnect bandwidth vote to be set
>   before enabling clocks, otherwise certain clocks can get stuck off.
> - Patch 5 fixes the existing pcie1_phy node's compatible string to
>   list the new QCS8300-specific compatible first, ahead of the
>   SA8775P fallback, matching the order used elsewhere in this series.
> - Patch 6 adds the Endpoint device tree nodes for both Monaco PCIe
>   controllers, covering register regions, clocks, interrupts,
>   interconnects, IOMMU mappings, resets, power domains, and PHY
>   connections.
> 
> [...]

Applied, thanks!

[2/6] dt-bindings: PCI: qcom-ep: Add QCS8300 compatible
      commit: c8cdc9fe39d73138246a7bbbc7d202ed9809d8fe
[4/6] PCI: qcom-ep: Set initial interconnect bandwidth before enabling clocks
      commit: e6bc973ce2b273f0e48a1c73006fdd65532d3b50

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


