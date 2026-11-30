Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025010;
	b=i3sCwPCehy2Z4YGuBCEzeqv6QFPfhiTOVhHcuQx7kWbYKiHZVLzfhNxGzGXs1DDtANGb
	 Bt/451oiucFRjIrpx2iw06QONjC1HtxiZZ01T5BrzgpOocXsrMQ3eRZ0mN4fjrzCEICgB
	 xMSaFc7fHlHrNhJlzxPvT8wS5RscK5LpHGkzf/SaPxzw5qRFVxlBFncBdElh6xLjuZyeA
	 qPcQkvyhI4rC1cA3/0UoG5B4FWCQ3WTU3g9FX/I8N5k4Dd2FwPFDYd46lxTZkvaG2LBbc
	 +Ww9sGXQ6bczB1Mlx6iKUafA7eejXiZWORW78/3QPCOtcrhtb2wqKnVfPTNw6/3OA9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025010;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=d/Q0/F4Xw2/Q1PUiDuMU54nUvQ56hzlxuYGI2t87ZEg=;
	b=rZvSdLwWHCYMMUWpOBpQ+vvyLKikswEQAoRUVUV7QrdldOIj1zwkuiPHDMNxtyOpCKpv
	 GXvFcTVpHXiDn/ilXKCzv9CAT+mCa+6hQ+w0Y5hKOtDHFCDIyjKUIn/adD2T4eu7JH+T5
	 om/CQRRtNm0lByw4etnXg3k8uNLsdKhP61vWVwwcCAoHUAAcbzV04XiUnzgTexgTqsBZx
	 qqwdR/Ywy/vvBeBPoXboRpEWXoEiLxNwgcD9kE217S3b5hxH2PfqO3aSCSl1AdS/g+XqQ
	 xQiLYP1m0Qpgun6muEpRu7rmtMj59/oQxtapsPq9tyaokOr61o+ZCdzFSbhE65CR9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ye1HxT9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0753F606A31C;
	Mon, 30 Nov 2026 07:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ye1HxT9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877AB1F00898;
	Mon, 30 Nov 2026 07:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796025009;
	bh=d/Q0/F4Xw2/Q1PUiDuMU54nUvQ56hzlxuYGI2t87ZEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ye1HxT9GKXqdfA2pTiWiheN3E9idl1sPyBuhOhUDwjVJWBGZ7dVWz5XuMXMXc3Smc
	 QMsuWRuQvq7Y+p99LyZgA10vCrxzJXLgyKOCiS6Hxfa5pJ9rvVm+tNMhtNdKAGGpoc
	 ntkyIPKqxhl3ItsVuAQPs3JZyWzij7GvjuWazSHO93dhiLV08WJiWqgOYpRvEp8lWP
	 eM4DS7EIpL3CkeeVfUh3eyRq14iUJtoWuT0W/4Ac5Qcdz3LoS53b+attsZBtcHP3GN
	 G5BD+xJY8zrwbRIr2f47RBmGHT9H68SA6pdf8CART/EvKAynJwu/Ad2nsJ2aP2cpFV
	 /Q8S3F6EHGOSg==
Date: Mon, 30 Nov 2026 13:20:00 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Claudiu Beznea <claudiu.beznea@kernel.org>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
	bhelgaas@google.com, p.zabel@pengutronix.de, geert+renesas@glider.be, 
	magnus.damm@gmail.com, claudiu.beznea@tuxon.dev, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, Ovidiu Panait <ovidiu.panait.rb@renesas.com>
Subject: Re: [PATCH v7 00/14] PCI: rzg3s-host: Add PCIe hotplug support
Message-ID: <aw0qaQUcLaumUi5i@debian>
References: <20261019065025.2146539-1-claudiu.beznea@kernel.org>
 <179562868433.5580.1979396952125967073.b4-reply@b4>
 <d125e248-1300-477a-b60d-fc0842103905@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <d125e248-1300-477a-b60d-fc0842103905@kernel.org>

On Thu, Nov 26, 2026 at 08:38:08PM +0200, Claudiu Beznea wrote:
> Hi, Mani,
> 
> On 11/25/26 19:44, Manivannan Sadhasivam wrote:
> > On 2026-10-19 09:50 +0300, Claudiu Beznea wrote:
> > > From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> > > 
> > > Hi,
> > > 
> > > Series adds hotplug support for the rzg3s-host driver. This is a
> > > continuation of the series John posted initially at [1]. Along with it,
> > > prerequisites fixes and cleanup patches were added.
> > > 
> > > Series was tested on RZ/G3S and RZ/G3E boards by generating consecutive
> > > link down/up events. The RZ/G3S has an I2C device which, depending on
> > > the way it is programmed, it controls the state of the PCIe link. The
> > > board has 3 PCIe interface: PCIE_SLOT, M.2 Key E, M.2 Key B. The
> > > following script was executed for ~9 hours:
> > > 
> > > #!/bin/sh
> > > 
> > > echo performance > /sys/module/pcie_aspm/parameters/policy
> > > 
> > > while :; do
> > >          i2cset -y 1 0x18 0xf4 0x8 # Link down
> > >          i2cset -y 1 0x18 0xf4 0xc # Link up: PCIE_SLOT (NVMe Micron)
> > >          i2cset -y 1 0x18 0xf4 0x8 # Link down
> > >          i2cset -y 1 0x18 0xf4 0xd # Link up: M.2 Key B (NVMe Transcend)
> > >          i2cset -y 1 0x18 0xf4 0x8 # Link down
> > >          i2cset -y 1 0x18 0xf4 0xb # Link up: M.2 Key E (WiFi AX200)
> > > done
> > > 
> > 
> > Given that this series is already 14 patches, you should really consider
> > splitting it into atleast two. Patches 1-12 are mere code cleanups/refactors, so
> > they can get merged independently and you can post the follow-up series after
> > incorporating comments for patches 13 and 14.
> I agree. Yesterday, when I got your review comments, I was in the process of
> preparing a fixes series (patches 1-6 + [1]). I've added [1] since its
> becoming necessary for our testing (and Ovidiu proposed it like this).
> 
> If you consider OK, I can also add the cleanups along with the fixes series, thus:
> - patches 1-6
> - patch [1]
> - patches 7-12
> 


> Or go with 3 series:
> 1/ fixes (patches 1-2, 4-6, [1])
> 2/ cleanups (patches 3, 7-12)
> 3/ link event + reset root port
> 

This one looks more cleaner to me.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
