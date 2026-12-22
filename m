Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928062;
	b=RESvJFtEy0HIL0TVaDitH5L28R3ztBUWAaAxHNtQnXcCvkCTkXBW4LfyUzznEFPVw5Hm
	 YeD0Zsh+9Kypf372ISjY0t+XnScLWF4+gIWOUodG6Mh5RBy9ESZHIEWeB9SN7ZF21HfTR
	 MzJI33aAv+meXedsKX0VzENb/fh2O734giivGnVIkQ48cjGIyN1gQPLyVnZeLuk/TtTVx
	 GgPpb6dpeHkdR2ymiKwNJCRAK/nWzVGPzdN7iyMY279H0tEe9NL5v56+KpjJzDhD0UI7m
	 vOhWpOx4ePJ5/VLb4TMsHLFHL7GPG+tVweUnwmBB7vKaCnQVoPH3py2LbvGvxmaKR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KAZuzogJHv5wgn0EGTkqbdGvB4thD26VLTYu1iKikSA=;
	b=v0SQj7/3xQV0PfLjrP24mK7r2xyfb7WPvG+EID69zxmS0EbWY8VZr4WW4uuXwjc8/70Z
	 /zEcO4Nh+yUJbm3Jnj0wwtkHg1FSlmwDUKsPcTNgT4s+PRmXWWV0Mn1tRrBengFQO15QN
	 KGV6yzGdcaGRmXnlfnY8koew+R76iwvemgx5RqcuBWsvgUJR38+YpXavA5Igcnu7UsDiJ
	 1OzbLGYVqF7eyhFVOQqCwcHY5VaLxLL4rLeTw2pifUx50Ud5tyLkv0jqRrXvoa/9dJzHG
	 xBOjRC7ORPIkpcaNcY5AVnZdVjpFHx/zNvu/G34Q1yThxx5478z7FVPIh5w4Vm3E1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtM8HcFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E0B606A334;
	Tue, 22 Dec 2026 08:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtM8HcFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4BE61F000D9;
	Tue, 22 Dec 2026 08:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928062;
	bh=KAZuzogJHv5wgn0EGTkqbdGvB4thD26VLTYu1iKikSA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EtM8HcFpDkG1q2UTAKa+UcYKMo24CB+gRRlUlqD/TqVc33+NFmxg59GFLbnZWInIG
	 9dTK/Rjqa8kqgRUky3iPoIcidL5Zn5MhG80gL7MxPmtHDUAxI2W4K8PXP3z5UUy3q4
	 977uB2oCmMF96MdLTwYdyKYXgmSlRMq3Eb5gemrmpstfOWBz4/YzpzKmZyp0OvRHeY
	 GperCS5VG0lpAxKEtzjdVoPVqaKXoZBeR5fJKUHUNqQAKP/A3ZYeO+flPtzI9CJTdt
	 ZveW4uMP6Mt5UfAv7dKO58jbd9iBHGYEbssVBFbBPjeeT3PulOd9f/a82QvIKNfMJH
	 /EQ5v6JmAJqwQ==
Date: Tue, 22 Dec 2026 09:27:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>, 
	linux-pci@vger.kernel.org, Shazad Hussain <shazad.hussain@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Rama Krishna <rama.krishna@oss.qualcomm.com>, 
	Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v6 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add optional
 global interrupt
Message-ID: <20261222-dainty-festive-cockatrice-fc9593@quoll>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
 <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com>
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
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com>


On Mon, 21 Dec 2026 22:18:41 +0530, Mrinmay Sarkar wrote:
> In addition to the eight MSI interrupts, the SA8255P PCIe controller
> provides a Qualcomm-specific global interrupt for reporting controller
> events, including link state changes and internal errors.
> 
> Allow an optional ninth interrupt named "global" while keeping
> existing device trees valid.
> 
> Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




