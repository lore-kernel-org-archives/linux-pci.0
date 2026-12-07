Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637181;
	b=wB4FGT3GsI8NAWzeXjlrMnG1EtaI1305immVHlN/cpguWcuUaUf0fTmtRreDg6675NsU
	 itaCis7gxIh++fkjt9WnBiebdUgTk8Ga1FuNuOvt0KwyQd0fohYxVfVTOVCHEzE66TRrL
	 sm1mD8a4vbd31WhpRXE9uFggHF/erCgRFG+mv5PElZ4KJMGRAGJdep4CuxWQ+UoKqatJi
	 L54t5lLlE2c7kVDGUuh0EQSPFRTCuKEsD+d3btEaxpJ+moGr+rs0DPvqstH6JwIuRhvpY
	 +ccEc+Y/+nyWy5STgEqXSrxLYZvJDagfR9EC5YHz0vkDXb6YygPMJ/1ZiARmgQqEO4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iDAfwR6S7NyEi3GNRZCs7lm0ojFmhEGfAhHwrI0Zp/g=;
	b=r37aB9hx8laMX9PMQ1g474y9aS1hnLBOWdcLgvzZSk6Iy/LhcVFpC83dQ88jSvexgvxh
	 VHCVv8H0AqdrMVmuN8t47v6ZjzXQ9MTW4xMjj8YbleUxRlcWMYMoGlgP4CmLNK+gfuyN2
	 E9CZxa+vcBKJtQlrSC//u8JNjooS5VfSroqHHMD4yWp6wwEy0Fg+xMeR+H7lO9bkKfYgH
	 RELugcRm2EsxAdfs6Z40FLGa7ify8qwgA/dIsAaqy5e89OOzrVUmxbvrAzrWiFRdtxO1/
	 HleIw9qXgcGFqr2GIV0CPR/5XnY2ppDkRKDKKgKueqhHP0/3+NYuJWEMeM5RXheSQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTT+RzCX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B89606A31D;
	Mon,  7 Dec 2026 09:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTT+RzCX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784DF1F00936;
	Mon,  7 Dec 2026 09:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637180;
	bh=iDAfwR6S7NyEi3GNRZCs7lm0ojFmhEGfAhHwrI0Zp/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eTT+RzCXa/ZN55fi9E9yrd5ZRbF5/4aY4Ds3hHZPF/PhwW2nfBwCucIBlddbDpz+M
	 ELtchuv86xabmVXydPZ92ACywEKJZMqZz1UzZxowSVzawBn9XZHvSEKVgNkpgvfYmd
	 oZisMyTfEDtvXTkteEMn1g4Ou+L7QS0FN564m0jCoIUyNPNGGGl+WDw8RPFzpIkFmW
	 4lQo5LPZXg3xeSTFuWbSNWLtAGowFRezVzw5ZosCrdGXRyfxTFwlO3g0g+280nofoM
	 LuT44myFf7zs4ZIjwb8XuRXGTCqS6tw28YyLJUeCi+HpvASTXRwTlq29SnizUgDjdD
	 e8OUQuS9W7AXw==
Message-ID: <sashiko-outbox-253739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: imx943: Add fsl,max-link-speed to
 PCIe EP node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207094559.2858121-5-stefan.ghetu@nxp.com>
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
 <20261207094559.2858121-5-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:53:00 +0000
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
- [Low] arm64: dts: imx943: commit message contradicts pci-imx6 default
  link speed
--

commit 14158f0335f49d554fa39a492482449f797d3025
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

arm64: dts: imx943: Add fsl,max-link-speed to PCIe EP node

This commit adds fsl,max-link-speed =3D <3> to the i.MX943 pcie1_ep node.

> The pci-imx6 driver initializes pci->max_link_speed to 1 and only
> overrides it from the fsl,max-link-speed property. The i.MX943 PCIe1
> EP node does not set this property.
>
> During endpoint initialization, dw_pcie_ep_init_registers() calls
> dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
> dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
> PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
> to Gen1.

[Severity: Low]
Is this description still accurate after commit "PCI: imx6: Add default
max link speed to i.MX95 driver data" earlier in this series?

In that commit, imx_pcie_probe() now initializes pci->max_link_speed from
drvdata->max_link_speed before falling back to 1, and drvdata[IMX95_EP]
sets .max_link_speed =3D 3.  Since pcie1_ep falls back to "fsl,imx95-pcie-e=
p",
the driver already defaults this endpoint to Gen3 (8 GT/s) rather than Gen1.

Updating the commit message to explain the motivation in terms of DT
binding conformance, consistency with pcie1, or compatibility with kernels
lacking the driver change would avoid contradicting the earlier patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207094559.2858=
121-1-stefan.ghetu@nxp.com?part=3D4
