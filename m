Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244459;
	b=zsV1NKMb7JGPd5W/v0DIBTmYwmbNRGljJA13UeIBYC5G53NNi4me/HxRWcK7OwBuqw8s
	 HFyCyhKyHRzrWpXnomwWCNMhymMlbufYTOdRzLWW5VN7PoUdZ5Wx1kl/psEpPYywRcgSk
	 /owlIao4UlnoNwXDwzSLTIh1V6TdWkMqnl2f4FKC7BTZG9HqT//GJLIhzJb5I61YP8pFp
	 +HBh6uAWZYuCSedAM5z96TuiduaUL6eu9JUz1liDY5ZI/xch5D8ATeL3VVAI5yGGyKXb9
	 SSZ2vTxyM+gKfw2O9Unm3A8QxhO8MERwyu1TPuKcDVGXr/Lejs0WL0UkZ6+UrDH+3Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244459;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XToW/O2CkiHdURKzWpI6M05MNqBQvCJZgXnH4NVUWSY=;
	b=lpZY1ZZ+zy9D+kXrtNb71A3aXSpOuqdqHV4Y/bwmhB4xjiV07S1UrdjNf9GQXXxvv9xv
	 SXuwkaP0AeRvP94n+i8okALFQyIB3sXuDTkZpjdGXUrY2qOfwqZEQ91C64IvxK94UJGEj
	 Wf4piuRZzAOSJO1dNQZw9Y9d2KFBwC4HHA51Aq+Dl151AOcUcc2abHA+cUea74D5rQvs0
	 06KDyYaJteNZY6/Ch4CM37i7JASuDLDwXVF9IcDtcMzrFLs9/tkGE63/u4z3AIaMH1/Wd
	 n8/Oa+qCqmnpt8Ugw2YBu3ZJdHpqpcF6lhielWtUSQzYnvuwGwTTWPj+dte6E99K81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCo1sCOO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E93606A32E;
	Mon, 14 Dec 2026 10:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCo1sCOO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE7DD1F00936;
	Mon, 14 Dec 2026 10:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244459;
	bh=XToW/O2CkiHdURKzWpI6M05MNqBQvCJZgXnH4NVUWSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jCo1sCOOPnBxbs+uojCPHMpr0RHbzldzeOKVBc972IPfM1Jh8wsVnE7YiTJWtjc8S
	 V/ZswednYxl8paPtiRnB/hDwOt50E4UmvJVp5YwIFFortH0SczOvdVHdIcT3rl8eYQ
	 zilEVMhxev3VL2q8F6okQIv0DTg/zu+uFUHlx3ctMcH8dvz47OyRVVMjhejX3iOSEN
	 hBKx5E40NGIwzkTK05E0zg3xuOeRzdKNlFd8OCm9SMe4lKVhUpnElZDtwbpUrG4yzA
	 mgmyRSwW0VRI3kvDJ/ab+ShWWnVnS1JmVtuWXPg300DGInlMDqFAIcf49YAz6UOLiv
	 gRVCHlVCzZPPA==
Date: Mon, 14 Dec 2026 11:34:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, Rama Krishna <rama.krishna@oss.qualcomm.com>, 
	Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>, Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Add
 compatible for SA8797P PCIe
Message-ID: <20261214-daffy-bouncy-carp-36aad6@quoll>
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
 <20261211-nord-pcie-fw-dt-v4-1-f32bd46fb9dd@oss.qualcomm.com>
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
In-Reply-To: <20261211-nord-pcie-fw-dt-v4-1-f32bd46fb9dd@oss.qualcomm.com>

On Fri, Dec 11, 2026 at 04:13:14PM +0530, Mrinmay Sarkar wrote:
> SA8797P is the automotive variant of the Nord SoC. Its PCIe root
> complex is compatible with the SA8255P PCIe controller, so add
> "qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
> and reuse the existing binding.
> 
> Allow up to three "ranges" entries to accommodate configurations that
> expose an I/O window in addition to the non-prefetchable and
> prefetchable memory windows.
> 
> Allow an optional ninth "global" interrupt in addition to the existing
> MSI interrupts.
> 
> Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> index 1f2d098b8638..36209aaedd31 100644
> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> @@ -16,7 +16,12 @@ description:
>  
>  properties:
>    compatible:
> -    const: qcom,pcie-sa8255p
> +    oneOf:
> +      - const: qcom,pcie-sa8255p
> +      - items:
> +          - enum:
> +              - qcom,pcie-sa8797p
> +          - const: qcom,pcie-sa8255p
>  
>    reg:
>      description:
> @@ -30,15 +35,16 @@ properties:
>      description:
>        As described in IEEE Std 1275-1994, but must provide at least a
>        definition of non-prefetchable memory. One or both of prefetchable Memory
> -      may also be provided.
> +      and IO Space may also be provided.
>      minItems: 1
> -    maxItems: 2
> +    maxItems: 3
>  
>    interrupts:
>      minItems: 8
> -    maxItems: 8
> +    maxItems: 9

I don't get why existing device gets its interrupt, but it needs then
its own commit with own explanation WHY.

Best regards,
Krzysztof

