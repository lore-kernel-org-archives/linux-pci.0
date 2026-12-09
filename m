Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804907;
	b=WLIEraZ+rWDZa3AGetQnkKo+RVRFdnBYiCX6TwvcAyDHl1x025XreEudkGzYX0Bhpxl1
	 8lBCqnkRSbY4syXdCKhldAFrDMkWMfen4ru5goT1v2nWTxKgFnlmJEvAThxYRipqaa5O/
	 Hk8Jnc3ag++UtKYm3b0/4IEtfWL9FSpERdX56tncILV/16zh5g7ep5+aku8t+NWlLIQd0
	 05LDpiPc6QcX971SH5LxJoKE9fo81zceXYPHwpG460P8UBF9KavFXjwK0rgGpZxUdO2wP
	 DPs5LNM33LLO68yWfO3PCsiqV2l4QxB7F5ulJBZGn99t9mjK+UTTmwzMLgGtL7ZHfJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804907;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VjD8PHwR5cPHExBw37Wj7ZWRrnMrtTdf+INgPbJWu/k=;
	b=KARjDlq5zP8PW2rUHEmlDZLT41CgQDgMD4cgrnGVGxqhLdmsYwCzpTVsggQzhuSikb5C
	 1rCGRSwW9YF+Jj+/u9Kei/6X7L/8irNm9BqFd1pKaZg8Q1OyzgWbFgK27aCh6jHwjQiO/
	 zmXDOyBv4pebQCuJYi1ZweJQGvGFc3RC9rGLGIP4sTDSghVdobql9fl0Lcnz3+cvKU+Kf
	 jFjzZc/cjIc4fLHVNvpG8U/sJctftfrN5sdKoBWQMbi/MUMG/qMNgennRJrl/n64pt59v
	 TGUVjR2VKbXdaaRf5DY0YnRzY8gzpbLLMPMIWZ8aEef1JbUPsIlxPE1UzoYYDSrbckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVepbO+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CD2606A31D;
	Wed,  9 Dec 2026 08:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVepbO+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F1F1F0092B;
	Wed,  9 Dec 2026 08:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804906;
	bh=VjD8PHwR5cPHExBw37Wj7ZWRrnMrtTdf+INgPbJWu/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WVepbO+N2KqjOjpPJtcc0LR/daMpw2uQeDJdAAwkTwTC+O6TcAaHnBHdS2gTfDovP
	 zX5HaCyA11y3rPNMvxckWgB9A0mfbo2zbkTDE9+4gIpS8UBRecd+sb/nv5n/ez8GE0
	 cM3d7StvU9KGWGTPyTXe4f9woliLBF95n2rkX21ygO9VIT+V59XvekBbugIw6KGFP9
	 5BYlf+rNewOeS+9KmJK/VpoPk2NCz5ja10JUpMUayDNiL0IGk7xbI/LGX9cKihGETD
	 PWyGAFQMicQctzp1Z26rNolbcuWx3Uj2sgWlIwUG30YO8NFsxjJ9fqjisMgqbFMlym
	 pZya47SsC+3wg==
Date: Wed, 9 Dec 2026 09:28:23 +0100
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
Subject: Re: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document
 Nord firmware-managed PCIe
Message-ID: <20261209-didactic-eager-coot-ae6f5f@quoll>
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
 <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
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
In-Reply-To: <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>

On Tue, Dec 08, 2026 at 07:15:55PM +0530, Mrinmay Sarkar wrote:
> Document the PCIe root complex on the Qualcomm Nord SoC when the
> controller is managed by firmware and accessed through an ECAM region.
> 
> Nord's firmware-managed PCIe controller is compatible with the SA8255P
> controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
> fallback compatible and reuse the existing binding.
> 
> Nord exposes an I/O window in addition to the non-prefetchable and
> prefetchable memory windows, so allow up to three "ranges" entries.
> The controller also provides a "global" interrupt, so allow it as an
> optional ninth interrupt after the MSI interrupts.
> 
> Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> index 1f2d098b8638..349099e300da 100644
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
> +              - qcom,nord-pcie-fw
> +          - const: qcom,pcie-sa8255p

So how is PCIe called on Nord withut firmware managed?

Best regards,
Krzysztof

