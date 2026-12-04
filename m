Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423604;
	b=1z/kN+pdH5qjSzK47beifB+4JEjM+rYUAGUbcvyBcJMgxzjfUsJTp8MMi2LB0ulyeKH7
	 SjeDdyeCRMi2nUtCJ4leZFzO+j4onjoGDf0wPQNICVD20nZlKQsE4zKwacE8nzFmgJcDJ
	 waHFI+WFF4Mx0m8N7oOxsZ+eX7uxgf1Iau5tFl6hhDj0Ji593p5sXcJGFwDHPHUHr+mLx
	 8rCtSruEDMBIAujAB/+JugtNxLbKUNtGWo8uqE6yz8mTlapzfniM1JwMiy7SZqSugO3H4
	 Yvvt58d5h/870oll5bjdPLRo2Ol/zxqcsOOljj/fwxa5RU72Ftmplu9be+njPsgAM0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KRTh9FgEKTMN4+xD26OqanYQY4y66AmmOXdswEsa9eM=;
	b=tPaN2A1uuv+iiW+uqq7XQTAsAxskEFdExiWN4ikXt6F5RDHBPCMRULk4PST68cJMa1Vq
	 bbQs5WG1NaqcNYy8Tk/co5Ql1KFZPBmerjO6UVoKhbSYHZHjyQ4LkK7y//m/1WKWimKqi
	 TOqkaU8sENN4LY/7XLk2v1lQVjYz8chy67k8CyoX7nkg51dNMw2vSYaNuL6Ne8LsmQEDr
	 9qgAraHZw5KVjP1Yu9tLbxaHuEVccPw1pgHPLvI9vW9QOaJFLjbKio4aDyOGC/swFFNYr
	 naw8cfcvfjo94oougwY9hFWOhpj0X+uIQlGcb/pTa9ExoOhW/RJ0PD9TVZc0vptu90Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVJ9Venj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E7C606A322;
	Fri,  4 Dec 2026 22:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVJ9Venj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD3B1F0093B;
	Fri,  4 Dec 2026 22:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796423604;
	bh=KRTh9FgEKTMN4+xD26OqanYQY4y66AmmOXdswEsa9eM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hVJ9VenjjCfe1SUDAVdA0gLa4kebyh23p4OK2Vyb50TjPPHFHw76r4BsU7GAhgYio
	 HGFFSGtrcMcVjZMotCx90MSQeBuXlotcNpXNG4qHoIMTvw0DWuRuyYYd8q2y9gfC+m
	 iyt5PmYWqMh2BhNUhHmMTJ2Q0sVXmUsLR++4vGG1pmaXwDmHZH+y/YZLQSPivCCiBc
	 AsqKPIeHPD3yGqD+In224aJ50dE8hQJ2YXQvsQWjpSyal4VrmQ8gkFcc4ocD/85oHv
	 H89Yvz1SiEweH/6VEQOSCpSq/imzcWdm3d27glIq8e/fxyr1+HXkfmxN5PtqY/YtIe
	 5tknQ37yr+FZQ==
Message-ID: <sashiko-outbox-250761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/6] dt-bindings: phy: Describe CS7542 PCIe SerDes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261205-b4-cs7542-pcie-v4-2-6d0101b281b4@gmail.com>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
 <20261205-b4-cs7542-pcie-v4-2-6d0101b281b4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:33:22 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: phy: PCIe-only compatible for shared PCIe/SATA
  CS7542 SerDes
--

commit ab0f5c945bd0055d9e1269a6a87dd8ad9ed65cf6
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: phy: Describe CS7542 PCIe SerDes

This commit adds a Device Tree binding schema for the Cortina Systems
CS7542 PCIe SerDes PHY, describing its three lane register blocks, shared
status registers, 24 MHz reference clock, and global control syscon.

> diff --git a/Documentation/devicetree/bindings/phy/cortina,cs7542-pcie-ph=
y.yaml b/Documentation/devicetree/bindings/phy/cortina,cs7542-pcie-phy.yaml
> new file mode 100644
> index 0000000000000..9ccde6e054ec5
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/cortina,cs7542-pcie-phy.yaml
> @@ -0,0 +1,67 @@

[ ... ]

> +description: |
> +  Three Snow Bush SerDes lanes shared by PCIe and SATA. Only PCIe mode
> +  with a 24 MHz reference is described. The PHY specifier is the lane
> +  number, 0 through 2. The status resource contains the shared PHY
> +  status registers, with a stride of 0x80 bytes per lane.
> +
> +properties:
> +  compatible:
> +    const: cortina,cs7542-pcie-phy

[Severity: Low]
Should the compatible string and binding scope be protocol-agnostic rather
than cortina,cs7542-pcie-phy?

This node owns all three Snow Bush SerDes lanes shared by PCIe and SATA and
controls lane mode selection via cortina,global-syscon.  Restricting the
binding to PCIe mode with a 24 MHz reference documents current driver
support rather than the hardware, contrary to writing-bindings.rst.

Once DTBs ship with cortina,cs7542-pcie-phy, future SATA consumers will
have to reference a PCIe-named compatible or require deprecation and
dual-compatible maintenance.  Using a protocol-agnostic name such as
cortina,cs7542-serdes avoids baking driver limits into the DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-b4-cs7542-=
pcie-v4-0-6d0101b281b4@gmail.com?part=3D2
