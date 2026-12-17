Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511796;
	b=hyxu83xi9opwnDyk4BRqqA16vQtCHKpCIGZJ+sMW3LU+C0RU7Qy4Byr/cAU0obqH3yMD
	 pTxM8j6VuePOhrnieFOiXce1Ec5+vxAv74C6qvjRLcvxviIRpJmDyGLKvQcS5pwTKUJrR
	 8PdmiwwvvgVdQYpnWsS9qvPsMZIPEl5+yeJUnIZtgCYs2PvmcIdW4qHXR9Sd9c8nhN04b
	 vcWDpkFUDH+9NR3x39DBw/qMwevBWrjtRHP3DIMqCduJd3o3xwF+jgUFyW+ePwkccrI0X
	 zMwQjo4RqKwUEnfHCzw+KAH/piFz/MWiY+3B8tUIKRD2VzsqFwqQvhVCUwyhQIm7joA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kn+G7MYs/d9ksf1PI7M+u+DmcvdWufgMcpEqnLFgrFo=;
	b=FRYgFn5UvTthF4jZga5RSIZGtgOCVFQ1+WEIeT/E7cBxxKwSIuh/74c+QKkv+bK9nH7E
	 lAEFN17Uh3++NOz4GZH8lpMN4LnLCDA2XWPnTf88PGMrGQ6sQvlduFtWHiSAvo7ujK2Wy
	 6GmB5/i6Bex7r5sGOM7bA7OxIZdIc7yxLRUyJCp9S3pNUjwlqQpdXX/CuoIvnXRgoH6a4
	 /+6hz15DK5f3MIDMTdEyTXG3J8X/iMxLBCWf2qqqwPVlPVFx7iG6ToQDilX39zZzXYsW3
	 R0bEuICH1jIJM9KdYC2oZdxq1c75fTQ7jkfzI/yd0WcJISRt1oPDZO2A5S5uZcmT5+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7vw1X8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E704606A336;
	Thu, 17 Dec 2026 12:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7vw1X8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7BA11F01577;
	Thu, 17 Dec 2026 12:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511796;
	bh=kn+G7MYs/d9ksf1PI7M+u+DmcvdWufgMcpEqnLFgrFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z7vw1X8VDqzE6EZya6aUNr7Gefpqy+fBNsP+d0hd7RcxCNZT7gajha/0XSZOyudzL
	 Q140WGyCXBOHxLjefS/Ye0TN8LsSu4KAaRMyzviwBOqc00ZQitf4G1kA2Fiu6cdf6i
	 HZBdTv8VpXqv3UGYkYLpKd+cgIKOhq7cpe1mTiLvRMAQauJ5XFpUVbstotQeP0TYRg
	 yyW4g/gfNJAM9GGQrEnE/t2MXVJoS3442axyI0jCjHLbQGXAcpsRghbfw0iYsTEZkJ
	 FyWYhpM2Nit1cRBKIEG6xYFyKHYTaF3G3igDTwYmXJeK+kmBVQZ31MqBLPFlEgJMrj
	 64nB7Vicivjzg==
Message-ID: <sashiko-outbox-275263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow
 numa-node-id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-sg2042-pisces-v1-9-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-9-f0466c2bda53@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 12:49:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pci: local numa-node-id type definition in SG2042
  leaf schema
--

commit f6af2a68f7c34b2651eb2a251106ee534c5e217c
Author: Han Gao <gaohan@iscas.ac.cn>

dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id

This commit adds the numa-node-id property to the Sophgo SG2042 PCIe host
controller binding schema so each controller can specify its local NUMA
node.

> diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-hos=
t.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> index ab482488b0475..8259d46e836eb 100644
> --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> @@ -34,6 +34,10 @@ properties:
> =20
>    msi-parent: true
> =20
> +  numa-node-id:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: NUMA node local to the PCIe host controller.
> +
>  allOf:
>    - $ref: cdns-pcie-host.yaml#

[Severity: Low]
Should numa-node-id be defined with a local $ref and description in this
single-SoC binding rather than in a common schema?

numa-node-id is a generic OF property parsed by of_node_to_nid() for any
device node.  Per Documentation/devicetree/bindings/writing-schema.rst,
common properties belong in common schemas, while type $refs and custom
descriptions in leaf bindings are for vendor-specific properties.

Defining it here forces other NUMA-capable PCIe host bindings to
duplicate the definition and risks conflicting type checks once upstream
dtschema adds it globally or to /schemas/pci/pci-host-bridge.yaml#
(inherited via cdns-pcie-host.yaml#).

Once defined in the common schema, this binding can just list
"numa-node-id: true" like dma-coherent and msi-parent if needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sg2042-pis=
ces-v1-0-f0466c2bda53@iscas.ac.cn?part=3D9
