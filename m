Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698477;
	b=xeHL6TbrK5TToN8xYJy3JDnDu8sbANBNrrNT2wzdHZdTPPxP9oC3ptSZZFEV4aX/t5tU
	 DAcws0EkGxhEK59nrQqxlELfQG/PPBmAvW5LK1BNerXK6comsU8+2efL7SaSSv6RAgXR4
	 uID5Yfc/lPZ9Cye1QsBTZKO35S51pgJGQIZU0HBm5f/+yLEo1G9HM8eLosMOav/5e0j1v
	 o/mqpEZRebCVhe59jNCapxD615QPdgy3EkTQlYBlr4v/PAnnZ232i+OqTnrvPmmRukyX+
	 ngmOPu9JraQxraBNuzIAzUxvJynzPiK+NV9/Em66jMcylPmQl7eOfPkFWT4Yv+6aHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698477;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lr/h3OEU5iRwqTAX0x/G9p/1201Um9CiRhFcJhm6s/U=;
	b=kAhgntttdyDogL5blGB/Oatx1bQl7mxXD6pSWUbICKCXZIWhnEZ55X+v066bGWua8+CJ
	 zYRoO40IHkfQcp+sclk9BjL2gMmOYpJF4s5z/PcXo/3eHWh5ov+9SBi0okNAUXYP6lIl2
	 65j47UfUKY9GcztbXQgL7Wf/BTCB+HKazGlu9udZJLNFEb4kqT5qH4AF7ApbsnLv+7vJ8
	 HOlH742y7aL1KK+LpQDtW7Jp3oL/ri4uhJOMdkMvoBTB6MXxLUnn2ls90Se5maICfCbeS
	 bjL2QGm4opNHKu200ET4SrViMq+2SvDGaOlKfgEN2ZQ+s1D5u3n8Anj4OuGyx8g5jEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMok8c7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB42B606A332;
	Sat, 19 Dec 2026 16:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMok8c7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD381F000D9;
	Sat, 19 Dec 2026 16:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698477;
	bh=lr/h3OEU5iRwqTAX0x/G9p/1201Um9CiRhFcJhm6s/U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dMok8c7DSLGozXuCAZcRsaoLScJyZjk7PlSsBx4wS6EoDecMcb69yDTOgbyNkzgTY
	 368nrrBKdjrPOHV5j29omhCC/y9c2IGXmmP2VYcW+rz4Tyf6RlUIHmOEkfMC69+qtK
	 5iy2mCwEULFhext0Q73cYQFndfb6XWhZUs8TqP9MnJ6tPFTIXjwkbdkY54FhxvyZCc
	 cwXjIvebkXmDIRgu8W/H5hRkavjD4aWO/pZixIffH+wtvNhE+XaXCoUeQKV7pVNOTW
	 uSgF0aycpVj7Z6+NeffFr3xH1MgNaSFKnQ5jWIRkp4+7/TagnGy9/5zzZr+cP0+8Y1
	 SP6zgs9DnJ4OA==
Date: Sat, 19 Dec 2026 17:41:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Conor Dooley <conor+dt@kernel.org>, 
	Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>, Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>, 
	devicetree@vger.kernel.org, Rama Krishna <rama.krishna@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Shazad Hussain <shazad.hussain@oss.qualcomm.com>, 
	Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH v5 2/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add
 compatible for SA8797P PCIe
Message-ID: <20261219-hissing-divergent-frog-c46cec@quoll>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
 <20261218-nord-pcie-fw-dt-v5-2-972d331ef5c5@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-2-972d331ef5c5@oss.qualcomm.com>


On Fri, 18 Dec 2026 21:13:01 +0530, Mrinmay Sarkar wrote:
> SA8797P is the automotive variant of the Nord SoC. Its PCIe root
> complex is compatible with the SA8255P PCIe controller, so add
> "qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
> and reuse the existing binding.
> 
> Allow up to three "ranges" entries to accommodate configurations that
> expose an I/O window in addition to the non-prefetchable and
> prefetchable memory windows.
> 
> Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




