Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416059;
	b=Bf9LToJaZbl1RPwoqUBrhvoFSNcpgXTZdN3I2zCZD8Mrnn2wDliVHz7mV5CpTwZC9eP8
	 pIpioiR2891ncH92W56n4+KHcetWLwq5AqOWMjduA1kiM+o2qqXTlIYSfRQQl/naxzjmj
	 wAJrO7MuoR2G4ewTsge3M5cgg6EbohZWQge1x5gRoyi2kbA9G0Rau4t7z5dFGgP4O9Re0
	 Ya+OmXjPfhSlyuL+3zC/sPCn1tqZNBsmI0xIdgn/p6JXcl7faK2rDRQigF/TndCD4Shwx
	 f/zY2LIckTtF3dNj1M+9MKRzyMiQJOCxrmVwxuNvA/ECa/ekDXZHe1CRCvgeikLMeJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416059;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JJAScCTUFA07Psuxm1iZ7ZNiRKT4pYAV++hAYrPglk0=;
	b=F5tvhMfWwsbD64mzfTNbzkG8RHLYf1SAe/nXs9Hd1lC8q3oCfWEQy+bNVKqsQ/86S5DG
	 YhvUomUDvndzbJldtcumpFVcGEujZOfRdo15Wh6ArjnlZvJc27sw55z9SEpDsY8OqFU4q
	 vR7/Bxr49cot4kcaKR3lBuFEP/wGyduQDtzNb4hx1Lj8FQVivb1kwu0418tC+/zyb4JUP
	 tNO2ekEZ7JwxMg7cWiv5N83w5gOiEuY1usuARUu5+wJIk3G701lMZY3UTXgLF/XbR5Msc
	 W0doBrOb8KXxngDx7KtY1IxePyJ7RSdpQMCoE41ioGvpwayf+EoOCvuuwQEZnOfsvUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD8ZoLN6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F26606A322;
	Fri,  4 Dec 2026 20:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD8ZoLN6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5401F0093B;
	Fri,  4 Dec 2026 20:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416059;
	bh=JJAScCTUFA07Psuxm1iZ7ZNiRKT4pYAV++hAYrPglk0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gD8ZoLN6yDtko+PN5aQnvA/ov0wrhX1oEpzrd0+yShv281ARuqatS6MdLEIj0Isuc
	 Clibq0DFVsPe9CAzMnE5K+ytCixghWcdN7ZM5CQaXItLNo0v+GLTLemHQdC/rKovL9
	 88CWNmWYTGRtHoDJaIr+ib053VW0tAulfsEMBmU6Em+ACpw/6G2pv9lWnnnv1bs47w
	 NlxNu9uQPa7JM8NvwZOwYvARYoU+ZiOAH9X8NCn/FTcgUZDn6lgY0sHyCZd68AGjKt
	 unH9bctEQgwzWe7e7lLIW/YGrUPuE56AVMG96hpWI5AQDpzkt6m3rc6i2SpxCV/uov
	 wrLLH+y5gTVKQ==
Date: Fri, 4 Dec 2026 14:27:37 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Frank Li <Frank.Li@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	mhi@lists.linux.dev, Kishon Vijay Abraham I <kishon@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 07/11] dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
Message-ID: <179641605715.1173308.9817664490954999393.robh@kernel.org>
References: <20261122-nord_ep-v1-0-6d8839ffa9aa@oss.qualcomm.com>
 <20261122-nord_ep-v1-7-6d8839ffa9aa@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122-nord_ep-v1-7-6d8839ffa9aa@oss.qualcomm.com>


On Sun, 22 Nov 2026 08:26:20 +0530, Krishna Chaitanya Chundru wrote:
> Add the qcom,nord-pcie-ep compatible for the PCIe Endpoint controller on
> the Qualcomm Nord platform.
> 
> Like the other DMA-capable controllers, it has three interrupts, requires
> an IOMMU and uses the same five clocks as sa8775p. The instance that
> supports MSI-X additionally exposes a dedicated MSI-X BAR as an eighth
> "msix" register region, so permit Nord to carry seven or eight reg
> entries while leaving the other controllers at seven.
> 
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/pci/qcom,pcie-ep.yaml      | 38 +++++++++++++++++++++-
>  1 file changed, 37 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

